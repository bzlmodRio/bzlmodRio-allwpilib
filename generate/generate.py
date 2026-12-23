import argparse
import os

from bazelrio_gentool.clean_existing_version import clean_existing_version
from bazelrio_gentool.cli import GenericCliArgs, add_generic_cli
from bazelrio_gentool.generate_group import generate_group
from bazelrio_gentool.generate_module_project_files import (
    create_default_mandatory_settings,
    generate_module_project_files,
)
from bazelrio_gentool.manual_cleanup_helper import manual_cleanup_helper
from get_allwpilib_dependencies import get_allwpilib_dependencies


def main():
    SCRIPT_DIR = os.environ["BUILD_WORKSPACE_DIRECTORY"]
    REPO_DIR = os.path.join(SCRIPT_DIR, "..")
    output_dir = os.path.join(REPO_DIR, "libraries")

    parser = argparse.ArgumentParser()
    add_generic_cli(parser)
    parser.add_argument("--use_local_opencv", action="store_true")
    parser.add_argument("--use_local_ni", action="store_true")
    args = parser.parse_args()

    group = get_allwpilib_dependencies(
        use_local_opencv=args.use_local_opencv, use_local_ni=args.use_local_ni
    )

    mandatory_dependencies = create_default_mandatory_settings(GenericCliArgs(args))

    clean_existing_version(REPO_DIR)
    generate_module_project_files(
        REPO_DIR,
        group,
        mandatory_dependencies,
    )
    generate_group(output_dir, group, force_tests=args.force_tests)

    manual_cleanup(REPO_DIR)


def manual_cleanup(REPO_DIR):

    # Manual cleanup
    filepath = os.path.join(REPO_DIR, "libraries", "tools", "tool_launchers.bzl")
    manual_cleanup_helper(
        filepath,
        lambda contents: contents.replace(
            "main_class = main_class,",
            'main_class = main_class,\n        javacopts = ["-Werror"],',
        ),
    )

    # On systemcore, libwpiHal links against libMrcLib (gradle: hal/build.gradle).
    # The generator can't express a platform specific dependency, so add it here.
    # mrclib only publishes shared libraries, so the static hal uses it as well.
    mrclib_select = (
        "select({\n"
        '        "@wpilib_toolchains//constraints/is_systemcore:systemcore": ["@bzlmodrio-allwpilib//libraries/cpp/mrclib:shared"],\n'
        '        "@wpilib_toolchains//constraints/is_systemcore:systemcore_debug": ["@bzlmodrio-allwpilib//libraries/cpp/mrclib:shared"],\n'
        '        "//conditions:default": [],\n'
        "    })"
    )
    filepath = os.path.join(REPO_DIR, "private", "cpp", "hal", "BUILD.bazel")
    manual_cleanup_helper(
        filepath,
        lambda contents: contents.replace(
            '}) + ["@bazelrio_org_wpilib_hal_hal-cpp_headers//:headers"],\n    alwayslink = 1,',
            '}) + ["@bazelrio_org_wpilib_hal_hal-cpp_headers//:headers"] + '
            + mrclib_select
            + ",\n    alwayslink = 1,",
        ),
    )
    filepath = os.path.join(REPO_DIR, "private", "cpp", "hal", "static.BUILD.bazel")
    manual_cleanup_helper(
        filepath,
        lambda contents: contents.replace(
            '        "@bzlmodrio-allwpilib//libraries/cpp/wpiutil:static",\n    ],',
            '        "@bzlmodrio-allwpilib//libraries/cpp/wpiutil:static",\n    ] + '
            + mrclib_select
            + ",",
        ),
    )

    # The static library build files depend on ":static" of every dependency,
    # which doesn't exist for libraries that only publish shared libraries.
    static_replacements = {
        # mrclib only publishes shared libraries.
        "@bzlmodrio-allwpilib//libraries/cpp/mrclib:static": "@bzlmodrio-allwpilib//libraries/cpp/mrclib:shared",
        # halsim_gui links SDL3 shared even when it is static
        # (simulation/halsim_gui/build.gradle: libsdlgpu_shared).
        "@bzlmodrio-allwpilib//libraries/cpp/libsdlgpu:static": "@bzlmodrio-allwpilib//libraries/cpp/libsdlgpu:shared",
        # bzlmodrio-opencv's default target links its static libraries.
        "@bzlmodrio-opencv//libraries/cpp/opencv:static": "@bzlmodrio-opencv//libraries/cpp/opencv",
    }

    def replace_static(contents):
        for old, new in static_replacements.items():
            contents = contents.replace(old, new)
        return contents

    for lib in ["cameraserver", "cscore", "halsim_ds_socket", "halsim_gui"]:
        filepath = os.path.join(REPO_DIR, "private", "cpp", lib, "static.BUILD.bazel")
        manual_cleanup_helper(filepath, replace_static)

    # bzlmodrio-opencv has no target that links its shared libraries without
    # also linking the JNI library, so build one from its public pieces.
    write_opencv_shared_wrapper(REPO_DIR)
    for lib in ["cameraserver", "cscore"]:
        filepath = os.path.join(REPO_DIR, "private", "cpp", lib, "BUILD.bazel")
        manual_cleanup_helper(
            filepath,
            lambda contents: contents.replace(
                '"@bzlmodrio-opencv//libraries/cpp/opencv:shared"',
                '"@bzlmodrio-allwpilib//private/cpp/opencv:shared"',
            ),
        )


OPENCV_CC_HEADERS_BZL = """load("@rules_cc//cc/common:cc_info.bzl", "CcInfo")

def _cc_headers_impl(ctx):
    return [CcInfo(compilation_context = ctx.attr.dep[CcInfo].compilation_context)]

cc_headers = rule(
    implementation = _cc_headers_impl,
    attrs = {
        "dep": attr.label(mandatory = True, providers = [CcInfo]),
    },
    doc = "Forwards the headers of a C++ target, without linking anything.",
)
"""

OPENCV_BUILD = """load("@bzlmodrio-opencv//private/cpp/opencv:wrapped_cc_import.bzl", "opencv_libraries")
load("@rules_cc//cc:defs.bzl", "cc_library")
load(":cc_headers.bzl", "cc_headers")

# The headers of opencv's JNI target, without the JNI library.
cc_headers(
    name = "headers",
    dep = "@bzlmodrio-opencv//libraries/cpp/opencv:jni",
)

cc_library(
    name = "shared",
    visibility = ["@bzlmodrio-allwpilib//:__subpackages__"],
    deps = ["@bzlmodrio-opencv//private/cpp/opencv:" + lib + "_shared_import" for lib in opencv_libraries] + [
        ":headers",
    ],
)
"""


def write_opencv_shared_wrapper(REPO_DIR):
    output_dir = os.path.join(REPO_DIR, "private", "cpp", "opencv")
    os.makedirs(output_dir, exist_ok=True)
    with open(os.path.join(output_dir, "cc_headers.bzl"), "w") as f:
        f.write(OPENCV_CC_HEADERS_BZL)
    with open(os.path.join(output_dir, "BUILD.bazel"), "w") as f:
        f.write(OPENCV_BUILD)


if __name__ == "__main__":
    """
    bazel run @allwpilib//generate_allwpilib --enable_bzlmod
    """
    main()
