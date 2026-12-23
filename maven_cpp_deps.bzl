load("@bazel_tools//tools/build_defs/repo:http.bzl", "http_archive")
load("@bazel_tools//tools/build_defs/repo:utils.bzl", "maybe")

cc_library_headers = """cc_library(
    name = "headers",
    hdrs = glob(["**"]),
    includes = ["."],
    visibility = ["//visibility:public"],
)

filegroup(
    name = "header_files",
    srcs = glob(["**"]),
    visibility = ["//visibility:public"],
)
"""

cc_library_sources = """filegroup(
     name = "sources",
     srcs = glob(["**"]),
     visibility = ["//visibility:public"],
 )
 """

def __setup_bzlmodrio_allwpilib_cpp_dependencies(mctx):
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpiutil_wpiutil-cpp_headers",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpiutil/wpiutil-cpp/2027.1-1.0-beta/wpiutil-cpp-2027.1-1.0-beta-headers.zip",
        sha256 = "313a9ba2cb39b33fd35c5cbd11fa31c803247460a0174a651aa7ce1193b7b967",
        build_file_content = cc_library_headers,
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpiutil_wpiutil-cpp_sources",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpiutil/wpiutil-cpp/2027.1-1.0-beta/wpiutil-cpp-2027.1-1.0-beta-sources.zip",
        sha256 = "accd865f69c4089d98a339d651999c0032b63752a810fef4822b1f22d584c129",
        build_file_content = cc_library_sources,
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpiutil_wpiutil-cpp_linuxarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpiutil/wpiutil-cpp/2027.1-1.0-beta/wpiutil-cpp-2027.1-1.0-beta-linuxarm64.zip",
        sha256 = "fb12fb1c1a1d665cadd974765d12eb3380ffbf715c0a6a4465fb3843a0b47af4",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpiutil:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpiutil_wpiutil-cpp_linuxx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpiutil/wpiutil-cpp/2027.1-1.0-beta/wpiutil-cpp-2027.1-1.0-beta-linuxx86-64.zip",
        sha256 = "5885546ebea5c7c91356abad38fa1a9bdf736c210a071ed0ca51a5a53c225751",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpiutil:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpiutil_wpiutil-cpp_osxuniversal",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpiutil/wpiutil-cpp/2027.1-1.0-beta/wpiutil-cpp-2027.1-1.0-beta-osxuniversal.zip",
        sha256 = "b9a73004170ef49f43dafbcfe19b615198058a6a4c36a152b405347417361eb7",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpiutil:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libwpiutil.dylib osx/universal/shared/libwpiutil.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpiutil_wpiutil-cpp_windowsx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpiutil/wpiutil-cpp/2027.1-1.0-beta/wpiutil-cpp-2027.1-1.0-beta-windowsx86-64.zip",
        sha256 = "8d2974232977fb173fe944ec521c624bec1e8fc746bedf1b2f1537450666389d",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpiutil:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpiutil_wpiutil-cpp_windowsarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpiutil/wpiutil-cpp/2027.1-1.0-beta/wpiutil-cpp-2027.1-1.0-beta-windowsarm64.zip",
        sha256 = "5a67604894d96b65bf6fa04cfc7d87ec7d13a03053907026741a99eae1f8a85e",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpiutil:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpiutil_wpiutil-cpp_linuxarm64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpiutil/wpiutil-cpp/2027.1-1.0-beta/wpiutil-cpp-2027.1-1.0-beta-linuxarm64static.zip",
        sha256 = "975ace8e1e8d8a75e1fba69c7044a3221514569174f40206af5073e3b4ea476f",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpiutil:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpiutil_wpiutil-cpp_linuxx86-64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpiutil/wpiutil-cpp/2027.1-1.0-beta/wpiutil-cpp-2027.1-1.0-beta-linuxx86-64static.zip",
        sha256 = "50f122ddb66a5917b22d86200e5fbc910de49b95244c16313d7da296d1180023",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpiutil:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpiutil_wpiutil-cpp_osxuniversalstatic",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpiutil/wpiutil-cpp/2027.1-1.0-beta/wpiutil-cpp-2027.1-1.0-beta-osxuniversalstatic.zip",
        sha256 = "a90f7a179f733c010e68a227ddbf805052767cdb17a01c6d957d3dfaae154c91",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpiutil:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpiutil_wpiutil-cpp_windowsx86-64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpiutil/wpiutil-cpp/2027.1-1.0-beta/wpiutil-cpp-2027.1-1.0-beta-windowsx86-64static.zip",
        sha256 = "cc2eb26d9fc8fd3affbd48faa61623971af148b330dc3bd757cef43e4a4da4ce",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpiutil:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpiutil_wpiutil-cpp_windowsarm64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpiutil/wpiutil-cpp/2027.1-1.0-beta/wpiutil-cpp-2027.1-1.0-beta-windowsarm64static.zip",
        sha256 = "6de76442b29c13692a3f601b4f85a257e9bc13e206c88283648b49afaf44aa4d",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpiutil:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpiutil_wpiutil-cpp_linuxarm64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpiutil/wpiutil-cpp/2027.1-1.0-beta/wpiutil-cpp-2027.1-1.0-beta-linuxarm64debug.zip",
        sha256 = "330c55050ba384b9c18219f5fd50c2c1f3435e94bced6d9fa25cd304d6c84a06",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpiutil:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpiutil_wpiutil-cpp_linuxx86-64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpiutil/wpiutil-cpp/2027.1-1.0-beta/wpiutil-cpp-2027.1-1.0-beta-linuxx86-64debug.zip",
        sha256 = "62b45d4da752cbd3e390bb96b03f361e162ef71d845c1cd42cd24b737916bbcb",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpiutil:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpiutil_wpiutil-cpp_osxuniversaldebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpiutil/wpiutil-cpp/2027.1-1.0-beta/wpiutil-cpp-2027.1-1.0-beta-osxuniversaldebug.zip",
        sha256 = "338585197524931fd9175121114303e288b97384cd8cbb6a59ecff4f21ba5a4b",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpiutil:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libwpiutil.dylib osx/universal/shared/libwpiutil.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpiutil_wpiutil-cpp_windowsx86-64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpiutil/wpiutil-cpp/2027.1-1.0-beta/wpiutil-cpp-2027.1-1.0-beta-windowsx86-64debug.zip",
        sha256 = "0ce42b4f73b6e77dbc1e0d6546193f285361ee3f728a4e86e88bc37a0a40203d",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpiutil:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpiutil_wpiutil-cpp_windowsarm64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpiutil/wpiutil-cpp/2027.1-1.0-beta/wpiutil-cpp-2027.1-1.0-beta-windowsarm64debug.zip",
        sha256 = "5ba4b59fd911f6852060bae7f174845db93c5a795bc5f67429d102ce69ee60ef",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpiutil:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpiutil_wpiutil-cpp_linuxarm64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpiutil/wpiutil-cpp/2027.1-1.0-beta/wpiutil-cpp-2027.1-1.0-beta-linuxarm64staticdebug.zip",
        sha256 = "8d2f55eae1cc3fdccabdc3df1d5c506d03cc3579741baab97e79246b9f119ba3",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpiutil:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpiutil_wpiutil-cpp_linuxx86-64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpiutil/wpiutil-cpp/2027.1-1.0-beta/wpiutil-cpp-2027.1-1.0-beta-linuxx86-64staticdebug.zip",
        sha256 = "a75bea04b442a0ce17dbb4a7fd947bdd288f8e5d3f7ddca68584676b3e08f1b7",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpiutil:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpiutil_wpiutil-cpp_osxuniversalstaticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpiutil/wpiutil-cpp/2027.1-1.0-beta/wpiutil-cpp-2027.1-1.0-beta-osxuniversalstaticdebug.zip",
        sha256 = "61b862f10367d6fa4be82e082c0fddf29b030750418802ab24778e4c1e66c8ea",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpiutil:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpiutil_wpiutil-cpp_windowsx86-64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpiutil/wpiutil-cpp/2027.1-1.0-beta/wpiutil-cpp-2027.1-1.0-beta-windowsx86-64staticdebug.zip",
        sha256 = "53237e9c3668e9b9c38ce640384712850cd9d188d23a005783b21f41ac9be862",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpiutil:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpiutil_wpiutil-cpp_windowsarm64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpiutil/wpiutil-cpp/2027.1-1.0-beta/wpiutil-cpp-2027.1-1.0-beta-windowsarm64staticdebug.zip",
        sha256 = "b3bf002b9cdff87e93202d50bf8b93ef03b249ae1a7860c4cf0a1b53e158ca17",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpiutil:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpiutil_wpiutil-cpp_linuxsystemcore",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpiutil/wpiutil-cpp/2027.1-1.0-beta/wpiutil-cpp-2027.1-1.0-beta-linuxsystemcore.zip",
        sha256 = "2a21d5c57e75a06e5f6b3755c45eeb91f4dee313e1e242b4cbff5d26c6450477",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpiutil:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpiutil_wpiutil-cpp_linuxsystemcorestatic",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpiutil/wpiutil-cpp/2027.1-1.0-beta/wpiutil-cpp-2027.1-1.0-beta-linuxsystemcorestatic.zip",
        sha256 = "f3eede75e8a6d56ca6f09c6ca9d69bceca9fb627c0823ee526e1bd47f34df8a7",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpiutil:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpiutil_wpiutil-cpp_linuxsystemcoredebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpiutil/wpiutil-cpp/2027.1-1.0-beta/wpiutil-cpp-2027.1-1.0-beta-linuxsystemcoredebug.zip",
        sha256 = "c31d2f72511b75fd655abfd610388aa959095e0b44980142f8569073171ff4f1",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpiutil:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpiutil_wpiutil-cpp_linuxsystemcorestaticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpiutil/wpiutil-cpp/2027.1-1.0-beta/wpiutil-cpp-2027.1-1.0-beta-linuxsystemcorestaticdebug.zip",
        sha256 = "7a86082c9f15f8e044e0ddda3900bfcc2cdff837e9005f3bdb4aaa37196ae556",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpiutil:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_mrclib_mrclib-cpp_headers",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/mrclib/mrclib-cpp/2027.1.3/mrclib-cpp-2027.1.3-headers.zip",
        sha256 = "5a259c5bc18f98127f0367bb3de3c75815df63e611d9e1d90248c1ddd0d4cfd0",
        build_file_content = cc_library_headers,
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_mrclib_mrclib-cpp_linuxarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/mrclib/mrclib-cpp/2027.1.3/mrclib-cpp-2027.1.3-linuxarm64.zip",
        sha256 = "a5336fec10a9582769fc7cc0c256b65b6baf01636c19123b088288b733c83794",
        build_file = "@bzlmodrio-allwpilib//private/cpp/mrclib:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_mrclib_mrclib-cpp_linuxx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/mrclib/mrclib-cpp/2027.1.3/mrclib-cpp-2027.1.3-linuxx86-64.zip",
        sha256 = "440e818329856ad0877f486a7b503f6a8b5020f2b5c2b31768c47e521b56b5eb",
        build_file = "@bzlmodrio-allwpilib//private/cpp/mrclib:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_mrclib_mrclib-cpp_osxuniversal",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/mrclib/mrclib-cpp/2027.1.3/mrclib-cpp-2027.1.3-osxuniversal.zip",
        sha256 = "1ff540b23c19d1082e0f20857849cbbacf95ac4a6216a86c86de8795e353fec5",
        build_file = "@bzlmodrio-allwpilib//private/cpp/mrclib:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libmrclib.dylib osx/universal/shared/libmrclib.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_mrclib_mrclib-cpp_windowsx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/mrclib/mrclib-cpp/2027.1.3/mrclib-cpp-2027.1.3-windowsx86-64.zip",
        sha256 = "8365e77d48d56013b4e0d323e003b9de47b7678ed9cebc107dc49bef3b1980ce",
        build_file = "@bzlmodrio-allwpilib//private/cpp/mrclib:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_mrclib_mrclib-cpp_windowsarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/mrclib/mrclib-cpp/2027.1.3/mrclib-cpp-2027.1.3-windowsarm64.zip",
        sha256 = "2b86f455dd20ccdeb4791ff13a92f35beccb24efaf188a7f73ea348e861ac979",
        build_file = "@bzlmodrio-allwpilib//private/cpp/mrclib:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_mrclib_mrclib-cpp_linuxsystemcore",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/mrclib/mrclib-cpp/2027.1.3/mrclib-cpp-2027.1.3-linuxsystemcore.zip",
        sha256 = "53bb1c6c7526bdfd12b4713468fd08dcead0cff2a0a1e2640a590092895efa84",
        build_file = "@bzlmodrio-allwpilib//private/cpp/mrclib:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_mrclib_mrclib-cpp_linuxarm64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/mrclib/mrclib-cpp/2027.1.3/mrclib-cpp-2027.1.3-linuxarm64.zip",
        sha256 = "a5336fec10a9582769fc7cc0c256b65b6baf01636c19123b088288b733c83794",
        build_file = "@bzlmodrio-allwpilib//private/cpp/mrclib:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_mrclib_mrclib-cpp_linuxx86-64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/mrclib/mrclib-cpp/2027.1.3/mrclib-cpp-2027.1.3-linuxx86-64.zip",
        sha256 = "440e818329856ad0877f486a7b503f6a8b5020f2b5c2b31768c47e521b56b5eb",
        build_file = "@bzlmodrio-allwpilib//private/cpp/mrclib:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_mrclib_mrclib-cpp_osxuniversaldebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/mrclib/mrclib-cpp/2027.1.3/mrclib-cpp-2027.1.3-osxuniversal.zip",
        sha256 = "1ff540b23c19d1082e0f20857849cbbacf95ac4a6216a86c86de8795e353fec5",
        build_file = "@bzlmodrio-allwpilib//private/cpp/mrclib:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libmrclib.dylib osx/universal/shared/libmrclib.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_mrclib_mrclib-cpp_windowsx86-64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/mrclib/mrclib-cpp/2027.1.3/mrclib-cpp-2027.1.3-windowsx86-64.zip",
        sha256 = "8365e77d48d56013b4e0d323e003b9de47b7678ed9cebc107dc49bef3b1980ce",
        build_file = "@bzlmodrio-allwpilib//private/cpp/mrclib:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_mrclib_mrclib-cpp_windowsarm64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/mrclib/mrclib-cpp/2027.1.3/mrclib-cpp-2027.1.3-windowsarm64.zip",
        sha256 = "2b86f455dd20ccdeb4791ff13a92f35beccb24efaf188a7f73ea348e861ac979",
        build_file = "@bzlmodrio-allwpilib//private/cpp/mrclib:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_mrclib_mrclib-cpp_linuxsystemcoredebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/mrclib/mrclib-cpp/2027.1.3/mrclib-cpp-2027.1.3-linuxsystemcore.zip",
        sha256 = "53bb1c6c7526bdfd12b4713468fd08dcead0cff2a0a1e2640a590092895efa84",
        build_file = "@bzlmodrio-allwpilib//private/cpp/mrclib:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_thirdparty_libsdl-gpu_headers",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/thirdparty/libsdl-gpu/3.4.12-6/libsdl-gpu-3.4.12-6-headers.zip",
        sha256 = "26f37b3428581829331778572e2c3809b64d9ad4fd0cbbb9861daf9ca8a7a0b8",
        build_file_content = cc_library_headers,
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_thirdparty_libsdl-gpu_linuxarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/thirdparty/libsdl-gpu/3.4.12-6/libsdl-gpu-3.4.12-6-linuxarm64shared.zip",
        sha256 = "e71514a126a3f365d34a661a35ed3837bbe3fa0ecd833f5baf7008280703399b",
        build_file = "@bzlmodrio-allwpilib//private/cpp/libsdlgpu:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_thirdparty_libsdl-gpu_linuxx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/thirdparty/libsdl-gpu/3.4.12-6/libsdl-gpu-3.4.12-6-linuxx86-64shared.zip",
        sha256 = "40186c0c3e8e4f27107e648cc24d8e1111c96d4fb1643bf90dc8e87bf0386ef0",
        build_file = "@bzlmodrio-allwpilib//private/cpp/libsdlgpu:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_thirdparty_libsdl-gpu_osxuniversal",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/thirdparty/libsdl-gpu/3.4.12-6/libsdl-gpu-3.4.12-6-osxuniversalshared.zip",
        sha256 = "045b6f87e14092a98d0d53a26affe4e361f51b5fbce8c1821726bfb8d936ffc5",
        build_file = "@bzlmodrio-allwpilib//private/cpp/libsdlgpu:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_thirdparty_libsdl-gpu_windowsx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/thirdparty/libsdl-gpu/3.4.12-6/libsdl-gpu-3.4.12-6-windowsx86-64shared.zip",
        sha256 = "cba4853e861c4cda13a155996f6f91e6da952a814aa46f0849e4b2e893297af0",
        build_file = "@bzlmodrio-allwpilib//private/cpp/libsdlgpu:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_thirdparty_libsdl-gpu_windowsarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/thirdparty/libsdl-gpu/3.4.12-6/libsdl-gpu-3.4.12-6-windowsarm64shared.zip",
        sha256 = "ba2a49c4e5066b3001586abfabb6e780e6348722d1c36eb3a60d08b82edb794b",
        build_file = "@bzlmodrio-allwpilib//private/cpp/libsdlgpu:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_thirdparty_libsdl-gpu_linuxarm64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/thirdparty/libsdl-gpu/3.4.12-6/libsdl-gpu-3.4.12-6-linuxarm64shareddebug.zip",
        sha256 = "719731e1240c3ae29706299346550528f73e65702febb9f25a5b1036822ca64b",
        build_file = "@bzlmodrio-allwpilib//private/cpp/libsdlgpu:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_thirdparty_libsdl-gpu_linuxx86-64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/thirdparty/libsdl-gpu/3.4.12-6/libsdl-gpu-3.4.12-6-linuxx86-64shareddebug.zip",
        sha256 = "0a0cc113c49d5795cfeda6604ec2dfbffbbbcd2ed2ad83a3c324f5a22a388db5",
        build_file = "@bzlmodrio-allwpilib//private/cpp/libsdlgpu:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_thirdparty_libsdl-gpu_osxuniversaldebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/thirdparty/libsdl-gpu/3.4.12-6/libsdl-gpu-3.4.12-6-osxuniversalshareddebug.zip",
        sha256 = "27647ec022155dbf159efb9084825331c79eb9400d800bb5a2b76a785dd9e520",
        build_file = "@bzlmodrio-allwpilib//private/cpp/libsdlgpu:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_thirdparty_libsdl-gpu_windowsx86-64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/thirdparty/libsdl-gpu/3.4.12-6/libsdl-gpu-3.4.12-6-windowsx86-64shareddebug.zip",
        sha256 = "b890b2ea9c9171a7a0d0234d37b0d645ac24657f4811e4c550026fc2177de398",
        build_file = "@bzlmodrio-allwpilib//private/cpp/libsdlgpu:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_thirdparty_libsdl-gpu_windowsarm64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/thirdparty/libsdl-gpu/3.4.12-6/libsdl-gpu-3.4.12-6-windowsarm64shareddebug.zip",
        sha256 = "97c55d036d89258d22626072df70ce68bb35fa402d33700623c9eed6b0d38118",
        build_file = "@bzlmodrio-allwpilib//private/cpp/libsdlgpu:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_datalog_datalog-cpp_headers",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/datalog/datalog-cpp/2027.1-1.0-beta/datalog-cpp-2027.1-1.0-beta-headers.zip",
        sha256 = "4324b31673f09079b69706e7e3c90daa63f31c87a046f512a119adc965dbe4e0",
        build_file_content = cc_library_headers,
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_datalog_datalog-cpp_sources",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/datalog/datalog-cpp/2027.1-1.0-beta/datalog-cpp-2027.1-1.0-beta-sources.zip",
        sha256 = "9ee034f4279574735f33776ca28e2881546237ac8cf759fed11221b7a1db0d6c",
        build_file_content = cc_library_sources,
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_datalog_datalog-cpp_linuxarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/datalog/datalog-cpp/2027.1-1.0-beta/datalog-cpp-2027.1-1.0-beta-linuxarm64.zip",
        sha256 = "80ce076ef1153b202bfe43583f7ca1c502a0e1d1ce151c52f5d6f59486232eed",
        build_file = "@bzlmodrio-allwpilib//private/cpp/datalog:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_datalog_datalog-cpp_linuxx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/datalog/datalog-cpp/2027.1-1.0-beta/datalog-cpp-2027.1-1.0-beta-linuxx86-64.zip",
        sha256 = "27008050c787dacefc11de95be62722d234431cd4c4ab218f011e5c2f56fb395",
        build_file = "@bzlmodrio-allwpilib//private/cpp/datalog:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_datalog_datalog-cpp_osxuniversal",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/datalog/datalog-cpp/2027.1-1.0-beta/datalog-cpp-2027.1-1.0-beta-osxuniversal.zip",
        sha256 = "37b142f1f14e94bf0b53c8644e6cc5b23e8bf7cfba993fef360e0871a1af6f59",
        build_file = "@bzlmodrio-allwpilib//private/cpp/datalog:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libdatalog.dylib osx/universal/shared/libdatalog.dylib",
            "install_name_tool -change libwpiutil.dylib @rpath/libwpiutil.dylib osx/universal/shared/libdatalog.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_datalog_datalog-cpp_windowsx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/datalog/datalog-cpp/2027.1-1.0-beta/datalog-cpp-2027.1-1.0-beta-windowsx86-64.zip",
        sha256 = "138f4ac876fd987052ed558a0f37b4a687b0d4fe2e4ee2bc3d9b810804a339b3",
        build_file = "@bzlmodrio-allwpilib//private/cpp/datalog:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_datalog_datalog-cpp_windowsarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/datalog/datalog-cpp/2027.1-1.0-beta/datalog-cpp-2027.1-1.0-beta-windowsarm64.zip",
        sha256 = "f2e68c7731082e83e30ea5136307be9d649b6f9eeb338ed8f0dae5645729ce83",
        build_file = "@bzlmodrio-allwpilib//private/cpp/datalog:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_datalog_datalog-cpp_linuxarm64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/datalog/datalog-cpp/2027.1-1.0-beta/datalog-cpp-2027.1-1.0-beta-linuxarm64static.zip",
        sha256 = "af89794b3db0627b1e285fd22765211a4929c390b61e303a10b5cc4276621fb8",
        build_file = "@bzlmodrio-allwpilib//private/cpp/datalog:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_datalog_datalog-cpp_linuxx86-64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/datalog/datalog-cpp/2027.1-1.0-beta/datalog-cpp-2027.1-1.0-beta-linuxx86-64static.zip",
        sha256 = "9263fc7157ae77ee4f12cfa669e453fa34b1ba7cef850db3c4ae80a7dbef3f23",
        build_file = "@bzlmodrio-allwpilib//private/cpp/datalog:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_datalog_datalog-cpp_osxuniversalstatic",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/datalog/datalog-cpp/2027.1-1.0-beta/datalog-cpp-2027.1-1.0-beta-osxuniversalstatic.zip",
        sha256 = "cb62dfe6ad5980e9cc6e6c2554d51683841c6dea78c21daad02506abf17a572b",
        build_file = "@bzlmodrio-allwpilib//private/cpp/datalog:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_datalog_datalog-cpp_windowsx86-64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/datalog/datalog-cpp/2027.1-1.0-beta/datalog-cpp-2027.1-1.0-beta-windowsx86-64static.zip",
        sha256 = "f6db946ff0a5974e688a25ad4f89ce0354317be3c10c8797ba4348290c61f9e1",
        build_file = "@bzlmodrio-allwpilib//private/cpp/datalog:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_datalog_datalog-cpp_windowsarm64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/datalog/datalog-cpp/2027.1-1.0-beta/datalog-cpp-2027.1-1.0-beta-windowsarm64static.zip",
        sha256 = "95a2fa98fbb3d7dc9312665e81aacd48337b39064663b9d088afd26b53714bc6",
        build_file = "@bzlmodrio-allwpilib//private/cpp/datalog:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_datalog_datalog-cpp_linuxarm64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/datalog/datalog-cpp/2027.1-1.0-beta/datalog-cpp-2027.1-1.0-beta-linuxarm64debug.zip",
        sha256 = "b2f3dab0036748914415e703329ed027ce5b78420adee21275573af1177fcece",
        build_file = "@bzlmodrio-allwpilib//private/cpp/datalog:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_datalog_datalog-cpp_linuxx86-64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/datalog/datalog-cpp/2027.1-1.0-beta/datalog-cpp-2027.1-1.0-beta-linuxx86-64debug.zip",
        sha256 = "e5eda9b7ae07f94faa3661b4e3ecd66590d2feb5dd3763d4081d7ca524c0c23d",
        build_file = "@bzlmodrio-allwpilib//private/cpp/datalog:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_datalog_datalog-cpp_osxuniversaldebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/datalog/datalog-cpp/2027.1-1.0-beta/datalog-cpp-2027.1-1.0-beta-osxuniversaldebug.zip",
        sha256 = "388c41a28ba31bb4c42ce2924f7c7fc2789acfdbb1ec08f78c9494515a51d4a0",
        build_file = "@bzlmodrio-allwpilib//private/cpp/datalog:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libdatalog.dylib osx/universal/shared/libdatalog.dylib",
            "install_name_tool -change libwpiutil.dylib @rpath/libwpiutil.dylib osx/universal/shared/libdatalog.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_datalog_datalog-cpp_windowsx86-64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/datalog/datalog-cpp/2027.1-1.0-beta/datalog-cpp-2027.1-1.0-beta-windowsx86-64debug.zip",
        sha256 = "5022632dd6c7a9c55104b5b26c478c47e9c9df9ed6aa8185ebf152ec8e4c0eac",
        build_file = "@bzlmodrio-allwpilib//private/cpp/datalog:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_datalog_datalog-cpp_windowsarm64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/datalog/datalog-cpp/2027.1-1.0-beta/datalog-cpp-2027.1-1.0-beta-windowsarm64debug.zip",
        sha256 = "66be15895d578ec620af0ae1a76442e78bf060684ad952c757d74dc8cf0143aa",
        build_file = "@bzlmodrio-allwpilib//private/cpp/datalog:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_datalog_datalog-cpp_linuxarm64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/datalog/datalog-cpp/2027.1-1.0-beta/datalog-cpp-2027.1-1.0-beta-linuxarm64staticdebug.zip",
        sha256 = "d4e458fc4fee208daad6ebe9e7fc06a2e736e15b998560e677760a9e264bae86",
        build_file = "@bzlmodrio-allwpilib//private/cpp/datalog:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_datalog_datalog-cpp_linuxx86-64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/datalog/datalog-cpp/2027.1-1.0-beta/datalog-cpp-2027.1-1.0-beta-linuxx86-64staticdebug.zip",
        sha256 = "53b8d3b3d2110796a92ee195138384977b6c9399519cb64d50311b60337b4afd",
        build_file = "@bzlmodrio-allwpilib//private/cpp/datalog:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_datalog_datalog-cpp_osxuniversalstaticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/datalog/datalog-cpp/2027.1-1.0-beta/datalog-cpp-2027.1-1.0-beta-osxuniversalstaticdebug.zip",
        sha256 = "511b97e5b95f7adf163ddb5182036d8b116bfe9779b2aa9d0ea61949c598a7c6",
        build_file = "@bzlmodrio-allwpilib//private/cpp/datalog:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_datalog_datalog-cpp_windowsx86-64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/datalog/datalog-cpp/2027.1-1.0-beta/datalog-cpp-2027.1-1.0-beta-windowsx86-64staticdebug.zip",
        sha256 = "a602551beff18579e00971d313b84617386496e276d65b634f583215093fd889",
        build_file = "@bzlmodrio-allwpilib//private/cpp/datalog:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_datalog_datalog-cpp_windowsarm64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/datalog/datalog-cpp/2027.1-1.0-beta/datalog-cpp-2027.1-1.0-beta-windowsarm64staticdebug.zip",
        sha256 = "0015e4258183df94e15f7fcc6db26ed16fae49be6442fccac5e519dedbae9228",
        build_file = "@bzlmodrio-allwpilib//private/cpp/datalog:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_datalog_datalog-cpp_linuxsystemcore",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/datalog/datalog-cpp/2027.1-1.0-beta/datalog-cpp-2027.1-1.0-beta-linuxsystemcore.zip",
        sha256 = "9084384a274fa3a78c492e0c624afecc92f4152ba9700c549ff9ac1f1e12d079",
        build_file = "@bzlmodrio-allwpilib//private/cpp/datalog:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_datalog_datalog-cpp_linuxsystemcorestatic",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/datalog/datalog-cpp/2027.1-1.0-beta/datalog-cpp-2027.1-1.0-beta-linuxsystemcorestatic.zip",
        sha256 = "184cbdcc708f55558b8ed54cf55dca6b7acfb014b9ae4d9450a42ef6d92d6838",
        build_file = "@bzlmodrio-allwpilib//private/cpp/datalog:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_datalog_datalog-cpp_linuxsystemcoredebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/datalog/datalog-cpp/2027.1-1.0-beta/datalog-cpp-2027.1-1.0-beta-linuxsystemcoredebug.zip",
        sha256 = "1c00a2242c19205f9ac5adfadbeaac5aebcd510a6ddd25bfd8bdf111d14b8a67",
        build_file = "@bzlmodrio-allwpilib//private/cpp/datalog:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_datalog_datalog-cpp_linuxsystemcorestaticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/datalog/datalog-cpp/2027.1-1.0-beta/datalog-cpp-2027.1-1.0-beta-linuxsystemcorestaticdebug.zip",
        sha256 = "c21ddb7e0a9a57cc620660a7aac77c8385dcb807734b9e898037f7851d1f5aed",
        build_file = "@bzlmodrio-allwpilib//private/cpp/datalog:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_telemetry_telemetry-cpp_headers",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/telemetry/telemetry-cpp/2027.1-1.0-beta/telemetry-cpp-2027.1-1.0-beta-headers.zip",
        sha256 = "935036fc814e22df6239334233a55d6df95ae1424a752c17236358b0813f0fa4",
        build_file_content = cc_library_headers,
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_telemetry_telemetry-cpp_sources",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/telemetry/telemetry-cpp/2027.1-1.0-beta/telemetry-cpp-2027.1-1.0-beta-sources.zip",
        sha256 = "2efb27922c0fe97db1f4ef019973db6008f068dac696e158b68c2e45d9ba30ce",
        build_file_content = cc_library_sources,
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_telemetry_telemetry-cpp_linuxarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/telemetry/telemetry-cpp/2027.1-1.0-beta/telemetry-cpp-2027.1-1.0-beta-linuxarm64.zip",
        sha256 = "5bb92b4bfa3c30235092bee040b92bdac15aa39dce8079162f3ebfecf6de43a6",
        build_file = "@bzlmodrio-allwpilib//private/cpp/telemetry:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_telemetry_telemetry-cpp_linuxx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/telemetry/telemetry-cpp/2027.1-1.0-beta/telemetry-cpp-2027.1-1.0-beta-linuxx86-64.zip",
        sha256 = "25009e507b622265862b3e47f20193ff3fd51419bc4e1354cc8beaf8603cd15c",
        build_file = "@bzlmodrio-allwpilib//private/cpp/telemetry:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_telemetry_telemetry-cpp_osxuniversal",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/telemetry/telemetry-cpp/2027.1-1.0-beta/telemetry-cpp-2027.1-1.0-beta-osxuniversal.zip",
        sha256 = "caa256eaa38b41e6a1a1b493a157028db1a937e8746d9c1c26005c9cc68b9dfb",
        build_file = "@bzlmodrio-allwpilib//private/cpp/telemetry:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libtelemetry.dylib osx/universal/shared/libtelemetry.dylib",
            "install_name_tool -change libwpiutil.dylib @rpath/libwpiutil.dylib osx/universal/shared/libtelemetry.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_telemetry_telemetry-cpp_windowsx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/telemetry/telemetry-cpp/2027.1-1.0-beta/telemetry-cpp-2027.1-1.0-beta-windowsx86-64.zip",
        sha256 = "cc2401e0f6b7068719844102759b93e412246a1660cbff13a8ab15310745c6d0",
        build_file = "@bzlmodrio-allwpilib//private/cpp/telemetry:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_telemetry_telemetry-cpp_windowsarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/telemetry/telemetry-cpp/2027.1-1.0-beta/telemetry-cpp-2027.1-1.0-beta-windowsarm64.zip",
        sha256 = "08243e73cee4ff26baa80fe6b44755628cf17ec28124f08b279f799155911706",
        build_file = "@bzlmodrio-allwpilib//private/cpp/telemetry:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_telemetry_telemetry-cpp_linuxarm64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/telemetry/telemetry-cpp/2027.1-1.0-beta/telemetry-cpp-2027.1-1.0-beta-linuxarm64static.zip",
        sha256 = "349cd44329a3337c6d294d2768bee9e03d9fe2e481b984ed778f996b460639e5",
        build_file = "@bzlmodrio-allwpilib//private/cpp/telemetry:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_telemetry_telemetry-cpp_linuxx86-64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/telemetry/telemetry-cpp/2027.1-1.0-beta/telemetry-cpp-2027.1-1.0-beta-linuxx86-64static.zip",
        sha256 = "04c091cb9ff95df5ee372af82377633f2ce5d703087a3a314de8bf34a446396a",
        build_file = "@bzlmodrio-allwpilib//private/cpp/telemetry:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_telemetry_telemetry-cpp_osxuniversalstatic",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/telemetry/telemetry-cpp/2027.1-1.0-beta/telemetry-cpp-2027.1-1.0-beta-osxuniversalstatic.zip",
        sha256 = "3cb6227bfd9805c350b767c132543deea42c49d2a51b7891657738b2988a7dac",
        build_file = "@bzlmodrio-allwpilib//private/cpp/telemetry:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_telemetry_telemetry-cpp_windowsx86-64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/telemetry/telemetry-cpp/2027.1-1.0-beta/telemetry-cpp-2027.1-1.0-beta-windowsx86-64static.zip",
        sha256 = "48c599a2970e60091c3414b3cf3602c6cc66cfc87cf280f4bd1e672247866c7e",
        build_file = "@bzlmodrio-allwpilib//private/cpp/telemetry:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_telemetry_telemetry-cpp_windowsarm64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/telemetry/telemetry-cpp/2027.1-1.0-beta/telemetry-cpp-2027.1-1.0-beta-windowsarm64static.zip",
        sha256 = "c06f9bc7de8427a0be2a6326ccffe428bfa15e22159c92d8bc8173900861b47a",
        build_file = "@bzlmodrio-allwpilib//private/cpp/telemetry:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_telemetry_telemetry-cpp_linuxarm64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/telemetry/telemetry-cpp/2027.1-1.0-beta/telemetry-cpp-2027.1-1.0-beta-linuxarm64debug.zip",
        sha256 = "91722b110c281c442b595ed2b03ee1be78868096c037351a6e3aa7a753b118d6",
        build_file = "@bzlmodrio-allwpilib//private/cpp/telemetry:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_telemetry_telemetry-cpp_linuxx86-64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/telemetry/telemetry-cpp/2027.1-1.0-beta/telemetry-cpp-2027.1-1.0-beta-linuxx86-64debug.zip",
        sha256 = "516afee24469d94ce2fbda034dad33f7b5fa51f5dc766a49c6c3f9f974a14c08",
        build_file = "@bzlmodrio-allwpilib//private/cpp/telemetry:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_telemetry_telemetry-cpp_osxuniversaldebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/telemetry/telemetry-cpp/2027.1-1.0-beta/telemetry-cpp-2027.1-1.0-beta-osxuniversaldebug.zip",
        sha256 = "66b55ed24810585ee75d4f28a0be7a3f70a8dc6443fc582f9f1419b47ecb2954",
        build_file = "@bzlmodrio-allwpilib//private/cpp/telemetry:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libtelemetry.dylib osx/universal/shared/libtelemetry.dylib",
            "install_name_tool -change libwpiutil.dylib @rpath/libwpiutil.dylib osx/universal/shared/libtelemetry.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_telemetry_telemetry-cpp_windowsx86-64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/telemetry/telemetry-cpp/2027.1-1.0-beta/telemetry-cpp-2027.1-1.0-beta-windowsx86-64debug.zip",
        sha256 = "4f9598e71e54da430ff42dd2be39d21fcd8ade21b467bd04d9c89a7a6db8b0cb",
        build_file = "@bzlmodrio-allwpilib//private/cpp/telemetry:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_telemetry_telemetry-cpp_windowsarm64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/telemetry/telemetry-cpp/2027.1-1.0-beta/telemetry-cpp-2027.1-1.0-beta-windowsarm64debug.zip",
        sha256 = "4d9de0d6d609e24778541de0d7b7d22447aaf6713241fb641ac7bae84ea34bbe",
        build_file = "@bzlmodrio-allwpilib//private/cpp/telemetry:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_telemetry_telemetry-cpp_linuxarm64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/telemetry/telemetry-cpp/2027.1-1.0-beta/telemetry-cpp-2027.1-1.0-beta-linuxarm64staticdebug.zip",
        sha256 = "9179deba6f9f173fb81408357514e96bb333dcfe388ba10fcada66db44063a59",
        build_file = "@bzlmodrio-allwpilib//private/cpp/telemetry:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_telemetry_telemetry-cpp_linuxx86-64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/telemetry/telemetry-cpp/2027.1-1.0-beta/telemetry-cpp-2027.1-1.0-beta-linuxx86-64staticdebug.zip",
        sha256 = "cbe6679fabec5c4cfd15e48953d1716d89827889900427d963e82b293ba97b86",
        build_file = "@bzlmodrio-allwpilib//private/cpp/telemetry:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_telemetry_telemetry-cpp_osxuniversalstaticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/telemetry/telemetry-cpp/2027.1-1.0-beta/telemetry-cpp-2027.1-1.0-beta-osxuniversalstaticdebug.zip",
        sha256 = "17e94f688690e47a77e84548c2cf7441e802a7a394bd2b6263220383636f2da1",
        build_file = "@bzlmodrio-allwpilib//private/cpp/telemetry:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_telemetry_telemetry-cpp_windowsx86-64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/telemetry/telemetry-cpp/2027.1-1.0-beta/telemetry-cpp-2027.1-1.0-beta-windowsx86-64staticdebug.zip",
        sha256 = "7ebace4b758a43ce4732c130cad452b248528e7414cab6e25e8fb8b7db2e2a48",
        build_file = "@bzlmodrio-allwpilib//private/cpp/telemetry:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_telemetry_telemetry-cpp_windowsarm64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/telemetry/telemetry-cpp/2027.1-1.0-beta/telemetry-cpp-2027.1-1.0-beta-windowsarm64staticdebug.zip",
        sha256 = "787c84afbc8dfd54ba44547f497c5dc2ded3409a5bdb7986a3bd70c3c0ff120d",
        build_file = "@bzlmodrio-allwpilib//private/cpp/telemetry:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_telemetry_telemetry-cpp_linuxsystemcore",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/telemetry/telemetry-cpp/2027.1-1.0-beta/telemetry-cpp-2027.1-1.0-beta-linuxsystemcore.zip",
        sha256 = "d9a336f6f8ddc016a1e9faaf2be5a871776c08dac4aa9b4b0e1c6fe2cd7eb195",
        build_file = "@bzlmodrio-allwpilib//private/cpp/telemetry:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_telemetry_telemetry-cpp_linuxsystemcorestatic",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/telemetry/telemetry-cpp/2027.1-1.0-beta/telemetry-cpp-2027.1-1.0-beta-linuxsystemcorestatic.zip",
        sha256 = "97e20b8eb2bd750eea3a020e65a2189f94d4fa1a4c76144d909b8e53022ae298",
        build_file = "@bzlmodrio-allwpilib//private/cpp/telemetry:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_telemetry_telemetry-cpp_linuxsystemcoredebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/telemetry/telemetry-cpp/2027.1-1.0-beta/telemetry-cpp-2027.1-1.0-beta-linuxsystemcoredebug.zip",
        sha256 = "39b2fdce1e6e2bd02e65bc0e813b2cbfdb029da1f8f0f35d5a0fd0d1bb56f454",
        build_file = "@bzlmodrio-allwpilib//private/cpp/telemetry:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_telemetry_telemetry-cpp_linuxsystemcorestaticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/telemetry/telemetry-cpp/2027.1-1.0-beta/telemetry-cpp-2027.1-1.0-beta-linuxsystemcorestaticdebug.zip",
        sha256 = "0435c9043551102f4e5b535cf77b1117f9c64e1ef7dccc5943bc9f91bf27ffe2",
        build_file = "@bzlmodrio-allwpilib//private/cpp/telemetry:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_tunables_tunables-cpp_headers",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/tunables/tunables-cpp/2027.1-1.0-beta/tunables-cpp-2027.1-1.0-beta-headers.zip",
        sha256 = "cd53952c577156ef0c97973aaa83c15c0df083e30e3190e3d648c142512dd54d",
        build_file_content = cc_library_headers,
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_tunables_tunables-cpp_sources",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/tunables/tunables-cpp/2027.1-1.0-beta/tunables-cpp-2027.1-1.0-beta-sources.zip",
        sha256 = "1b801f4b348c76f36dd3db41014e20b7685dff708b1bc9b88af6b078df6805ad",
        build_file_content = cc_library_sources,
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_tunables_tunables-cpp_linuxarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/tunables/tunables-cpp/2027.1-1.0-beta/tunables-cpp-2027.1-1.0-beta-linuxarm64.zip",
        sha256 = "907b78ed61ad55a719ddd08b2f087c8799b73c7b39644ef083db3b8aa83c19a3",
        build_file = "@bzlmodrio-allwpilib//private/cpp/tunables:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_tunables_tunables-cpp_linuxx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/tunables/tunables-cpp/2027.1-1.0-beta/tunables-cpp-2027.1-1.0-beta-linuxx86-64.zip",
        sha256 = "8f884bfc1041c0720a67f027d291cd9c69b2e15546cb25a443223431b556ec16",
        build_file = "@bzlmodrio-allwpilib//private/cpp/tunables:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_tunables_tunables-cpp_osxuniversal",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/tunables/tunables-cpp/2027.1-1.0-beta/tunables-cpp-2027.1-1.0-beta-osxuniversal.zip",
        sha256 = "4b361c542b10bff5a2f571e6002a62e161845d47ff42a299b09167ebaf0ddf68",
        build_file = "@bzlmodrio-allwpilib//private/cpp/tunables:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libtunables.dylib osx/universal/shared/libtunables.dylib",
            "install_name_tool -change libwpiutil.dylib @rpath/libwpiutil.dylib osx/universal/shared/libtunables.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_tunables_tunables-cpp_windowsx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/tunables/tunables-cpp/2027.1-1.0-beta/tunables-cpp-2027.1-1.0-beta-windowsx86-64.zip",
        sha256 = "5b8aa18783d60156cae874e92c8953ff0b35daa7b66a337df298ad3fc5bd3af6",
        build_file = "@bzlmodrio-allwpilib//private/cpp/tunables:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_tunables_tunables-cpp_windowsarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/tunables/tunables-cpp/2027.1-1.0-beta/tunables-cpp-2027.1-1.0-beta-windowsarm64.zip",
        sha256 = "0286d87dcd27759c2b278bda7060cc7abcc3aadc73a40f2989b942dbc552a1c7",
        build_file = "@bzlmodrio-allwpilib//private/cpp/tunables:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_tunables_tunables-cpp_linuxarm64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/tunables/tunables-cpp/2027.1-1.0-beta/tunables-cpp-2027.1-1.0-beta-linuxarm64static.zip",
        sha256 = "83da1023d81fdddb381f92ea87229ca5663172f588fb9678da2fb18b2c3bfc76",
        build_file = "@bzlmodrio-allwpilib//private/cpp/tunables:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_tunables_tunables-cpp_linuxx86-64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/tunables/tunables-cpp/2027.1-1.0-beta/tunables-cpp-2027.1-1.0-beta-linuxx86-64static.zip",
        sha256 = "bab0ed7601a7c6ce3921254837f68ddee22e553485a229f70faa4e904fed481c",
        build_file = "@bzlmodrio-allwpilib//private/cpp/tunables:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_tunables_tunables-cpp_osxuniversalstatic",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/tunables/tunables-cpp/2027.1-1.0-beta/tunables-cpp-2027.1-1.0-beta-osxuniversalstatic.zip",
        sha256 = "a91b52fae42033dc95df8a0463201568cdfab67be0bd5270a36a2003053d2411",
        build_file = "@bzlmodrio-allwpilib//private/cpp/tunables:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_tunables_tunables-cpp_windowsx86-64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/tunables/tunables-cpp/2027.1-1.0-beta/tunables-cpp-2027.1-1.0-beta-windowsx86-64static.zip",
        sha256 = "44b5c064759fff5388f1b2aa756717984b2db17995bfafaa3b7c203f2f9fb82e",
        build_file = "@bzlmodrio-allwpilib//private/cpp/tunables:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_tunables_tunables-cpp_windowsarm64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/tunables/tunables-cpp/2027.1-1.0-beta/tunables-cpp-2027.1-1.0-beta-windowsarm64static.zip",
        sha256 = "683970df9bed1453b4fb8de37a8dfb0ba83b17d89405d512ba3a8e607d054028",
        build_file = "@bzlmodrio-allwpilib//private/cpp/tunables:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_tunables_tunables-cpp_linuxarm64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/tunables/tunables-cpp/2027.1-1.0-beta/tunables-cpp-2027.1-1.0-beta-linuxarm64debug.zip",
        sha256 = "390307bf815c0e9bc7eed6be53baccc66e1e4487f37544dcdd6590b101b5a64f",
        build_file = "@bzlmodrio-allwpilib//private/cpp/tunables:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_tunables_tunables-cpp_linuxx86-64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/tunables/tunables-cpp/2027.1-1.0-beta/tunables-cpp-2027.1-1.0-beta-linuxx86-64debug.zip",
        sha256 = "7a9a6edb0aa00f966b1e882a821b63027883a400e9fa6614cd67c966f9a050a7",
        build_file = "@bzlmodrio-allwpilib//private/cpp/tunables:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_tunables_tunables-cpp_osxuniversaldebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/tunables/tunables-cpp/2027.1-1.0-beta/tunables-cpp-2027.1-1.0-beta-osxuniversaldebug.zip",
        sha256 = "bbab42cf2bca3a6c29a6ced06810d2d1cb810f4608ca750d240af4aa60687d2d",
        build_file = "@bzlmodrio-allwpilib//private/cpp/tunables:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libtunables.dylib osx/universal/shared/libtunables.dylib",
            "install_name_tool -change libwpiutil.dylib @rpath/libwpiutil.dylib osx/universal/shared/libtunables.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_tunables_tunables-cpp_windowsx86-64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/tunables/tunables-cpp/2027.1-1.0-beta/tunables-cpp-2027.1-1.0-beta-windowsx86-64debug.zip",
        sha256 = "7cfa60f45389742f13ae5063c889ad386cbbd3b827d765e48da468f27c67b4f6",
        build_file = "@bzlmodrio-allwpilib//private/cpp/tunables:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_tunables_tunables-cpp_windowsarm64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/tunables/tunables-cpp/2027.1-1.0-beta/tunables-cpp-2027.1-1.0-beta-windowsarm64debug.zip",
        sha256 = "ca1eaa85c5d7c991f8a903d37de41ac42ae9c16bf129b400913947391bae1b4c",
        build_file = "@bzlmodrio-allwpilib//private/cpp/tunables:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_tunables_tunables-cpp_linuxarm64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/tunables/tunables-cpp/2027.1-1.0-beta/tunables-cpp-2027.1-1.0-beta-linuxarm64staticdebug.zip",
        sha256 = "c0516facf07f5ad9c024f1ca0e63a091eee28cdaa313933b35106864b3674b64",
        build_file = "@bzlmodrio-allwpilib//private/cpp/tunables:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_tunables_tunables-cpp_linuxx86-64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/tunables/tunables-cpp/2027.1-1.0-beta/tunables-cpp-2027.1-1.0-beta-linuxx86-64staticdebug.zip",
        sha256 = "e62338030c68e96f68a92b22ee1cf0019b9e409aaab3d74be9a12f669aa41103",
        build_file = "@bzlmodrio-allwpilib//private/cpp/tunables:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_tunables_tunables-cpp_osxuniversalstaticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/tunables/tunables-cpp/2027.1-1.0-beta/tunables-cpp-2027.1-1.0-beta-osxuniversalstaticdebug.zip",
        sha256 = "a849e27c99fd04db3444990cbabbc06eeef2f2cd595035c91fd8aafe77bca8d4",
        build_file = "@bzlmodrio-allwpilib//private/cpp/tunables:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_tunables_tunables-cpp_windowsx86-64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/tunables/tunables-cpp/2027.1-1.0-beta/tunables-cpp-2027.1-1.0-beta-windowsx86-64staticdebug.zip",
        sha256 = "c83f8464b2fb50ca26f85322ca23b70c4f8b2fcb45cc83b4ec743ea6b65ea4c2",
        build_file = "@bzlmodrio-allwpilib//private/cpp/tunables:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_tunables_tunables-cpp_windowsarm64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/tunables/tunables-cpp/2027.1-1.0-beta/tunables-cpp-2027.1-1.0-beta-windowsarm64staticdebug.zip",
        sha256 = "e8077c0b3d5a07f50f560a4f7de5fcf8311b50f2627537fb1bc587a3fb88b1cc",
        build_file = "@bzlmodrio-allwpilib//private/cpp/tunables:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_tunables_tunables-cpp_linuxsystemcore",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/tunables/tunables-cpp/2027.1-1.0-beta/tunables-cpp-2027.1-1.0-beta-linuxsystemcore.zip",
        sha256 = "d6a624a578dc8cfb28342e95aca19995c61bc597e1175e5a94b93c7b0097f908",
        build_file = "@bzlmodrio-allwpilib//private/cpp/tunables:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_tunables_tunables-cpp_linuxsystemcorestatic",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/tunables/tunables-cpp/2027.1-1.0-beta/tunables-cpp-2027.1-1.0-beta-linuxsystemcorestatic.zip",
        sha256 = "ba9ded2478e0e6e526e8b6372a2187c72bce2ed9ab7a1cb3f8e88b64819d904d",
        build_file = "@bzlmodrio-allwpilib//private/cpp/tunables:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_tunables_tunables-cpp_linuxsystemcoredebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/tunables/tunables-cpp/2027.1-1.0-beta/tunables-cpp-2027.1-1.0-beta-linuxsystemcoredebug.zip",
        sha256 = "5b58e875379790851e78acb1630d2e133c2180f3b8c156eb99ee5398bc32760e",
        build_file = "@bzlmodrio-allwpilib//private/cpp/tunables:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_tunables_tunables-cpp_linuxsystemcorestaticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/tunables/tunables-cpp/2027.1-1.0-beta/tunables-cpp-2027.1-1.0-beta-linuxsystemcorestaticdebug.zip",
        sha256 = "06c4ec8c62434d8f45dd912702c9fed35146d26c0b0a4746b20b31fe373558b5",
        build_file = "@bzlmodrio-allwpilib//private/cpp/tunables:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpinet_wpinet-cpp_headers",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpinet/wpinet-cpp/2027.1-1.0-beta/wpinet-cpp-2027.1-1.0-beta-headers.zip",
        sha256 = "7fa526447950364959772a5c88f39024e5a51c6c5cf51fdc44199e944ec7e4bb",
        build_file_content = cc_library_headers,
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpinet_wpinet-cpp_sources",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpinet/wpinet-cpp/2027.1-1.0-beta/wpinet-cpp-2027.1-1.0-beta-sources.zip",
        sha256 = "ecaf1d69b669db9b3f7cb9e4ef31fa68402db39c5e8477e84211f63b569dd8be",
        build_file_content = cc_library_sources,
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpinet_wpinet-cpp_linuxarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpinet/wpinet-cpp/2027.1-1.0-beta/wpinet-cpp-2027.1-1.0-beta-linuxarm64.zip",
        sha256 = "4ebe615d870b8e73767390be61600e09fcf94652adff2bc950074efed6bdf0fe",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpinet:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpinet_wpinet-cpp_linuxx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpinet/wpinet-cpp/2027.1-1.0-beta/wpinet-cpp-2027.1-1.0-beta-linuxx86-64.zip",
        sha256 = "351723be7e9d55d9a86948a9a227b9963da64c7765acbce5c5b83274a4669c9f",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpinet:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpinet_wpinet-cpp_osxuniversal",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpinet/wpinet-cpp/2027.1-1.0-beta/wpinet-cpp-2027.1-1.0-beta-osxuniversal.zip",
        sha256 = "0aa0be0db1a218dcf2b2df0fe119cd032f2564bdba7f9bc043bff8a1ae94efc7",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpinet:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libwpinet.dylib osx/universal/shared/libwpinet.dylib",
            "install_name_tool -change libwpiutil.dylib @rpath/libwpiutil.dylib osx/universal/shared/libwpinet.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpinet_wpinet-cpp_windowsx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpinet/wpinet-cpp/2027.1-1.0-beta/wpinet-cpp-2027.1-1.0-beta-windowsx86-64.zip",
        sha256 = "c5a6eca5d1423b544d29e7c1eff35c09b398d6dfb201f0a00449805a476fe1b3",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpinet:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpinet_wpinet-cpp_windowsarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpinet/wpinet-cpp/2027.1-1.0-beta/wpinet-cpp-2027.1-1.0-beta-windowsarm64.zip",
        sha256 = "668eeb123cf8f386b058fdfbba5baad0c85eeac3c3a204b09fbe39f04cf9e280",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpinet:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpinet_wpinet-cpp_linuxarm64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpinet/wpinet-cpp/2027.1-1.0-beta/wpinet-cpp-2027.1-1.0-beta-linuxarm64static.zip",
        sha256 = "f7ae63cff43c818a03b8066ae9e1e3185d455c852f24befb10537f79941c3fa2",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpinet:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpinet_wpinet-cpp_linuxx86-64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpinet/wpinet-cpp/2027.1-1.0-beta/wpinet-cpp-2027.1-1.0-beta-linuxx86-64static.zip",
        sha256 = "77d1564d26bf58b4108568a0c7217ce257eb85de895d226f1766a6fd38b9137e",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpinet:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpinet_wpinet-cpp_osxuniversalstatic",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpinet/wpinet-cpp/2027.1-1.0-beta/wpinet-cpp-2027.1-1.0-beta-osxuniversalstatic.zip",
        sha256 = "0bef58ee5487e45c695e586180143144f6b43f768d642bd852e3fbdaa3bd3321",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpinet:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpinet_wpinet-cpp_windowsx86-64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpinet/wpinet-cpp/2027.1-1.0-beta/wpinet-cpp-2027.1-1.0-beta-windowsx86-64static.zip",
        sha256 = "1f852f0832f090162e8c88210a512fc27d65cc2a5bae16f9202fd4dc1ed03541",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpinet:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpinet_wpinet-cpp_windowsarm64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpinet/wpinet-cpp/2027.1-1.0-beta/wpinet-cpp-2027.1-1.0-beta-windowsarm64static.zip",
        sha256 = "6cc618095207130deaf5801749a100f7c31f24af01c8d5810a5e3bcbb415fc40",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpinet:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpinet_wpinet-cpp_linuxarm64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpinet/wpinet-cpp/2027.1-1.0-beta/wpinet-cpp-2027.1-1.0-beta-linuxarm64debug.zip",
        sha256 = "89aac76e08ae98429db28f2fab8c801d6b1f02c49fe8fe51530c1c07d8292abb",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpinet:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpinet_wpinet-cpp_linuxx86-64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpinet/wpinet-cpp/2027.1-1.0-beta/wpinet-cpp-2027.1-1.0-beta-linuxx86-64debug.zip",
        sha256 = "94f688ae0b2acabc5de1f66d0fcbb081bd6d593f95a7424a5d74d139dfe92edf",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpinet:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpinet_wpinet-cpp_osxuniversaldebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpinet/wpinet-cpp/2027.1-1.0-beta/wpinet-cpp-2027.1-1.0-beta-osxuniversaldebug.zip",
        sha256 = "0c0c2c67cb5df9fd226649e796f4a35633da21374ed062f4e4c2474a9315b8eb",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpinet:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libwpinet.dylib osx/universal/shared/libwpinet.dylib",
            "install_name_tool -change libwpiutil.dylib @rpath/libwpiutil.dylib osx/universal/shared/libwpinet.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpinet_wpinet-cpp_windowsx86-64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpinet/wpinet-cpp/2027.1-1.0-beta/wpinet-cpp-2027.1-1.0-beta-windowsx86-64debug.zip",
        sha256 = "23c78f83e01997ac4f9a3bd485b8419e83e68da04c24b74503a94c7f9d7cc368",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpinet:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpinet_wpinet-cpp_windowsarm64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpinet/wpinet-cpp/2027.1-1.0-beta/wpinet-cpp-2027.1-1.0-beta-windowsarm64debug.zip",
        sha256 = "785d6244747cf78944dc0956c5f9eef896931bac15456eff01d5c657419555d2",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpinet:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpinet_wpinet-cpp_linuxarm64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpinet/wpinet-cpp/2027.1-1.0-beta/wpinet-cpp-2027.1-1.0-beta-linuxarm64staticdebug.zip",
        sha256 = "a46e456cc57615df2ac36347589bc2245867f40c43afe0b0949c8832786bb698",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpinet:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpinet_wpinet-cpp_linuxx86-64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpinet/wpinet-cpp/2027.1-1.0-beta/wpinet-cpp-2027.1-1.0-beta-linuxx86-64staticdebug.zip",
        sha256 = "e0a0d49536b34a40c8b3087eeea66106e270c07c4545480034c18b651f073aa1",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpinet:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpinet_wpinet-cpp_osxuniversalstaticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpinet/wpinet-cpp/2027.1-1.0-beta/wpinet-cpp-2027.1-1.0-beta-osxuniversalstaticdebug.zip",
        sha256 = "53c1768c3671d20a6a5abc5e7bdb4585a42efa26c814bc47f45e641df549ab80",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpinet:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpinet_wpinet-cpp_windowsx86-64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpinet/wpinet-cpp/2027.1-1.0-beta/wpinet-cpp-2027.1-1.0-beta-windowsx86-64staticdebug.zip",
        sha256 = "e1296e10ff7497d224393522e0694a1a57310135a9cfcdcb06d9118b98fac42f",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpinet:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpinet_wpinet-cpp_windowsarm64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpinet/wpinet-cpp/2027.1-1.0-beta/wpinet-cpp-2027.1-1.0-beta-windowsarm64staticdebug.zip",
        sha256 = "95518d012c4bfd758dcbd74292a0dc9f486d4f31d01ae2cf21a6919799a49ff1",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpinet:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpinet_wpinet-cpp_linuxsystemcore",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpinet/wpinet-cpp/2027.1-1.0-beta/wpinet-cpp-2027.1-1.0-beta-linuxsystemcore.zip",
        sha256 = "a0462fbe238e5b76dab0bb43cc1cf5d17636ec75fb33c068b9b063b72e7551ad",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpinet:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpinet_wpinet-cpp_linuxsystemcorestatic",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpinet/wpinet-cpp/2027.1-1.0-beta/wpinet-cpp-2027.1-1.0-beta-linuxsystemcorestatic.zip",
        sha256 = "f323d76afc4c0965ad51181b2c71514cd6374a653a5ee13c5b7c26a8d2b596fe",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpinet:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpinet_wpinet-cpp_linuxsystemcoredebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpinet/wpinet-cpp/2027.1-1.0-beta/wpinet-cpp-2027.1-1.0-beta-linuxsystemcoredebug.zip",
        sha256 = "9303834e3b56a8751a080ff8ba7967584099b629fc007789ccdbedfee58fa480",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpinet:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpinet_wpinet-cpp_linuxsystemcorestaticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpinet/wpinet-cpp/2027.1-1.0-beta/wpinet-cpp-2027.1-1.0-beta-linuxsystemcorestaticdebug.zip",
        sha256 = "09141806d875ae734aaf5f3f027553369667b316c2047d8ef040c8ad9913178d",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpinet:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpimath_wpimath-cpp_headers",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpimath/wpimath-cpp/2027.1-1.0-beta/wpimath-cpp-2027.1-1.0-beta-headers.zip",
        sha256 = "c6f62fc21174249df2af866352ba312f419eefb0669a1e4bcf7e18c7cc2ee85f",
        build_file_content = cc_library_headers,
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpimath_wpimath-cpp_sources",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpimath/wpimath-cpp/2027.1-1.0-beta/wpimath-cpp-2027.1-1.0-beta-sources.zip",
        sha256 = "d46e66c94591cd86ed92698654bc4b351a5149f93fe750916030d2f7a075ffcf",
        build_file_content = cc_library_sources,
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpimath_wpimath-cpp_linuxarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpimath/wpimath-cpp/2027.1-1.0-beta/wpimath-cpp-2027.1-1.0-beta-linuxarm64.zip",
        sha256 = "4fa3c1302bcfe6abb7b33fea077c258798082714bd0903ba5ab0728aec9dd958",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpimath:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpimath_wpimath-cpp_linuxx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpimath/wpimath-cpp/2027.1-1.0-beta/wpimath-cpp-2027.1-1.0-beta-linuxx86-64.zip",
        sha256 = "f4fd0dda3e091a1282b21756fad2c300a6a07f3d344742b78874959ed8de0657",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpimath:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpimath_wpimath-cpp_osxuniversal",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpimath/wpimath-cpp/2027.1-1.0-beta/wpimath-cpp-2027.1-1.0-beta-osxuniversal.zip",
        sha256 = "7122238ea588af4ccbc51306c181323916ff4627a3fc4de90345508643034fd0",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpimath:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libwpimath.dylib osx/universal/shared/libwpimath.dylib",
            "install_name_tool -change libtelemetry.dylib @rpath/libtelemetry.dylib osx/universal/shared/libwpimath.dylib",
            "install_name_tool -change libtunables.dylib @rpath/libtunables.dylib osx/universal/shared/libwpimath.dylib",
            "install_name_tool -change libwpiutil.dylib @rpath/libwpiutil.dylib osx/universal/shared/libwpimath.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpimath_wpimath-cpp_windowsx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpimath/wpimath-cpp/2027.1-1.0-beta/wpimath-cpp-2027.1-1.0-beta-windowsx86-64.zip",
        sha256 = "569871fdb3eb20e21d180b54b609975c0c78a2f760d6b53704c2dd503e391f19",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpimath:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpimath_wpimath-cpp_windowsarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpimath/wpimath-cpp/2027.1-1.0-beta/wpimath-cpp-2027.1-1.0-beta-windowsarm64.zip",
        sha256 = "1b7f22365933ed8dbc380dca25fb3ee040cbd0c6f2f47ee264de13eb6a0c97dc",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpimath:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpimath_wpimath-cpp_linuxarm64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpimath/wpimath-cpp/2027.1-1.0-beta/wpimath-cpp-2027.1-1.0-beta-linuxarm64static.zip",
        sha256 = "be7e921dd1a7779b90a2e8c766e1d5186b82bc4f433fe6e89a65262abd98d9fa",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpimath:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpimath_wpimath-cpp_linuxx86-64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpimath/wpimath-cpp/2027.1-1.0-beta/wpimath-cpp-2027.1-1.0-beta-linuxx86-64static.zip",
        sha256 = "8df37ef3140c2b0a832c56edebf38da77703cd4126595125114ca370451356e7",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpimath:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpimath_wpimath-cpp_osxuniversalstatic",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpimath/wpimath-cpp/2027.1-1.0-beta/wpimath-cpp-2027.1-1.0-beta-osxuniversalstatic.zip",
        sha256 = "21dea05668b835a53bd88d4c2a5697ad00084afad548e42cee96314b74c9eb18",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpimath:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpimath_wpimath-cpp_windowsx86-64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpimath/wpimath-cpp/2027.1-1.0-beta/wpimath-cpp-2027.1-1.0-beta-windowsx86-64static.zip",
        sha256 = "22e8bea2902c9ed36dfe4be3102810a59235cab32860dee2da4e929bb184ba9c",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpimath:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpimath_wpimath-cpp_windowsarm64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpimath/wpimath-cpp/2027.1-1.0-beta/wpimath-cpp-2027.1-1.0-beta-windowsarm64static.zip",
        sha256 = "c1f9f1ad282cf60809f51641a1e265b6fbc8e876b4d5d03351ea5fa69ad9a9fd",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpimath:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpimath_wpimath-cpp_linuxarm64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpimath/wpimath-cpp/2027.1-1.0-beta/wpimath-cpp-2027.1-1.0-beta-linuxarm64debug.zip",
        sha256 = "bdd10df5040a4d3251e2e3fc89dcb545ff43af79b9aa011bf5e4a89857abba54",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpimath:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpimath_wpimath-cpp_linuxx86-64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpimath/wpimath-cpp/2027.1-1.0-beta/wpimath-cpp-2027.1-1.0-beta-linuxx86-64debug.zip",
        sha256 = "cd15fc9c520809a68928237ed6f192ea88db809877b9f677a40edf0329b8cf03",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpimath:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpimath_wpimath-cpp_osxuniversaldebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpimath/wpimath-cpp/2027.1-1.0-beta/wpimath-cpp-2027.1-1.0-beta-osxuniversaldebug.zip",
        sha256 = "0f1e7743f5a1bd0c9d190fd3cb020c51ebbca310e03a391e581504a275fb66c5",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpimath:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libwpimath.dylib osx/universal/shared/libwpimath.dylib",
            "install_name_tool -change libtelemetry.dylib @rpath/libtelemetry.dylib osx/universal/shared/libwpimath.dylib",
            "install_name_tool -change libtunables.dylib @rpath/libtunables.dylib osx/universal/shared/libwpimath.dylib",
            "install_name_tool -change libwpiutil.dylib @rpath/libwpiutil.dylib osx/universal/shared/libwpimath.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpimath_wpimath-cpp_windowsx86-64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpimath/wpimath-cpp/2027.1-1.0-beta/wpimath-cpp-2027.1-1.0-beta-windowsx86-64debug.zip",
        sha256 = "08bc74be06fe2e7f9d8f67d777667f956d7b0abbde3983c9df4e311a8cf45f8d",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpimath:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpimath_wpimath-cpp_windowsarm64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpimath/wpimath-cpp/2027.1-1.0-beta/wpimath-cpp-2027.1-1.0-beta-windowsarm64debug.zip",
        sha256 = "57e33b17fd8f53f40e6c0348adddabd5e5e3d475e5cfa2945cb9a5674fca1ab6",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpimath:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpimath_wpimath-cpp_linuxarm64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpimath/wpimath-cpp/2027.1-1.0-beta/wpimath-cpp-2027.1-1.0-beta-linuxarm64staticdebug.zip",
        sha256 = "7b9994b648960c347fc9327a9de008e7f949ffcc6eabf01aad61bffcc0f7f062",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpimath:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpimath_wpimath-cpp_linuxx86-64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpimath/wpimath-cpp/2027.1-1.0-beta/wpimath-cpp-2027.1-1.0-beta-linuxx86-64staticdebug.zip",
        sha256 = "a28c3c32ae4ccecaf6bea6f21e886e6e8209d16074eef75a4aba5e6d712af196",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpimath:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpimath_wpimath-cpp_osxuniversalstaticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpimath/wpimath-cpp/2027.1-1.0-beta/wpimath-cpp-2027.1-1.0-beta-osxuniversalstaticdebug.zip",
        sha256 = "27d564b8a7bfb870273d9e8de4c2c583db1cc305144cd0f3717ccd8281b69929",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpimath:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpimath_wpimath-cpp_windowsx86-64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpimath/wpimath-cpp/2027.1-1.0-beta/wpimath-cpp-2027.1-1.0-beta-windowsx86-64staticdebug.zip",
        sha256 = "2fa7c7667beb9a897a1dd223164823777207cc6d12610122799c6a89266391a4",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpimath:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpimath_wpimath-cpp_windowsarm64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpimath/wpimath-cpp/2027.1-1.0-beta/wpimath-cpp-2027.1-1.0-beta-windowsarm64staticdebug.zip",
        sha256 = "23e10c208cd13671abd1eecbf00caa6eb4e260ee26be27cebbf4b8133cf3095a",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpimath:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpimath_wpimath-cpp_linuxsystemcore",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpimath/wpimath-cpp/2027.1-1.0-beta/wpimath-cpp-2027.1-1.0-beta-linuxsystemcore.zip",
        sha256 = "12715d0f3d6ada43cf87fe461dab6ed3c2f3d21f37fb6e7b36d59c8f26e37edc",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpimath:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpimath_wpimath-cpp_linuxsystemcorestatic",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpimath/wpimath-cpp/2027.1-1.0-beta/wpimath-cpp-2027.1-1.0-beta-linuxsystemcorestatic.zip",
        sha256 = "9ec5412ab3ac9f38a1394550ccf704efd64004c57220c0a11497850dae94452f",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpimath:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpimath_wpimath-cpp_linuxsystemcoredebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpimath/wpimath-cpp/2027.1-1.0-beta/wpimath-cpp-2027.1-1.0-beta-linuxsystemcoredebug.zip",
        sha256 = "f26825055b2ffa3373066006e1ebbfa32d382c7f0b0ca0553cb94d673a1f96c7",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpimath:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpimath_wpimath-cpp_linuxsystemcorestaticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpimath/wpimath-cpp/2027.1-1.0-beta/wpimath-cpp-2027.1-1.0-beta-linuxsystemcorestaticdebug.zip",
        sha256 = "89e7c3924a74cb2c8ceb3ebaae5aba29822f6d19c80e4b36e5e0b22a556e1e7a",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpimath:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_apriltag_apriltag-cpp_headers",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/apriltag/apriltag-cpp/2027.1-1.0-beta/apriltag-cpp-2027.1-1.0-beta-headers.zip",
        sha256 = "a8af879aa55438612d698a1115e93ff2b25f0b7b9a65663269b8d372bce4aaf2",
        build_file_content = cc_library_headers,
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_apriltag_apriltag-cpp_sources",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/apriltag/apriltag-cpp/2027.1-1.0-beta/apriltag-cpp-2027.1-1.0-beta-sources.zip",
        sha256 = "65d4a878bdfd83401cae6f193f3d924a174b2626fc6559e750861aa3315d5a31",
        build_file_content = cc_library_sources,
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_apriltag_apriltag-cpp_linuxarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/apriltag/apriltag-cpp/2027.1-1.0-beta/apriltag-cpp-2027.1-1.0-beta-linuxarm64.zip",
        sha256 = "1d02601268d4f29bee5ca8b532cd7b8ce8f4ae983385f4f8ea65ed4bead10e3d",
        build_file = "@bzlmodrio-allwpilib//private/cpp/apriltag:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_apriltag_apriltag-cpp_linuxx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/apriltag/apriltag-cpp/2027.1-1.0-beta/apriltag-cpp-2027.1-1.0-beta-linuxx86-64.zip",
        sha256 = "cacbae3d6537eff2651d145d18d09ff565277cdb77a3186db1c062201efbf012",
        build_file = "@bzlmodrio-allwpilib//private/cpp/apriltag:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_apriltag_apriltag-cpp_osxuniversal",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/apriltag/apriltag-cpp/2027.1-1.0-beta/apriltag-cpp-2027.1-1.0-beta-osxuniversal.zip",
        sha256 = "97205e8874ab66a47a28a2cb9035baef2c7af448c897b1f9ff3ee182fff348fb",
        build_file = "@bzlmodrio-allwpilib//private/cpp/apriltag:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libapriltag.dylib osx/universal/shared/libapriltag.dylib",
            "install_name_tool -change libtelemetry.dylib @rpath/libtelemetry.dylib osx/universal/shared/libapriltag.dylib",
            "install_name_tool -change libtunables.dylib @rpath/libtunables.dylib osx/universal/shared/libapriltag.dylib",
            "install_name_tool -change libwpimath.dylib @rpath/libwpimath.dylib osx/universal/shared/libapriltag.dylib",
            "install_name_tool -change libwpiutil.dylib @rpath/libwpiutil.dylib osx/universal/shared/libapriltag.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_apriltag_apriltag-cpp_windowsx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/apriltag/apriltag-cpp/2027.1-1.0-beta/apriltag-cpp-2027.1-1.0-beta-windowsx86-64.zip",
        sha256 = "7924d6a2e6c66b09cae442c1a9d920322fbdc2acc2215d828a876421259900c6",
        build_file = "@bzlmodrio-allwpilib//private/cpp/apriltag:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_apriltag_apriltag-cpp_windowsarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/apriltag/apriltag-cpp/2027.1-1.0-beta/apriltag-cpp-2027.1-1.0-beta-windowsarm64.zip",
        sha256 = "d51000ff3597d89be9963c2893358f8ebb144b12dd6fb1c0b74d6c2608e3f919",
        build_file = "@bzlmodrio-allwpilib//private/cpp/apriltag:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_apriltag_apriltag-cpp_linuxarm64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/apriltag/apriltag-cpp/2027.1-1.0-beta/apriltag-cpp-2027.1-1.0-beta-linuxarm64static.zip",
        sha256 = "042a662bb396555c76ae632da530c62b4fcc15ea7a2ac6c560a8768c83ff1fc1",
        build_file = "@bzlmodrio-allwpilib//private/cpp/apriltag:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_apriltag_apriltag-cpp_linuxx86-64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/apriltag/apriltag-cpp/2027.1-1.0-beta/apriltag-cpp-2027.1-1.0-beta-linuxx86-64static.zip",
        sha256 = "13efbce19efb28281fa2d9de61ecb78cefad7a0bc6f8be934680a2bc7583e6c9",
        build_file = "@bzlmodrio-allwpilib//private/cpp/apriltag:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_apriltag_apriltag-cpp_osxuniversalstatic",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/apriltag/apriltag-cpp/2027.1-1.0-beta/apriltag-cpp-2027.1-1.0-beta-osxuniversalstatic.zip",
        sha256 = "543a3436490ad95d823d95adfcd9c11400328e2ae1bef94f79897b519e4678e7",
        build_file = "@bzlmodrio-allwpilib//private/cpp/apriltag:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_apriltag_apriltag-cpp_windowsx86-64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/apriltag/apriltag-cpp/2027.1-1.0-beta/apriltag-cpp-2027.1-1.0-beta-windowsx86-64static.zip",
        sha256 = "05efe8a67e27b300a3847419f7365615fae6a446db62d5b37d4cbe4ca973509b",
        build_file = "@bzlmodrio-allwpilib//private/cpp/apriltag:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_apriltag_apriltag-cpp_windowsarm64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/apriltag/apriltag-cpp/2027.1-1.0-beta/apriltag-cpp-2027.1-1.0-beta-windowsarm64static.zip",
        sha256 = "350c7a3293a339c1db26162e8cf5df02c3e0411420d60e00f596ad2ac7fc52e2",
        build_file = "@bzlmodrio-allwpilib//private/cpp/apriltag:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_apriltag_apriltag-cpp_linuxarm64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/apriltag/apriltag-cpp/2027.1-1.0-beta/apriltag-cpp-2027.1-1.0-beta-linuxarm64debug.zip",
        sha256 = "616f31a051826df38470425ac8a9b3f5eb3acdcd56884a7a57c63ef76e016e25",
        build_file = "@bzlmodrio-allwpilib//private/cpp/apriltag:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_apriltag_apriltag-cpp_linuxx86-64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/apriltag/apriltag-cpp/2027.1-1.0-beta/apriltag-cpp-2027.1-1.0-beta-linuxx86-64debug.zip",
        sha256 = "d948b81900356eb4ce62394105bae79bc4819813c653004daf24b1b2537f1dd0",
        build_file = "@bzlmodrio-allwpilib//private/cpp/apriltag:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_apriltag_apriltag-cpp_osxuniversaldebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/apriltag/apriltag-cpp/2027.1-1.0-beta/apriltag-cpp-2027.1-1.0-beta-osxuniversaldebug.zip",
        sha256 = "5cbb5c863c8f2a8185b79ed4968a8f0c47ba9628e7b57406d0bbee8c286715e8",
        build_file = "@bzlmodrio-allwpilib//private/cpp/apriltag:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libapriltag.dylib osx/universal/shared/libapriltag.dylib",
            "install_name_tool -change libtelemetry.dylib @rpath/libtelemetry.dylib osx/universal/shared/libapriltag.dylib",
            "install_name_tool -change libtunables.dylib @rpath/libtunables.dylib osx/universal/shared/libapriltag.dylib",
            "install_name_tool -change libwpimath.dylib @rpath/libwpimath.dylib osx/universal/shared/libapriltag.dylib",
            "install_name_tool -change libwpiutil.dylib @rpath/libwpiutil.dylib osx/universal/shared/libapriltag.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_apriltag_apriltag-cpp_windowsx86-64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/apriltag/apriltag-cpp/2027.1-1.0-beta/apriltag-cpp-2027.1-1.0-beta-windowsx86-64debug.zip",
        sha256 = "c64d804e62644593e5557d5a5b4013eaf8df415f9b5f41da77c8fdd26e4e8976",
        build_file = "@bzlmodrio-allwpilib//private/cpp/apriltag:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_apriltag_apriltag-cpp_windowsarm64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/apriltag/apriltag-cpp/2027.1-1.0-beta/apriltag-cpp-2027.1-1.0-beta-windowsarm64debug.zip",
        sha256 = "6c500f5aa447bc190cafd5a9bdf574aa913b3abeee726f035089ca68f89520bd",
        build_file = "@bzlmodrio-allwpilib//private/cpp/apriltag:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_apriltag_apriltag-cpp_linuxarm64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/apriltag/apriltag-cpp/2027.1-1.0-beta/apriltag-cpp-2027.1-1.0-beta-linuxarm64staticdebug.zip",
        sha256 = "647eb0ede05a110887c3e0a7da0db526937649a14839184f6232c71d73dde0c7",
        build_file = "@bzlmodrio-allwpilib//private/cpp/apriltag:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_apriltag_apriltag-cpp_linuxx86-64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/apriltag/apriltag-cpp/2027.1-1.0-beta/apriltag-cpp-2027.1-1.0-beta-linuxx86-64staticdebug.zip",
        sha256 = "bc9524ab5a398763e50173d8f37107601f46f8841befbed44fb6a3ba89ac0436",
        build_file = "@bzlmodrio-allwpilib//private/cpp/apriltag:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_apriltag_apriltag-cpp_osxuniversalstaticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/apriltag/apriltag-cpp/2027.1-1.0-beta/apriltag-cpp-2027.1-1.0-beta-osxuniversalstaticdebug.zip",
        sha256 = "2342e249b16228c99e9488547bdb6298362d548acf54b4fde5640f055a27aac5",
        build_file = "@bzlmodrio-allwpilib//private/cpp/apriltag:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_apriltag_apriltag-cpp_windowsx86-64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/apriltag/apriltag-cpp/2027.1-1.0-beta/apriltag-cpp-2027.1-1.0-beta-windowsx86-64staticdebug.zip",
        sha256 = "3532e313a5c520cca66072ed275fefd68d92aa8e84944c2441642ad57298fee5",
        build_file = "@bzlmodrio-allwpilib//private/cpp/apriltag:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_apriltag_apriltag-cpp_windowsarm64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/apriltag/apriltag-cpp/2027.1-1.0-beta/apriltag-cpp-2027.1-1.0-beta-windowsarm64staticdebug.zip",
        sha256 = "b10f13cf92e8d07d6c37965ccbd232f843bdc5e98a7f59b3fba6b28afa22e6f8",
        build_file = "@bzlmodrio-allwpilib//private/cpp/apriltag:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_apriltag_apriltag-cpp_linuxsystemcore",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/apriltag/apriltag-cpp/2027.1-1.0-beta/apriltag-cpp-2027.1-1.0-beta-linuxsystemcore.zip",
        sha256 = "162455a6a3ddecaf748f0525c02d9e730248e1336fdd50e36c5c2eca31639aee",
        build_file = "@bzlmodrio-allwpilib//private/cpp/apriltag:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_apriltag_apriltag-cpp_linuxsystemcorestatic",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/apriltag/apriltag-cpp/2027.1-1.0-beta/apriltag-cpp-2027.1-1.0-beta-linuxsystemcorestatic.zip",
        sha256 = "447e51f7427aa61fab6442527ce1c0a2c8816cf719f8751abba33564bdf217de",
        build_file = "@bzlmodrio-allwpilib//private/cpp/apriltag:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_apriltag_apriltag-cpp_linuxsystemcoredebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/apriltag/apriltag-cpp/2027.1-1.0-beta/apriltag-cpp-2027.1-1.0-beta-linuxsystemcoredebug.zip",
        sha256 = "7a27c5ceca818c104dba266506e6955f7288df935a1ab9282bb11f058e74cae8",
        build_file = "@bzlmodrio-allwpilib//private/cpp/apriltag:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_apriltag_apriltag-cpp_linuxsystemcorestaticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/apriltag/apriltag-cpp/2027.1-1.0-beta/apriltag-cpp-2027.1-1.0-beta-linuxsystemcorestaticdebug.zip",
        sha256 = "2c300c9c3d05025623de9f0fa14224fa58be4d54bedf3a6c2d6b5c8844da199a",
        build_file = "@bzlmodrio-allwpilib//private/cpp/apriltag:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_fields_fields-cpp_headers",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/fields/fields-cpp/2027.1-1.0-beta/fields-cpp-2027.1-1.0-beta-headers.zip",
        sha256 = "216176526ab1ee69561fa81b48b6b3b69879cc29e7a138b12936852bdb01c824",
        build_file_content = cc_library_headers,
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_fields_fields-cpp_sources",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/fields/fields-cpp/2027.1-1.0-beta/fields-cpp-2027.1-1.0-beta-sources.zip",
        sha256 = "adf54e91ce1899525cd888bb91c9bbc7aa18d48bb072efb2dd90510f8c32d37f",
        build_file_content = cc_library_sources,
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_fields_fields-cpp_linuxarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/fields/fields-cpp/2027.1-1.0-beta/fields-cpp-2027.1-1.0-beta-linuxarm64.zip",
        sha256 = "2f8438dac93d348837d524c9ade81bd513b772b526840500ab9511eeb16eb20a",
        build_file = "@bzlmodrio-allwpilib//private/cpp/fields:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_fields_fields-cpp_linuxx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/fields/fields-cpp/2027.1-1.0-beta/fields-cpp-2027.1-1.0-beta-linuxx86-64.zip",
        sha256 = "4456ee3bdf6dadd67e697e703657d3229707ee138827b96ed2b52b2074a1314a",
        build_file = "@bzlmodrio-allwpilib//private/cpp/fields:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_fields_fields-cpp_osxuniversal",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/fields/fields-cpp/2027.1-1.0-beta/fields-cpp-2027.1-1.0-beta-osxuniversal.zip",
        sha256 = "8bf9e608db9888fc09b36f50981012943b0bf6b5d39eb83e5888aefb349432e6",
        build_file = "@bzlmodrio-allwpilib//private/cpp/fields:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libfields.dylib osx/universal/shared/libfields.dylib",
            "install_name_tool -change libtelemetry.dylib @rpath/libtelemetry.dylib osx/universal/shared/libfields.dylib",
            "install_name_tool -change libtunables.dylib @rpath/libtunables.dylib osx/universal/shared/libfields.dylib",
            "install_name_tool -change libwpimath.dylib @rpath/libwpimath.dylib osx/universal/shared/libfields.dylib",
            "install_name_tool -change libwpiutil.dylib @rpath/libwpiutil.dylib osx/universal/shared/libfields.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_fields_fields-cpp_windowsx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/fields/fields-cpp/2027.1-1.0-beta/fields-cpp-2027.1-1.0-beta-windowsx86-64.zip",
        sha256 = "46c101fb83b80457140f9f88a02f15b6f31cb4a9335fdeca4fc94668b6f3db87",
        build_file = "@bzlmodrio-allwpilib//private/cpp/fields:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_fields_fields-cpp_windowsarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/fields/fields-cpp/2027.1-1.0-beta/fields-cpp-2027.1-1.0-beta-windowsarm64.zip",
        sha256 = "0513309c3603ccb357df4063fd59687aa29e410839ef0080058d1ab1513cec08",
        build_file = "@bzlmodrio-allwpilib//private/cpp/fields:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_fields_fields-cpp_linuxarm64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/fields/fields-cpp/2027.1-1.0-beta/fields-cpp-2027.1-1.0-beta-linuxarm64static.zip",
        sha256 = "b7a19d1558518b581abc9f69f97bcd1c276868d4bb39ac480c1b22708e04a3f8",
        build_file = "@bzlmodrio-allwpilib//private/cpp/fields:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_fields_fields-cpp_linuxx86-64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/fields/fields-cpp/2027.1-1.0-beta/fields-cpp-2027.1-1.0-beta-linuxx86-64static.zip",
        sha256 = "13122690390ce1e4fa4d3b1d3c2762ff6d83b366cf5ed96704a3dc00b18e19a5",
        build_file = "@bzlmodrio-allwpilib//private/cpp/fields:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_fields_fields-cpp_osxuniversalstatic",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/fields/fields-cpp/2027.1-1.0-beta/fields-cpp-2027.1-1.0-beta-osxuniversalstatic.zip",
        sha256 = "968535797b7aff74e9f7360a1c7ec50ef114870d8afdf17c53d4fa5cb80835ce",
        build_file = "@bzlmodrio-allwpilib//private/cpp/fields:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_fields_fields-cpp_windowsx86-64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/fields/fields-cpp/2027.1-1.0-beta/fields-cpp-2027.1-1.0-beta-windowsx86-64static.zip",
        sha256 = "8f538ea3a5c0303c8453434af7877f962523f5a15fcc7cf700e114472798ecbd",
        build_file = "@bzlmodrio-allwpilib//private/cpp/fields:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_fields_fields-cpp_windowsarm64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/fields/fields-cpp/2027.1-1.0-beta/fields-cpp-2027.1-1.0-beta-windowsarm64static.zip",
        sha256 = "0c9e9017907afb5db303c025954a95778e0a9db2f446a642b9c9547ffa115be4",
        build_file = "@bzlmodrio-allwpilib//private/cpp/fields:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_fields_fields-cpp_linuxarm64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/fields/fields-cpp/2027.1-1.0-beta/fields-cpp-2027.1-1.0-beta-linuxarm64debug.zip",
        sha256 = "bb9b5d04d3ae53ec4852a218760823614d77fb441b0b7e472c2a727421950282",
        build_file = "@bzlmodrio-allwpilib//private/cpp/fields:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_fields_fields-cpp_linuxx86-64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/fields/fields-cpp/2027.1-1.0-beta/fields-cpp-2027.1-1.0-beta-linuxx86-64debug.zip",
        sha256 = "7eef8d0ca9d6b57cd97d145ae52b020a9115549c7f4f55fe42ceefcd11e8bfcd",
        build_file = "@bzlmodrio-allwpilib//private/cpp/fields:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_fields_fields-cpp_osxuniversaldebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/fields/fields-cpp/2027.1-1.0-beta/fields-cpp-2027.1-1.0-beta-osxuniversaldebug.zip",
        sha256 = "ac5b9221dda66c903cd91dc1ccea29615dfcaf0e19048ec3bb99886384944a7a",
        build_file = "@bzlmodrio-allwpilib//private/cpp/fields:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libfields.dylib osx/universal/shared/libfields.dylib",
            "install_name_tool -change libtelemetry.dylib @rpath/libtelemetry.dylib osx/universal/shared/libfields.dylib",
            "install_name_tool -change libtunables.dylib @rpath/libtunables.dylib osx/universal/shared/libfields.dylib",
            "install_name_tool -change libwpimath.dylib @rpath/libwpimath.dylib osx/universal/shared/libfields.dylib",
            "install_name_tool -change libwpiutil.dylib @rpath/libwpiutil.dylib osx/universal/shared/libfields.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_fields_fields-cpp_windowsx86-64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/fields/fields-cpp/2027.1-1.0-beta/fields-cpp-2027.1-1.0-beta-windowsx86-64debug.zip",
        sha256 = "161e4d444fd65708f520973cf695aab6fa27f11f96dc689b89be45eb3af9e0c6",
        build_file = "@bzlmodrio-allwpilib//private/cpp/fields:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_fields_fields-cpp_windowsarm64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/fields/fields-cpp/2027.1-1.0-beta/fields-cpp-2027.1-1.0-beta-windowsarm64debug.zip",
        sha256 = "ce2ab3bdcf79f8832e38277e26d949b72033b0ee18e6ea32ba9d62a62b43b1a9",
        build_file = "@bzlmodrio-allwpilib//private/cpp/fields:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_fields_fields-cpp_linuxarm64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/fields/fields-cpp/2027.1-1.0-beta/fields-cpp-2027.1-1.0-beta-linuxarm64staticdebug.zip",
        sha256 = "ace616209c3e99bae4ccb12555661750866b3464b87a511e89f306214b4251a7",
        build_file = "@bzlmodrio-allwpilib//private/cpp/fields:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_fields_fields-cpp_linuxx86-64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/fields/fields-cpp/2027.1-1.0-beta/fields-cpp-2027.1-1.0-beta-linuxx86-64staticdebug.zip",
        sha256 = "242907e5c8c0de58fd3aa60e1c9147317d2c7cf1dec7a1cca417c84543bb959b",
        build_file = "@bzlmodrio-allwpilib//private/cpp/fields:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_fields_fields-cpp_osxuniversalstaticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/fields/fields-cpp/2027.1-1.0-beta/fields-cpp-2027.1-1.0-beta-osxuniversalstaticdebug.zip",
        sha256 = "603e4f30e302dbf30c060f38ed47e34b3f0238d14af97fbddb6ec99c4afa2b07",
        build_file = "@bzlmodrio-allwpilib//private/cpp/fields:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_fields_fields-cpp_windowsx86-64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/fields/fields-cpp/2027.1-1.0-beta/fields-cpp-2027.1-1.0-beta-windowsx86-64staticdebug.zip",
        sha256 = "303b6a7a8e42669dc08ea1a02778a1469000396f8d2fdd6df39272616a551b24",
        build_file = "@bzlmodrio-allwpilib//private/cpp/fields:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_fields_fields-cpp_windowsarm64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/fields/fields-cpp/2027.1-1.0-beta/fields-cpp-2027.1-1.0-beta-windowsarm64staticdebug.zip",
        sha256 = "818ef852fe4cce67b7556362260554d8778c4bd84063ca0fedb81dcd08f4c7db",
        build_file = "@bzlmodrio-allwpilib//private/cpp/fields:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_fields_fields-cpp_linuxsystemcore",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/fields/fields-cpp/2027.1-1.0-beta/fields-cpp-2027.1-1.0-beta-linuxsystemcore.zip",
        sha256 = "f315594e60abc11c1335e0a8f917df73ab3fa40674fb7cd0ef276ff4fbd604b1",
        build_file = "@bzlmodrio-allwpilib//private/cpp/fields:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_fields_fields-cpp_linuxsystemcorestatic",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/fields/fields-cpp/2027.1-1.0-beta/fields-cpp-2027.1-1.0-beta-linuxsystemcorestatic.zip",
        sha256 = "24e3e6d9d5f722578818dc80d4c69e7066213433d5fcbd0202aaec1c8984348f",
        build_file = "@bzlmodrio-allwpilib//private/cpp/fields:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_fields_fields-cpp_linuxsystemcoredebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/fields/fields-cpp/2027.1-1.0-beta/fields-cpp-2027.1-1.0-beta-linuxsystemcoredebug.zip",
        sha256 = "83c42a018a7cdc4a18119f7cb27015419fb699147f0c1f333004cfba69eac919",
        build_file = "@bzlmodrio-allwpilib//private/cpp/fields:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_fields_fields-cpp_linuxsystemcorestaticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/fields/fields-cpp/2027.1-1.0-beta/fields-cpp-2027.1-1.0-beta-linuxsystemcorestaticdebug.zip",
        sha256 = "ef7be9040480285a786d283a58e1134b9677a72e084541bc7e96c41c82c01789",
        build_file = "@bzlmodrio-allwpilib//private/cpp/fields:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_ntcore_ntcore-cpp_headers",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/ntcore/ntcore-cpp/2027.1-1.0-beta/ntcore-cpp-2027.1-1.0-beta-headers.zip",
        sha256 = "b2195b46b24f992e46664b6accb7c0905cdfcecd0d6a3f17c88eb6fb3cd56ab1",
        build_file_content = cc_library_headers,
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_ntcore_ntcore-cpp_sources",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/ntcore/ntcore-cpp/2027.1-1.0-beta/ntcore-cpp-2027.1-1.0-beta-sources.zip",
        sha256 = "45e677fac10a91af97a558cda5d5ca6d62629d5af052d025fc553933de8e3bd6",
        build_file_content = cc_library_sources,
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_ntcore_ntcore-cpp_linuxarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/ntcore/ntcore-cpp/2027.1-1.0-beta/ntcore-cpp-2027.1-1.0-beta-linuxarm64.zip",
        sha256 = "b82d35ebf0a31328fab9d613395fa6abfd2ccfd9a35864c01821bc46ed321f7d",
        build_file = "@bzlmodrio-allwpilib//private/cpp/ntcore:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_ntcore_ntcore-cpp_linuxx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/ntcore/ntcore-cpp/2027.1-1.0-beta/ntcore-cpp-2027.1-1.0-beta-linuxx86-64.zip",
        sha256 = "0bf6e2704b6209bb13a9cb801a3a86d224b382b776c4c90edc9a9323c6e1cff4",
        build_file = "@bzlmodrio-allwpilib//private/cpp/ntcore:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_ntcore_ntcore-cpp_osxuniversal",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/ntcore/ntcore-cpp/2027.1-1.0-beta/ntcore-cpp-2027.1-1.0-beta-osxuniversal.zip",
        sha256 = "0164daf7df70ef9f15b90aa5d8c9ba98d277714db803538b56c9b4d70bf00a4c",
        build_file = "@bzlmodrio-allwpilib//private/cpp/ntcore:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libntcore.dylib osx/universal/shared/libntcore.dylib",
            "install_name_tool -change libdatalog.dylib @rpath/libdatalog.dylib osx/universal/shared/libntcore.dylib",
            "install_name_tool -change libwpinet.dylib @rpath/libwpinet.dylib osx/universal/shared/libntcore.dylib",
            "install_name_tool -change libwpiutil.dylib @rpath/libwpiutil.dylib osx/universal/shared/libntcore.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_ntcore_ntcore-cpp_windowsx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/ntcore/ntcore-cpp/2027.1-1.0-beta/ntcore-cpp-2027.1-1.0-beta-windowsx86-64.zip",
        sha256 = "aa2e8eb631a03066f0a4029df9a0ad0f8c3385c386ee40569cc2801c5c17f46e",
        build_file = "@bzlmodrio-allwpilib//private/cpp/ntcore:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_ntcore_ntcore-cpp_windowsarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/ntcore/ntcore-cpp/2027.1-1.0-beta/ntcore-cpp-2027.1-1.0-beta-windowsarm64.zip",
        sha256 = "b830bea248c5ba8256e093d0ddb3ee5a092ae8793d42e08961e3706bc4af1e4e",
        build_file = "@bzlmodrio-allwpilib//private/cpp/ntcore:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_ntcore_ntcore-cpp_linuxarm64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/ntcore/ntcore-cpp/2027.1-1.0-beta/ntcore-cpp-2027.1-1.0-beta-linuxarm64static.zip",
        sha256 = "15563892f3e7c01e343c78beae6b2bd72d46355817c6985738962cae76a086e2",
        build_file = "@bzlmodrio-allwpilib//private/cpp/ntcore:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_ntcore_ntcore-cpp_linuxx86-64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/ntcore/ntcore-cpp/2027.1-1.0-beta/ntcore-cpp-2027.1-1.0-beta-linuxx86-64static.zip",
        sha256 = "e5c938df7e27b57137695f250cba76447f08962c305bd1e318e7dd99f8fc9adf",
        build_file = "@bzlmodrio-allwpilib//private/cpp/ntcore:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_ntcore_ntcore-cpp_osxuniversalstatic",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/ntcore/ntcore-cpp/2027.1-1.0-beta/ntcore-cpp-2027.1-1.0-beta-osxuniversalstatic.zip",
        sha256 = "026c2db1f5b5c7bf8054013f5f29c6e5a214c2f9952246d545c7ea6d8afaca87",
        build_file = "@bzlmodrio-allwpilib//private/cpp/ntcore:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_ntcore_ntcore-cpp_windowsx86-64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/ntcore/ntcore-cpp/2027.1-1.0-beta/ntcore-cpp-2027.1-1.0-beta-windowsx86-64static.zip",
        sha256 = "81f216433c9c3335e31afc2a0431dd5c83ea8a53cdf56ff3bc7a7820f35367b7",
        build_file = "@bzlmodrio-allwpilib//private/cpp/ntcore:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_ntcore_ntcore-cpp_windowsarm64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/ntcore/ntcore-cpp/2027.1-1.0-beta/ntcore-cpp-2027.1-1.0-beta-windowsarm64static.zip",
        sha256 = "4616ac857139c75f752ad4171edb2e06bbb0bc3557f04029e057f1719c828f52",
        build_file = "@bzlmodrio-allwpilib//private/cpp/ntcore:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_ntcore_ntcore-cpp_linuxarm64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/ntcore/ntcore-cpp/2027.1-1.0-beta/ntcore-cpp-2027.1-1.0-beta-linuxarm64debug.zip",
        sha256 = "4a7e6d66ac6d0875639af6361bb47ec161d07d157be183e579e8aa962e62a698",
        build_file = "@bzlmodrio-allwpilib//private/cpp/ntcore:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_ntcore_ntcore-cpp_linuxx86-64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/ntcore/ntcore-cpp/2027.1-1.0-beta/ntcore-cpp-2027.1-1.0-beta-linuxx86-64debug.zip",
        sha256 = "623a107e8c5df14e9de55b81fa5b63bfb646c1420c7bb4bb60736ad964c0300f",
        build_file = "@bzlmodrio-allwpilib//private/cpp/ntcore:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_ntcore_ntcore-cpp_osxuniversaldebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/ntcore/ntcore-cpp/2027.1-1.0-beta/ntcore-cpp-2027.1-1.0-beta-osxuniversaldebug.zip",
        sha256 = "d8c4dc6309868097d5a5c1e946977b3182f4aa1d05bcec5eb6671c4ff2389d6b",
        build_file = "@bzlmodrio-allwpilib//private/cpp/ntcore:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libntcore.dylib osx/universal/shared/libntcore.dylib",
            "install_name_tool -change libdatalog.dylib @rpath/libdatalog.dylib osx/universal/shared/libntcore.dylib",
            "install_name_tool -change libwpinet.dylib @rpath/libwpinet.dylib osx/universal/shared/libntcore.dylib",
            "install_name_tool -change libwpiutil.dylib @rpath/libwpiutil.dylib osx/universal/shared/libntcore.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_ntcore_ntcore-cpp_windowsx86-64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/ntcore/ntcore-cpp/2027.1-1.0-beta/ntcore-cpp-2027.1-1.0-beta-windowsx86-64debug.zip",
        sha256 = "04c5f2b6836ecfd442fa1cb72d38a3ecd6665d6560c92388a78cfe6ecf7516dc",
        build_file = "@bzlmodrio-allwpilib//private/cpp/ntcore:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_ntcore_ntcore-cpp_windowsarm64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/ntcore/ntcore-cpp/2027.1-1.0-beta/ntcore-cpp-2027.1-1.0-beta-windowsarm64debug.zip",
        sha256 = "d92d208563822abecf44e5be911657f333c6f7b51f99848a8bb660ba92b28f05",
        build_file = "@bzlmodrio-allwpilib//private/cpp/ntcore:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_ntcore_ntcore-cpp_linuxarm64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/ntcore/ntcore-cpp/2027.1-1.0-beta/ntcore-cpp-2027.1-1.0-beta-linuxarm64staticdebug.zip",
        sha256 = "ccc16b2424b7c37f33a89cb8dc5cc49673181981214820f7857382ef6fda5152",
        build_file = "@bzlmodrio-allwpilib//private/cpp/ntcore:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_ntcore_ntcore-cpp_linuxx86-64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/ntcore/ntcore-cpp/2027.1-1.0-beta/ntcore-cpp-2027.1-1.0-beta-linuxx86-64staticdebug.zip",
        sha256 = "35ff2a7a16e541d41e96d44f095878d7c9894636c7a90a092147de5b33096948",
        build_file = "@bzlmodrio-allwpilib//private/cpp/ntcore:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_ntcore_ntcore-cpp_osxuniversalstaticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/ntcore/ntcore-cpp/2027.1-1.0-beta/ntcore-cpp-2027.1-1.0-beta-osxuniversalstaticdebug.zip",
        sha256 = "d417637f4e48152a2651e0393ca675cc3a6be3ece7c5b6d93d9efc39dcc2688a",
        build_file = "@bzlmodrio-allwpilib//private/cpp/ntcore:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_ntcore_ntcore-cpp_windowsx86-64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/ntcore/ntcore-cpp/2027.1-1.0-beta/ntcore-cpp-2027.1-1.0-beta-windowsx86-64staticdebug.zip",
        sha256 = "b249c51f357ded4085638e6f6499b33a9ce199fba752621ac7d65151331c45d7",
        build_file = "@bzlmodrio-allwpilib//private/cpp/ntcore:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_ntcore_ntcore-cpp_windowsarm64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/ntcore/ntcore-cpp/2027.1-1.0-beta/ntcore-cpp-2027.1-1.0-beta-windowsarm64staticdebug.zip",
        sha256 = "51bbda9b9ab4fc6fd19423b4bdb3523104026b284db4c0ed1cf4d1814efb1804",
        build_file = "@bzlmodrio-allwpilib//private/cpp/ntcore:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_ntcore_ntcore-cpp_linuxsystemcore",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/ntcore/ntcore-cpp/2027.1-1.0-beta/ntcore-cpp-2027.1-1.0-beta-linuxsystemcore.zip",
        sha256 = "abdbcc37eab14b6bc6c4f46dd1ae7e376dc7998102a91e4d65b0df0d0b58ac7c",
        build_file = "@bzlmodrio-allwpilib//private/cpp/ntcore:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_ntcore_ntcore-cpp_linuxsystemcorestatic",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/ntcore/ntcore-cpp/2027.1-1.0-beta/ntcore-cpp-2027.1-1.0-beta-linuxsystemcorestatic.zip",
        sha256 = "e6a0af2d1a1055128cba97d969b4b56a8923a7c73f6416508a8bc1741bbffcc8",
        build_file = "@bzlmodrio-allwpilib//private/cpp/ntcore:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_ntcore_ntcore-cpp_linuxsystemcoredebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/ntcore/ntcore-cpp/2027.1-1.0-beta/ntcore-cpp-2027.1-1.0-beta-linuxsystemcoredebug.zip",
        sha256 = "b8a759e19a4ea17ed070bd8af2e4cd295bfd01e205700876ea7b0027600b6056",
        build_file = "@bzlmodrio-allwpilib//private/cpp/ntcore:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_ntcore_ntcore-cpp_linuxsystemcorestaticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/ntcore/ntcore-cpp/2027.1-1.0-beta/ntcore-cpp-2027.1-1.0-beta-linuxsystemcorestaticdebug.zip",
        sha256 = "f3a81ad016a19bf28c7b7a74760339172faa126e25f051aecc13057cf30fc891",
        build_file = "@bzlmodrio-allwpilib//private/cpp/ntcore:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_hal_hal-cpp_headers",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/hal/hal-cpp/2027.1-1.0-beta/hal-cpp-2027.1-1.0-beta-headers.zip",
        sha256 = "685045e349de94f9aedfe1981712b619396558dd95e4fce737d9739ec2209b33",
        build_file_content = cc_library_headers,
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_hal_hal-cpp_sources",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/hal/hal-cpp/2027.1-1.0-beta/hal-cpp-2027.1-1.0-beta-sources.zip",
        sha256 = "687bafdb17a6d261d0d4f627096a2953b4ac4484ae80aa3f7ab7b1059e8821ed",
        build_file_content = cc_library_sources,
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_hal_hal-cpp_linuxarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/hal/hal-cpp/2027.1-1.0-beta/hal-cpp-2027.1-1.0-beta-linuxarm64.zip",
        sha256 = "e56a8ece431c58d81c8b0fee45b892a650c8d19fa80742b012f3a8ef6820454e",
        build_file = "@bzlmodrio-allwpilib//private/cpp/hal:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_hal_hal-cpp_linuxx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/hal/hal-cpp/2027.1-1.0-beta/hal-cpp-2027.1-1.0-beta-linuxx86-64.zip",
        sha256 = "97034e04881497fe7065ca6cd1cbc8738528a44e612595a69b09e76362ad5fd5",
        build_file = "@bzlmodrio-allwpilib//private/cpp/hal:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_hal_hal-cpp_osxuniversal",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/hal/hal-cpp/2027.1-1.0-beta/hal-cpp-2027.1-1.0-beta-osxuniversal.zip",
        sha256 = "aa493beae32603b669e1182844aeaebec59344ea490b6fc8fe4161620a07dc98",
        build_file = "@bzlmodrio-allwpilib//private/cpp/hal:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libwpiHal.dylib osx/universal/shared/libwpiHal.dylib",
            "install_name_tool -change libdatalog.dylib @rpath/libdatalog.dylib osx/universal/shared/libwpiHal.dylib",
            "install_name_tool -change libntcore.dylib @rpath/libntcore.dylib osx/universal/shared/libwpiHal.dylib",
            "install_name_tool -change libwpinet.dylib @rpath/libwpinet.dylib osx/universal/shared/libwpiHal.dylib",
            "install_name_tool -change libwpiutil.dylib @rpath/libwpiutil.dylib osx/universal/shared/libwpiHal.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_hal_hal-cpp_windowsx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/hal/hal-cpp/2027.1-1.0-beta/hal-cpp-2027.1-1.0-beta-windowsx86-64.zip",
        sha256 = "7ef11b5cbd33d8c47d2d1b52257b22bab228a761965fd984b80068bbb1fd71eb",
        build_file = "@bzlmodrio-allwpilib//private/cpp/hal:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_hal_hal-cpp_windowsarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/hal/hal-cpp/2027.1-1.0-beta/hal-cpp-2027.1-1.0-beta-windowsarm64.zip",
        sha256 = "836bd477c5d566ad906e233953d5f92343629d8951666d3d6ef7cb9b574fe637",
        build_file = "@bzlmodrio-allwpilib//private/cpp/hal:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_hal_hal-cpp_linuxarm64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/hal/hal-cpp/2027.1-1.0-beta/hal-cpp-2027.1-1.0-beta-linuxarm64static.zip",
        sha256 = "872f7f5125e4397f391dc05c6ca639ea04e4fb5a84ca604febbd0df271483ea4",
        build_file = "@bzlmodrio-allwpilib//private/cpp/hal:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_hal_hal-cpp_linuxx86-64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/hal/hal-cpp/2027.1-1.0-beta/hal-cpp-2027.1-1.0-beta-linuxx86-64static.zip",
        sha256 = "1afa851a8969921cb1d617fac0bfcfbe89d93bf372ddd97bd0bcb87333d35425",
        build_file = "@bzlmodrio-allwpilib//private/cpp/hal:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_hal_hal-cpp_osxuniversalstatic",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/hal/hal-cpp/2027.1-1.0-beta/hal-cpp-2027.1-1.0-beta-osxuniversalstatic.zip",
        sha256 = "0d5fe6a38cbf62f91dd488b6c95facb50fa71e925c27653a7e04f7cc5dc1de29",
        build_file = "@bzlmodrio-allwpilib//private/cpp/hal:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_hal_hal-cpp_windowsx86-64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/hal/hal-cpp/2027.1-1.0-beta/hal-cpp-2027.1-1.0-beta-windowsx86-64static.zip",
        sha256 = "f78f3b6d066e6dbde1ea2e6c74a3b2d94cc04af06fabc391d3b3e1206e1956c9",
        build_file = "@bzlmodrio-allwpilib//private/cpp/hal:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_hal_hal-cpp_windowsarm64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/hal/hal-cpp/2027.1-1.0-beta/hal-cpp-2027.1-1.0-beta-windowsarm64static.zip",
        sha256 = "51435712fff4acf229cfc58f88fcb261cad05a8d4a7a68d26420587a92668c3a",
        build_file = "@bzlmodrio-allwpilib//private/cpp/hal:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_hal_hal-cpp_linuxarm64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/hal/hal-cpp/2027.1-1.0-beta/hal-cpp-2027.1-1.0-beta-linuxarm64debug.zip",
        sha256 = "6bcb4e43fcc6c3c8e32657b07bb468739fadf008362abfcf8c1e143b5714d154",
        build_file = "@bzlmodrio-allwpilib//private/cpp/hal:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_hal_hal-cpp_linuxx86-64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/hal/hal-cpp/2027.1-1.0-beta/hal-cpp-2027.1-1.0-beta-linuxx86-64debug.zip",
        sha256 = "cade2d4d49c076b4ac11601e7d2d1d8a2eaef594fb033c92bb2dd17599d31ec1",
        build_file = "@bzlmodrio-allwpilib//private/cpp/hal:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_hal_hal-cpp_osxuniversaldebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/hal/hal-cpp/2027.1-1.0-beta/hal-cpp-2027.1-1.0-beta-osxuniversaldebug.zip",
        sha256 = "b02c93458eb0c7c2287784437a25591ae31af3b493d6b42e217a3a65ac03f890",
        build_file = "@bzlmodrio-allwpilib//private/cpp/hal:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libwpiHal.dylib osx/universal/shared/libwpiHal.dylib",
            "install_name_tool -change libdatalog.dylib @rpath/libdatalog.dylib osx/universal/shared/libwpiHal.dylib",
            "install_name_tool -change libntcore.dylib @rpath/libntcore.dylib osx/universal/shared/libwpiHal.dylib",
            "install_name_tool -change libwpinet.dylib @rpath/libwpinet.dylib osx/universal/shared/libwpiHal.dylib",
            "install_name_tool -change libwpiutil.dylib @rpath/libwpiutil.dylib osx/universal/shared/libwpiHal.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_hal_hal-cpp_windowsx86-64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/hal/hal-cpp/2027.1-1.0-beta/hal-cpp-2027.1-1.0-beta-windowsx86-64debug.zip",
        sha256 = "ee25d864e4626d8109d0380f8febf1678ca3e1798be50a653b1260d306cd5023",
        build_file = "@bzlmodrio-allwpilib//private/cpp/hal:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_hal_hal-cpp_windowsarm64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/hal/hal-cpp/2027.1-1.0-beta/hal-cpp-2027.1-1.0-beta-windowsarm64debug.zip",
        sha256 = "852d26dae1b60c3c27b06a2011b34e42912c812da20a2a2f35d9284931c61b6d",
        build_file = "@bzlmodrio-allwpilib//private/cpp/hal:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_hal_hal-cpp_linuxarm64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/hal/hal-cpp/2027.1-1.0-beta/hal-cpp-2027.1-1.0-beta-linuxarm64staticdebug.zip",
        sha256 = "e290e8484e3c59aea14285374d5ab2e2e36eb1d8175c2ad86cd3080ab4e4fc9b",
        build_file = "@bzlmodrio-allwpilib//private/cpp/hal:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_hal_hal-cpp_linuxx86-64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/hal/hal-cpp/2027.1-1.0-beta/hal-cpp-2027.1-1.0-beta-linuxx86-64staticdebug.zip",
        sha256 = "3a9489bad232d3b3dd2c4c8f49de94a75d57fb9bf9c580d770169bbacba31291",
        build_file = "@bzlmodrio-allwpilib//private/cpp/hal:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_hal_hal-cpp_osxuniversalstaticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/hal/hal-cpp/2027.1-1.0-beta/hal-cpp-2027.1-1.0-beta-osxuniversalstaticdebug.zip",
        sha256 = "bf96d82408dd77d83205e8c3b9c0526c1fa3b5a09215b40b4f707f65126a176d",
        build_file = "@bzlmodrio-allwpilib//private/cpp/hal:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_hal_hal-cpp_windowsx86-64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/hal/hal-cpp/2027.1-1.0-beta/hal-cpp-2027.1-1.0-beta-windowsx86-64staticdebug.zip",
        sha256 = "484ae8396e4e2df8654a953db7c2dd5b20c4070e0c7366ba083e14ed084c4e2d",
        build_file = "@bzlmodrio-allwpilib//private/cpp/hal:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_hal_hal-cpp_windowsarm64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/hal/hal-cpp/2027.1-1.0-beta/hal-cpp-2027.1-1.0-beta-windowsarm64staticdebug.zip",
        sha256 = "ffbc104d56dbc0b17afa75d3aa75c430531762b3f7bf9f56beef3d55711f035c",
        build_file = "@bzlmodrio-allwpilib//private/cpp/hal:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_hal_hal-cpp_linuxsystemcore",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/hal/hal-cpp/2027.1-1.0-beta/hal-cpp-2027.1-1.0-beta-linuxsystemcore.zip",
        sha256 = "6191e773ddd7eee5f4eb30f9ceb5b20be904eba08af06229ffba037a4eb64dfb",
        build_file = "@bzlmodrio-allwpilib//private/cpp/hal:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_hal_hal-cpp_linuxsystemcorestatic",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/hal/hal-cpp/2027.1-1.0-beta/hal-cpp-2027.1-1.0-beta-linuxsystemcorestatic.zip",
        sha256 = "28cc8aaad581d6ee41330e7ee07aef98bdb2f5f7d9fc8fde91422e00cba40e99",
        build_file = "@bzlmodrio-allwpilib//private/cpp/hal:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_hal_hal-cpp_linuxsystemcoredebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/hal/hal-cpp/2027.1-1.0-beta/hal-cpp-2027.1-1.0-beta-linuxsystemcoredebug.zip",
        sha256 = "a16c9f62a4c8b446d5a046fb6cf1e565a8c0d0b7d39bff31551727dbbf4f79ea",
        build_file = "@bzlmodrio-allwpilib//private/cpp/hal:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_hal_hal-cpp_linuxsystemcorestaticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/hal/hal-cpp/2027.1-1.0-beta/hal-cpp-2027.1-1.0-beta-linuxsystemcorestaticdebug.zip",
        sha256 = "47553af0d73f425e86a860c370290caa178d50234da0f5a2b79be83876de1857",
        build_file = "@bzlmodrio-allwpilib//private/cpp/hal:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_cscore_cscore-cpp_headers",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/cscore/cscore-cpp/2027.1-1.0-beta/cscore-cpp-2027.1-1.0-beta-headers.zip",
        sha256 = "352508f09a593a7aac35fd0c85441702da8acf4ddb767a3025dbb57bbfb69499",
        build_file_content = cc_library_headers,
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_cscore_cscore-cpp_sources",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/cscore/cscore-cpp/2027.1-1.0-beta/cscore-cpp-2027.1-1.0-beta-sources.zip",
        sha256 = "45c8c81f7dd4e93c0fbd82860f72dc697d81dbf273a64130307f0271836e755c",
        build_file_content = cc_library_sources,
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_cscore_cscore-cpp_linuxarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/cscore/cscore-cpp/2027.1-1.0-beta/cscore-cpp-2027.1-1.0-beta-linuxarm64.zip",
        sha256 = "beca3ea8cdd04842c3597c96fa92cf7d335a4133890ed48e1cba1ea7c2cce75b",
        build_file = "@bzlmodrio-allwpilib//private/cpp/cscore:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_cscore_cscore-cpp_linuxx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/cscore/cscore-cpp/2027.1-1.0-beta/cscore-cpp-2027.1-1.0-beta-linuxx86-64.zip",
        sha256 = "7d47d4dbbdf19813d0fff2b2315bb92ba0547c021cf8434cc20811c1e1a34766",
        build_file = "@bzlmodrio-allwpilib//private/cpp/cscore:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_cscore_cscore-cpp_osxuniversal",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/cscore/cscore-cpp/2027.1-1.0-beta/cscore-cpp-2027.1-1.0-beta-osxuniversal.zip",
        sha256 = "1b4dd7969c224c763926163e863ed3d4a1aac13c0dab1e53e91aab31f6746442",
        build_file = "@bzlmodrio-allwpilib//private/cpp/cscore:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libcscore.dylib osx/universal/shared/libcscore.dylib",
            "install_name_tool -change libwpinet.dylib @rpath/libwpinet.dylib osx/universal/shared/libcscore.dylib",
            "install_name_tool -change libwpiutil.dylib @rpath/libwpiutil.dylib osx/universal/shared/libcscore.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_cscore_cscore-cpp_windowsx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/cscore/cscore-cpp/2027.1-1.0-beta/cscore-cpp-2027.1-1.0-beta-windowsx86-64.zip",
        sha256 = "04149f505194ddadab1d47a3ab772afd305422c16e3de3600d13fe9900aaff46",
        build_file = "@bzlmodrio-allwpilib//private/cpp/cscore:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_cscore_cscore-cpp_windowsarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/cscore/cscore-cpp/2027.1-1.0-beta/cscore-cpp-2027.1-1.0-beta-windowsarm64.zip",
        sha256 = "12149eaa70914bed02716e78e11486a49b900732c4df1be0dee18825d137ec05",
        build_file = "@bzlmodrio-allwpilib//private/cpp/cscore:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_cscore_cscore-cpp_linuxarm64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/cscore/cscore-cpp/2027.1-1.0-beta/cscore-cpp-2027.1-1.0-beta-linuxarm64static.zip",
        sha256 = "56c74d8fdc0cbcbd9934778b24390dc1624f979f803acff00a494b304e47a29e",
        build_file = "@bzlmodrio-allwpilib//private/cpp/cscore:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_cscore_cscore-cpp_linuxx86-64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/cscore/cscore-cpp/2027.1-1.0-beta/cscore-cpp-2027.1-1.0-beta-linuxx86-64static.zip",
        sha256 = "e17b9dcc3f058a253911b4ec66dbf8ba97cb34d938003e98a0188fe5fc545545",
        build_file = "@bzlmodrio-allwpilib//private/cpp/cscore:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_cscore_cscore-cpp_osxuniversalstatic",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/cscore/cscore-cpp/2027.1-1.0-beta/cscore-cpp-2027.1-1.0-beta-osxuniversalstatic.zip",
        sha256 = "d84b6b87b8f5235c0e72f3d07cac1c455b7c6dbd63721e2031a26e1b3d17c834",
        build_file = "@bzlmodrio-allwpilib//private/cpp/cscore:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_cscore_cscore-cpp_windowsx86-64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/cscore/cscore-cpp/2027.1-1.0-beta/cscore-cpp-2027.1-1.0-beta-windowsx86-64static.zip",
        sha256 = "e75f3be69dee2262a0e85c5e4b9c78d4df2cb81e30fb96ece6ca772020c77dec",
        build_file = "@bzlmodrio-allwpilib//private/cpp/cscore:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_cscore_cscore-cpp_windowsarm64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/cscore/cscore-cpp/2027.1-1.0-beta/cscore-cpp-2027.1-1.0-beta-windowsarm64static.zip",
        sha256 = "c0def509f5504bb58acc96788a079c52b46173a1897bbc1fd80b07323448f124",
        build_file = "@bzlmodrio-allwpilib//private/cpp/cscore:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_cscore_cscore-cpp_linuxarm64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/cscore/cscore-cpp/2027.1-1.0-beta/cscore-cpp-2027.1-1.0-beta-linuxarm64debug.zip",
        sha256 = "22b2e02b60648bc9397272740f290e5a4dd84005d53196d0663ff297adcbfe58",
        build_file = "@bzlmodrio-allwpilib//private/cpp/cscore:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_cscore_cscore-cpp_linuxx86-64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/cscore/cscore-cpp/2027.1-1.0-beta/cscore-cpp-2027.1-1.0-beta-linuxx86-64debug.zip",
        sha256 = "19eaf0043e5165027083aba9a872875ae32e0f872576497efbf479de9129593b",
        build_file = "@bzlmodrio-allwpilib//private/cpp/cscore:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_cscore_cscore-cpp_osxuniversaldebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/cscore/cscore-cpp/2027.1-1.0-beta/cscore-cpp-2027.1-1.0-beta-osxuniversaldebug.zip",
        sha256 = "e4cb65ef98f1da1990faa98b9ac29a1c3c32c91774d9d565f057db78ca4b22d0",
        build_file = "@bzlmodrio-allwpilib//private/cpp/cscore:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libcscore.dylib osx/universal/shared/libcscore.dylib",
            "install_name_tool -change libwpinet.dylib @rpath/libwpinet.dylib osx/universal/shared/libcscore.dylib",
            "install_name_tool -change libwpiutil.dylib @rpath/libwpiutil.dylib osx/universal/shared/libcscore.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_cscore_cscore-cpp_windowsx86-64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/cscore/cscore-cpp/2027.1-1.0-beta/cscore-cpp-2027.1-1.0-beta-windowsx86-64debug.zip",
        sha256 = "e87403be1fb6506bddf8dd131a936322a05adda787439e5a84abd73b3d095c0f",
        build_file = "@bzlmodrio-allwpilib//private/cpp/cscore:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_cscore_cscore-cpp_windowsarm64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/cscore/cscore-cpp/2027.1-1.0-beta/cscore-cpp-2027.1-1.0-beta-windowsarm64debug.zip",
        sha256 = "c62e9b61440582d922571870ef107994d93d452035ac62a368dcdf89faa6b363",
        build_file = "@bzlmodrio-allwpilib//private/cpp/cscore:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_cscore_cscore-cpp_linuxarm64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/cscore/cscore-cpp/2027.1-1.0-beta/cscore-cpp-2027.1-1.0-beta-linuxarm64staticdebug.zip",
        sha256 = "77c4be6e3d55e396d05fcbc73fa974c6580ca2b54f13f8260108a3e37ac257fa",
        build_file = "@bzlmodrio-allwpilib//private/cpp/cscore:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_cscore_cscore-cpp_linuxx86-64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/cscore/cscore-cpp/2027.1-1.0-beta/cscore-cpp-2027.1-1.0-beta-linuxx86-64staticdebug.zip",
        sha256 = "81462ad42daa753aba63212f9bacf0dc29c081913078c9285bb8df14a93784ec",
        build_file = "@bzlmodrio-allwpilib//private/cpp/cscore:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_cscore_cscore-cpp_osxuniversalstaticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/cscore/cscore-cpp/2027.1-1.0-beta/cscore-cpp-2027.1-1.0-beta-osxuniversalstaticdebug.zip",
        sha256 = "aaba9f60049290a7daaaecda0ea53932ac41f5739e02480aaaa896fcf950bb0b",
        build_file = "@bzlmodrio-allwpilib//private/cpp/cscore:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_cscore_cscore-cpp_windowsx86-64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/cscore/cscore-cpp/2027.1-1.0-beta/cscore-cpp-2027.1-1.0-beta-windowsx86-64staticdebug.zip",
        sha256 = "e239f1e6639a759636ea0609e32a7c4036f17871c711e2bd7bdda3a3917303a0",
        build_file = "@bzlmodrio-allwpilib//private/cpp/cscore:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_cscore_cscore-cpp_windowsarm64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/cscore/cscore-cpp/2027.1-1.0-beta/cscore-cpp-2027.1-1.0-beta-windowsarm64staticdebug.zip",
        sha256 = "8019fd48b49f52ad04e545147705374371cc7578633756502e03ad76fa9b9d43",
        build_file = "@bzlmodrio-allwpilib//private/cpp/cscore:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_cscore_cscore-cpp_linuxsystemcore",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/cscore/cscore-cpp/2027.1-1.0-beta/cscore-cpp-2027.1-1.0-beta-linuxsystemcore.zip",
        sha256 = "13e3de9403ac1101e1f2b2c1a410f37dd3b0a3eb471098c56dacc89d3a548833",
        build_file = "@bzlmodrio-allwpilib//private/cpp/cscore:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_cscore_cscore-cpp_linuxsystemcorestatic",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/cscore/cscore-cpp/2027.1-1.0-beta/cscore-cpp-2027.1-1.0-beta-linuxsystemcorestatic.zip",
        sha256 = "780c5b8574c774a96b201704cc7f50acbbc1b83df400f3d47b830d078b496c37",
        build_file = "@bzlmodrio-allwpilib//private/cpp/cscore:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_cscore_cscore-cpp_linuxsystemcoredebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/cscore/cscore-cpp/2027.1-1.0-beta/cscore-cpp-2027.1-1.0-beta-linuxsystemcoredebug.zip",
        sha256 = "2374235d8b0706308ae0e69fc03ccf28a58f2f31ef70c47e1d269b8b58105dd0",
        build_file = "@bzlmodrio-allwpilib//private/cpp/cscore:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_cscore_cscore-cpp_linuxsystemcorestaticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/cscore/cscore-cpp/2027.1-1.0-beta/cscore-cpp-2027.1-1.0-beta-linuxsystemcorestaticdebug.zip",
        sha256 = "69488b4236876078f1c0212d93233491c7ca1fb6318cd7bccc1e758921cb8a20",
        build_file = "@bzlmodrio-allwpilib//private/cpp/cscore:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpilibc_wpilibc-cpp_headers",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpilibc/wpilibc-cpp/2027.1-1.0-beta/wpilibc-cpp-2027.1-1.0-beta-headers.zip",
        sha256 = "428b044732b6a13f8e28393a85c26d9e33e390a636d9871e6d414f694613466e",
        build_file_content = cc_library_headers,
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpilibc_wpilibc-cpp_sources",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpilibc/wpilibc-cpp/2027.1-1.0-beta/wpilibc-cpp-2027.1-1.0-beta-sources.zip",
        sha256 = "ba23b9efff83291ccf9b4a03d44c9c8c50fcc5749732b48d890c64bc16670b67",
        build_file_content = cc_library_sources,
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpilibc_wpilibc-cpp_linuxarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpilibc/wpilibc-cpp/2027.1-1.0-beta/wpilibc-cpp-2027.1-1.0-beta-linuxarm64.zip",
        sha256 = "54bc5c539ce0d227bb6a9b868c36fedcbc981869f16bb3462eb346062b28d2d5",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpilibc:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpilibc_wpilibc-cpp_linuxx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpilibc/wpilibc-cpp/2027.1-1.0-beta/wpilibc-cpp-2027.1-1.0-beta-linuxx86-64.zip",
        sha256 = "ee5bcb6eaac1f6b1af41411ba44a1105a4003e1a289f40bdbdcfccda724883ec",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpilibc:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpilibc_wpilibc-cpp_osxuniversal",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpilibc/wpilibc-cpp/2027.1-1.0-beta/wpilibc-cpp-2027.1-1.0-beta-osxuniversal.zip",
        sha256 = "4ebd7f01b1e1ebeb442cd463947219177868f2eecb436a4c91496b665891a5db",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpilibc:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libwpilibc.dylib osx/universal/shared/libwpilibc.dylib",
            "install_name_tool -change libdatalog.dylib @rpath/libdatalog.dylib osx/universal/shared/libwpilibc.dylib",
            "install_name_tool -change libntcore.dylib @rpath/libntcore.dylib osx/universal/shared/libwpilibc.dylib",
            "install_name_tool -change libtelemetry.dylib @rpath/libtelemetry.dylib osx/universal/shared/libwpilibc.dylib",
            "install_name_tool -change libtunables.dylib @rpath/libtunables.dylib osx/universal/shared/libwpilibc.dylib",
            "install_name_tool -change libwpiHal.dylib @rpath/libwpiHal.dylib osx/universal/shared/libwpilibc.dylib",
            "install_name_tool -change libwpimath.dylib @rpath/libwpimath.dylib osx/universal/shared/libwpilibc.dylib",
            "install_name_tool -change libwpinet.dylib @rpath/libwpinet.dylib osx/universal/shared/libwpilibc.dylib",
            "install_name_tool -change libwpiutil.dylib @rpath/libwpiutil.dylib osx/universal/shared/libwpilibc.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpilibc_wpilibc-cpp_windowsx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpilibc/wpilibc-cpp/2027.1-1.0-beta/wpilibc-cpp-2027.1-1.0-beta-windowsx86-64.zip",
        sha256 = "5273092d670d0015c861e4a1e3c914ab3c7459dbe0e492e606b87fda7cae20ab",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpilibc:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpilibc_wpilibc-cpp_windowsarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpilibc/wpilibc-cpp/2027.1-1.0-beta/wpilibc-cpp-2027.1-1.0-beta-windowsarm64.zip",
        sha256 = "a00903ed146459d91c4fb306f43c7c368ed8387835cf5f09c789d1f1235b88f7",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpilibc:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpilibc_wpilibc-cpp_linuxarm64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpilibc/wpilibc-cpp/2027.1-1.0-beta/wpilibc-cpp-2027.1-1.0-beta-linuxarm64static.zip",
        sha256 = "f22201db9d3b6abef70a73f5026570a8dc62abe60025b0e2c30622d3f1e601a1",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpilibc:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpilibc_wpilibc-cpp_linuxx86-64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpilibc/wpilibc-cpp/2027.1-1.0-beta/wpilibc-cpp-2027.1-1.0-beta-linuxx86-64static.zip",
        sha256 = "41f8459b341c1b2e6f7a1b66ec765eede644d85abaefd142cfc34bed6a0b1747",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpilibc:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpilibc_wpilibc-cpp_osxuniversalstatic",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpilibc/wpilibc-cpp/2027.1-1.0-beta/wpilibc-cpp-2027.1-1.0-beta-osxuniversalstatic.zip",
        sha256 = "fc2a40d4b23adb1dbe2b7193a196710d5b83d556d5efd41374a6b003cc2e2614",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpilibc:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpilibc_wpilibc-cpp_windowsx86-64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpilibc/wpilibc-cpp/2027.1-1.0-beta/wpilibc-cpp-2027.1-1.0-beta-windowsx86-64static.zip",
        sha256 = "cda0ef36d9d94aceeea163540793dd15ff6618710f14c366de31ae5dd49b59a9",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpilibc:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpilibc_wpilibc-cpp_windowsarm64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpilibc/wpilibc-cpp/2027.1-1.0-beta/wpilibc-cpp-2027.1-1.0-beta-windowsarm64static.zip",
        sha256 = "31711dd02ec673b1c92e604cd2304d2d981a46b36e0645989836b2729400e83d",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpilibc:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpilibc_wpilibc-cpp_linuxarm64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpilibc/wpilibc-cpp/2027.1-1.0-beta/wpilibc-cpp-2027.1-1.0-beta-linuxarm64debug.zip",
        sha256 = "723b59a31006a409f99b1a27880a85c73ca27e6a5d418529c37f42c0bc214836",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpilibc:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpilibc_wpilibc-cpp_linuxx86-64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpilibc/wpilibc-cpp/2027.1-1.0-beta/wpilibc-cpp-2027.1-1.0-beta-linuxx86-64debug.zip",
        sha256 = "9dd940af3a681489dbc7b3c8dac26e055dc459c61421e45c1e235cc4ab607742",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpilibc:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpilibc_wpilibc-cpp_osxuniversaldebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpilibc/wpilibc-cpp/2027.1-1.0-beta/wpilibc-cpp-2027.1-1.0-beta-osxuniversaldebug.zip",
        sha256 = "7d6f69d22b4cfbd093d830521ee58839d9bb217798a6f21ebd07e94d18caf020",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpilibc:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libwpilibc.dylib osx/universal/shared/libwpilibc.dylib",
            "install_name_tool -change libdatalog.dylib @rpath/libdatalog.dylib osx/universal/shared/libwpilibc.dylib",
            "install_name_tool -change libntcore.dylib @rpath/libntcore.dylib osx/universal/shared/libwpilibc.dylib",
            "install_name_tool -change libtelemetry.dylib @rpath/libtelemetry.dylib osx/universal/shared/libwpilibc.dylib",
            "install_name_tool -change libtunables.dylib @rpath/libtunables.dylib osx/universal/shared/libwpilibc.dylib",
            "install_name_tool -change libwpiHal.dylib @rpath/libwpiHal.dylib osx/universal/shared/libwpilibc.dylib",
            "install_name_tool -change libwpimath.dylib @rpath/libwpimath.dylib osx/universal/shared/libwpilibc.dylib",
            "install_name_tool -change libwpinet.dylib @rpath/libwpinet.dylib osx/universal/shared/libwpilibc.dylib",
            "install_name_tool -change libwpiutil.dylib @rpath/libwpiutil.dylib osx/universal/shared/libwpilibc.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpilibc_wpilibc-cpp_windowsx86-64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpilibc/wpilibc-cpp/2027.1-1.0-beta/wpilibc-cpp-2027.1-1.0-beta-windowsx86-64debug.zip",
        sha256 = "962da032a30572b9e16054e497c788911b0099529fd0c2c42e2d71357cbcc801",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpilibc:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpilibc_wpilibc-cpp_windowsarm64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpilibc/wpilibc-cpp/2027.1-1.0-beta/wpilibc-cpp-2027.1-1.0-beta-windowsarm64debug.zip",
        sha256 = "8109217d6578600bb342a9f81ac30ae25661306c1887a8831f1f005edc8d2582",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpilibc:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpilibc_wpilibc-cpp_linuxarm64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpilibc/wpilibc-cpp/2027.1-1.0-beta/wpilibc-cpp-2027.1-1.0-beta-linuxarm64staticdebug.zip",
        sha256 = "edf7d31e570876854fceb3677459a8e1ebc4be376a4686c0223a57d67f995ca7",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpilibc:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpilibc_wpilibc-cpp_linuxx86-64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpilibc/wpilibc-cpp/2027.1-1.0-beta/wpilibc-cpp-2027.1-1.0-beta-linuxx86-64staticdebug.zip",
        sha256 = "466b6d27a796385747b6dc0cec777ba332c220242f978869e0fb395431a7ab18",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpilibc:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpilibc_wpilibc-cpp_osxuniversalstaticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpilibc/wpilibc-cpp/2027.1-1.0-beta/wpilibc-cpp-2027.1-1.0-beta-osxuniversalstaticdebug.zip",
        sha256 = "a16ae2ac85ae97ab45fad60406896879867f784ee0f4843c65d99d6c751c1814",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpilibc:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpilibc_wpilibc-cpp_windowsx86-64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpilibc/wpilibc-cpp/2027.1-1.0-beta/wpilibc-cpp-2027.1-1.0-beta-windowsx86-64staticdebug.zip",
        sha256 = "18704f547bae282f26993201e20562fae1d042370ea3df8af0391f122cb76283",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpilibc:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpilibc_wpilibc-cpp_windowsarm64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpilibc/wpilibc-cpp/2027.1-1.0-beta/wpilibc-cpp-2027.1-1.0-beta-windowsarm64staticdebug.zip",
        sha256 = "fec14ae8f2837f048dadc9c15c66d51d2ddaf2daab093c5cca979555cd9b824b",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpilibc:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpilibc_wpilibc-cpp_linuxsystemcore",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpilibc/wpilibc-cpp/2027.1-1.0-beta/wpilibc-cpp-2027.1-1.0-beta-linuxsystemcore.zip",
        sha256 = "145ae4213e692c1150b460419c0e43f834c7e0b0ccb2677dfc65eaeb0ecf98b4",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpilibc:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpilibc_wpilibc-cpp_linuxsystemcorestatic",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpilibc/wpilibc-cpp/2027.1-1.0-beta/wpilibc-cpp-2027.1-1.0-beta-linuxsystemcorestatic.zip",
        sha256 = "9f9e10038817dd4b661bfb7a9affd48fe4d32c38e0daa9b164e113805a8fc721",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpilibc:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpilibc_wpilibc-cpp_linuxsystemcoredebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpilibc/wpilibc-cpp/2027.1-1.0-beta/wpilibc-cpp-2027.1-1.0-beta-linuxsystemcoredebug.zip",
        sha256 = "9315a53a8ac84b69d50a7045f391bf8e8d3e87ddf055fd201386159b53e09d40",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpilibc:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_wpilibc_wpilibc-cpp_linuxsystemcorestaticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/wpilibc/wpilibc-cpp/2027.1-1.0-beta/wpilibc-cpp-2027.1-1.0-beta-linuxsystemcorestaticdebug.zip",
        sha256 = "c110c97dddd80d490f3d445b45794ad0fc26e76062f04e5f61bb446924c7c763",
        build_file = "@bzlmodrio-allwpilib//private/cpp/wpilibc:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_cameraserver_cameraserver-cpp_headers",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/cameraserver/cameraserver-cpp/2027.1-1.0-beta/cameraserver-cpp-2027.1-1.0-beta-headers.zip",
        sha256 = "99a4245e25406588e3775ce0908024165227dbc824a3e3fdd539a2bcfce3a454",
        build_file_content = cc_library_headers,
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_cameraserver_cameraserver-cpp_sources",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/cameraserver/cameraserver-cpp/2027.1-1.0-beta/cameraserver-cpp-2027.1-1.0-beta-sources.zip",
        sha256 = "7dc3282199329d52fec7ad361214004cb4d929b1ef7c5186a5aa1955fd168a28",
        build_file_content = cc_library_sources,
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_cameraserver_cameraserver-cpp_linuxarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/cameraserver/cameraserver-cpp/2027.1-1.0-beta/cameraserver-cpp-2027.1-1.0-beta-linuxarm64.zip",
        sha256 = "74e4f7030729d627287eecc4a2f7a0c86e9e4154ea677105eb2b71b20fb991b3",
        build_file = "@bzlmodrio-allwpilib//private/cpp/cameraserver:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_cameraserver_cameraserver-cpp_linuxx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/cameraserver/cameraserver-cpp/2027.1-1.0-beta/cameraserver-cpp-2027.1-1.0-beta-linuxx86-64.zip",
        sha256 = "b0ab8b835e4bd1a17afadcec39f01d2af9b49a26fd409adbcaf1864c3ee69902",
        build_file = "@bzlmodrio-allwpilib//private/cpp/cameraserver:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_cameraserver_cameraserver-cpp_osxuniversal",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/cameraserver/cameraserver-cpp/2027.1-1.0-beta/cameraserver-cpp-2027.1-1.0-beta-osxuniversal.zip",
        sha256 = "b157d73ad1a4a7e0996d772bf1ad4e1762202b2ceb9f03d0bca3fbb008b8270f",
        build_file = "@bzlmodrio-allwpilib//private/cpp/cameraserver:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libcameraserver.dylib osx/universal/shared/libcameraserver.dylib",
            "install_name_tool -change libcscore.dylib @rpath/libcscore.dylib osx/universal/shared/libcameraserver.dylib",
            "install_name_tool -change libdatalog.dylib @rpath/libdatalog.dylib osx/universal/shared/libcameraserver.dylib",
            "install_name_tool -change libntcore.dylib @rpath/libntcore.dylib osx/universal/shared/libcameraserver.dylib",
            "install_name_tool -change libtelemetry.dylib @rpath/libtelemetry.dylib osx/universal/shared/libcameraserver.dylib",
            "install_name_tool -change libtunables.dylib @rpath/libtunables.dylib osx/universal/shared/libcameraserver.dylib",
            "install_name_tool -change libwpiHal.dylib @rpath/libwpiHal.dylib osx/universal/shared/libcameraserver.dylib",
            "install_name_tool -change libwpilibc.dylib @rpath/libwpilibc.dylib osx/universal/shared/libcameraserver.dylib",
            "install_name_tool -change libwpimath.dylib @rpath/libwpimath.dylib osx/universal/shared/libcameraserver.dylib",
            "install_name_tool -change libwpinet.dylib @rpath/libwpinet.dylib osx/universal/shared/libcameraserver.dylib",
            "install_name_tool -change libwpiutil.dylib @rpath/libwpiutil.dylib osx/universal/shared/libcameraserver.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_cameraserver_cameraserver-cpp_windowsx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/cameraserver/cameraserver-cpp/2027.1-1.0-beta/cameraserver-cpp-2027.1-1.0-beta-windowsx86-64.zip",
        sha256 = "c52f968a59ac1259a9b214329efe4dc851c14f47a37730f76d5665700c8cc796",
        build_file = "@bzlmodrio-allwpilib//private/cpp/cameraserver:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_cameraserver_cameraserver-cpp_windowsarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/cameraserver/cameraserver-cpp/2027.1-1.0-beta/cameraserver-cpp-2027.1-1.0-beta-windowsarm64.zip",
        sha256 = "4c7408bbddc107c1fe2468c53273053bdf213e4e1c505915812b58c25d1b9de7",
        build_file = "@bzlmodrio-allwpilib//private/cpp/cameraserver:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_cameraserver_cameraserver-cpp_linuxarm64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/cameraserver/cameraserver-cpp/2027.1-1.0-beta/cameraserver-cpp-2027.1-1.0-beta-linuxarm64static.zip",
        sha256 = "e6b35a922ccfb5c7e26c8881c0d68344ea397cbd3eef033bc38f93541ef808ec",
        build_file = "@bzlmodrio-allwpilib//private/cpp/cameraserver:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_cameraserver_cameraserver-cpp_linuxx86-64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/cameraserver/cameraserver-cpp/2027.1-1.0-beta/cameraserver-cpp-2027.1-1.0-beta-linuxx86-64static.zip",
        sha256 = "3a2d1f39ce6f8b3202bb06a5c5c9edcf93d5ac748d0104664aa284d8f6c45ee7",
        build_file = "@bzlmodrio-allwpilib//private/cpp/cameraserver:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_cameraserver_cameraserver-cpp_osxuniversalstatic",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/cameraserver/cameraserver-cpp/2027.1-1.0-beta/cameraserver-cpp-2027.1-1.0-beta-osxuniversalstatic.zip",
        sha256 = "3fa81d3eb87b8bc799c4c9f24329cc5f66edc1969e3a6c0049501de0c2d496e4",
        build_file = "@bzlmodrio-allwpilib//private/cpp/cameraserver:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_cameraserver_cameraserver-cpp_windowsx86-64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/cameraserver/cameraserver-cpp/2027.1-1.0-beta/cameraserver-cpp-2027.1-1.0-beta-windowsx86-64static.zip",
        sha256 = "24ba7623b5006b0890fd0600f5ecc4131695066dd2463e03e744f328e676a396",
        build_file = "@bzlmodrio-allwpilib//private/cpp/cameraserver:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_cameraserver_cameraserver-cpp_windowsarm64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/cameraserver/cameraserver-cpp/2027.1-1.0-beta/cameraserver-cpp-2027.1-1.0-beta-windowsarm64static.zip",
        sha256 = "0eff32e8ac8cce0e694c4e64965a7485b175eb2cb04bf15d8b74f16ef09ab423",
        build_file = "@bzlmodrio-allwpilib//private/cpp/cameraserver:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_cameraserver_cameraserver-cpp_linuxarm64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/cameraserver/cameraserver-cpp/2027.1-1.0-beta/cameraserver-cpp-2027.1-1.0-beta-linuxarm64debug.zip",
        sha256 = "1f3212c813abe6df48ed9d53db23335e500d571836e863f89d709a0bfe7434a1",
        build_file = "@bzlmodrio-allwpilib//private/cpp/cameraserver:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_cameraserver_cameraserver-cpp_linuxx86-64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/cameraserver/cameraserver-cpp/2027.1-1.0-beta/cameraserver-cpp-2027.1-1.0-beta-linuxx86-64debug.zip",
        sha256 = "36a0b97453485acc610113c4bb629ad740b9147b85faca95ccc3f4ccd2732f69",
        build_file = "@bzlmodrio-allwpilib//private/cpp/cameraserver:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_cameraserver_cameraserver-cpp_osxuniversaldebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/cameraserver/cameraserver-cpp/2027.1-1.0-beta/cameraserver-cpp-2027.1-1.0-beta-osxuniversaldebug.zip",
        sha256 = "0a6bb7bdc3865190900e8ba04089ebfedad7a50ce7a5f926ce48beb66b00d613",
        build_file = "@bzlmodrio-allwpilib//private/cpp/cameraserver:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libcameraserver.dylib osx/universal/shared/libcameraserver.dylib",
            "install_name_tool -change libcscore.dylib @rpath/libcscore.dylib osx/universal/shared/libcameraserver.dylib",
            "install_name_tool -change libdatalog.dylib @rpath/libdatalog.dylib osx/universal/shared/libcameraserver.dylib",
            "install_name_tool -change libntcore.dylib @rpath/libntcore.dylib osx/universal/shared/libcameraserver.dylib",
            "install_name_tool -change libtelemetry.dylib @rpath/libtelemetry.dylib osx/universal/shared/libcameraserver.dylib",
            "install_name_tool -change libtunables.dylib @rpath/libtunables.dylib osx/universal/shared/libcameraserver.dylib",
            "install_name_tool -change libwpiHal.dylib @rpath/libwpiHal.dylib osx/universal/shared/libcameraserver.dylib",
            "install_name_tool -change libwpilibc.dylib @rpath/libwpilibc.dylib osx/universal/shared/libcameraserver.dylib",
            "install_name_tool -change libwpimath.dylib @rpath/libwpimath.dylib osx/universal/shared/libcameraserver.dylib",
            "install_name_tool -change libwpinet.dylib @rpath/libwpinet.dylib osx/universal/shared/libcameraserver.dylib",
            "install_name_tool -change libwpiutil.dylib @rpath/libwpiutil.dylib osx/universal/shared/libcameraserver.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_cameraserver_cameraserver-cpp_windowsx86-64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/cameraserver/cameraserver-cpp/2027.1-1.0-beta/cameraserver-cpp-2027.1-1.0-beta-windowsx86-64debug.zip",
        sha256 = "6c13971d87050a8dfef9892d69ea169a8830b2cd8966f290a8653eb185b83820",
        build_file = "@bzlmodrio-allwpilib//private/cpp/cameraserver:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_cameraserver_cameraserver-cpp_windowsarm64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/cameraserver/cameraserver-cpp/2027.1-1.0-beta/cameraserver-cpp-2027.1-1.0-beta-windowsarm64debug.zip",
        sha256 = "af06d4e3fced6378da90fa81bba7b382f4a406829517e09b7c4f1e7a7c35bc4b",
        build_file = "@bzlmodrio-allwpilib//private/cpp/cameraserver:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_cameraserver_cameraserver-cpp_linuxarm64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/cameraserver/cameraserver-cpp/2027.1-1.0-beta/cameraserver-cpp-2027.1-1.0-beta-linuxarm64staticdebug.zip",
        sha256 = "43e02ed25b05a87458b5a22b86160c769e513f1fed44be246b6b33654a5593fe",
        build_file = "@bzlmodrio-allwpilib//private/cpp/cameraserver:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_cameraserver_cameraserver-cpp_linuxx86-64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/cameraserver/cameraserver-cpp/2027.1-1.0-beta/cameraserver-cpp-2027.1-1.0-beta-linuxx86-64staticdebug.zip",
        sha256 = "0aeb4886a92e7e3252c5555fc3339dda91bed0705263ecef6e0d4b98cdd60cda",
        build_file = "@bzlmodrio-allwpilib//private/cpp/cameraserver:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_cameraserver_cameraserver-cpp_osxuniversalstaticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/cameraserver/cameraserver-cpp/2027.1-1.0-beta/cameraserver-cpp-2027.1-1.0-beta-osxuniversalstaticdebug.zip",
        sha256 = "7480629729cc104d0728db1e926d4718d1202eba48de4b67f168cf0fc2036444",
        build_file = "@bzlmodrio-allwpilib//private/cpp/cameraserver:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_cameraserver_cameraserver-cpp_windowsx86-64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/cameraserver/cameraserver-cpp/2027.1-1.0-beta/cameraserver-cpp-2027.1-1.0-beta-windowsx86-64staticdebug.zip",
        sha256 = "76b9e3f7769e068970a36bc9f0123daec1ba7be7ce602c96adf9307975ec2451",
        build_file = "@bzlmodrio-allwpilib//private/cpp/cameraserver:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_cameraserver_cameraserver-cpp_windowsarm64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/cameraserver/cameraserver-cpp/2027.1-1.0-beta/cameraserver-cpp-2027.1-1.0-beta-windowsarm64staticdebug.zip",
        sha256 = "6be429328728ce23ae9372eb657af64c613b9d992b01b53053d2ab5fa23c6d80",
        build_file = "@bzlmodrio-allwpilib//private/cpp/cameraserver:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_cameraserver_cameraserver-cpp_linuxsystemcore",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/cameraserver/cameraserver-cpp/2027.1-1.0-beta/cameraserver-cpp-2027.1-1.0-beta-linuxsystemcore.zip",
        sha256 = "67e457cb3df57552c734d0d32ace2bfa01e70fb58add6479687f7f0ec377ac95",
        build_file = "@bzlmodrio-allwpilib//private/cpp/cameraserver:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_cameraserver_cameraserver-cpp_linuxsystemcorestatic",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/cameraserver/cameraserver-cpp/2027.1-1.0-beta/cameraserver-cpp-2027.1-1.0-beta-linuxsystemcorestatic.zip",
        sha256 = "e6d4ebc01846ce38ed8b4182b3518e9cc61dc0e44d16d9bff068896baaf8c084",
        build_file = "@bzlmodrio-allwpilib//private/cpp/cameraserver:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_cameraserver_cameraserver-cpp_linuxsystemcoredebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/cameraserver/cameraserver-cpp/2027.1-1.0-beta/cameraserver-cpp-2027.1-1.0-beta-linuxsystemcoredebug.zip",
        sha256 = "1fec4c05477aacfef44eed7a5546a7229b833210a2930bb23b771d86ee8da862",
        build_file = "@bzlmodrio-allwpilib//private/cpp/cameraserver:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_cameraserver_cameraserver-cpp_linuxsystemcorestaticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/cameraserver/cameraserver-cpp/2027.1-1.0-beta/cameraserver-cpp-2027.1-1.0-beta-linuxsystemcorestaticdebug.zip",
        sha256 = "55914cec37ed88f4440d0628cdf8bb10a275ec95b4d83fe0d26e98331e9671ef",
        build_file = "@bzlmodrio-allwpilib//private/cpp/cameraserver:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_drivers_drivers-cpp_headers",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/drivers/drivers-cpp/2027.1-1.0-beta/drivers-cpp-2027.1-1.0-beta-headers.zip",
        sha256 = "79a08bb90ff209c073bd2c26b734b8cd3f630ca1f05011b4d9d415849d2017e9",
        build_file_content = cc_library_headers,
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_drivers_drivers-cpp_sources",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/drivers/drivers-cpp/2027.1-1.0-beta/drivers-cpp-2027.1-1.0-beta-sources.zip",
        sha256 = "a2f5e45ae719d5ff9079e73e5802050a5f4b4e8142e180d51237fda6916999f3",
        build_file_content = cc_library_sources,
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_drivers_drivers-cpp_linuxarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/drivers/drivers-cpp/2027.1-1.0-beta/drivers-cpp-2027.1-1.0-beta-linuxarm64.zip",
        sha256 = "d37d72dc58cca5d1cd85c33b23daf5dfc08ed3b4a370ff2d124cebd28d071b22",
        build_file = "@bzlmodrio-allwpilib//private/cpp/drivers:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_drivers_drivers-cpp_linuxx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/drivers/drivers-cpp/2027.1-1.0-beta/drivers-cpp-2027.1-1.0-beta-linuxx86-64.zip",
        sha256 = "0cc83a192c1a0984b54c52ecb6dbb8b3bedc194230b1c6f16819741ac69053bf",
        build_file = "@bzlmodrio-allwpilib//private/cpp/drivers:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_drivers_drivers-cpp_osxuniversal",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/drivers/drivers-cpp/2027.1-1.0-beta/drivers-cpp-2027.1-1.0-beta-osxuniversal.zip",
        sha256 = "b9934de235c0d2f50ea3d827de6de7106b9f62d5c00f90139d802d27776cf1c2",
        build_file = "@bzlmodrio-allwpilib//private/cpp/drivers:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libdrivers.dylib osx/universal/shared/libdrivers.dylib",
            "install_name_tool -change libdatalog.dylib @rpath/libdatalog.dylib osx/universal/shared/libdrivers.dylib",
            "install_name_tool -change libntcore.dylib @rpath/libntcore.dylib osx/universal/shared/libdrivers.dylib",
            "install_name_tool -change libtelemetry.dylib @rpath/libtelemetry.dylib osx/universal/shared/libdrivers.dylib",
            "install_name_tool -change libtunables.dylib @rpath/libtunables.dylib osx/universal/shared/libdrivers.dylib",
            "install_name_tool -change libwpiHal.dylib @rpath/libwpiHal.dylib osx/universal/shared/libdrivers.dylib",
            "install_name_tool -change libwpilibc.dylib @rpath/libwpilibc.dylib osx/universal/shared/libdrivers.dylib",
            "install_name_tool -change libwpimath.dylib @rpath/libwpimath.dylib osx/universal/shared/libdrivers.dylib",
            "install_name_tool -change libwpinet.dylib @rpath/libwpinet.dylib osx/universal/shared/libdrivers.dylib",
            "install_name_tool -change libwpiutil.dylib @rpath/libwpiutil.dylib osx/universal/shared/libdrivers.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_drivers_drivers-cpp_windowsx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/drivers/drivers-cpp/2027.1-1.0-beta/drivers-cpp-2027.1-1.0-beta-windowsx86-64.zip",
        sha256 = "83a0a9b5d20471cd50e334e64e17c0f3a92961f9f49d92e5f5058947e41c11bf",
        build_file = "@bzlmodrio-allwpilib//private/cpp/drivers:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_drivers_drivers-cpp_windowsarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/drivers/drivers-cpp/2027.1-1.0-beta/drivers-cpp-2027.1-1.0-beta-windowsarm64.zip",
        sha256 = "ff4daa9ab51fe1cc73e4b8fad5797394219c8f331b67fe09682a1cc9876b39f3",
        build_file = "@bzlmodrio-allwpilib//private/cpp/drivers:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_drivers_drivers-cpp_linuxarm64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/drivers/drivers-cpp/2027.1-1.0-beta/drivers-cpp-2027.1-1.0-beta-linuxarm64static.zip",
        sha256 = "cc189654802431161f2821478b845a473f0ef1478f13ffe3e41c260185c396ab",
        build_file = "@bzlmodrio-allwpilib//private/cpp/drivers:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_drivers_drivers-cpp_linuxx86-64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/drivers/drivers-cpp/2027.1-1.0-beta/drivers-cpp-2027.1-1.0-beta-linuxx86-64static.zip",
        sha256 = "f86ae534f92a03b1063143cef39087f505e70db28d9116577ed3e2fac115cdbc",
        build_file = "@bzlmodrio-allwpilib//private/cpp/drivers:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_drivers_drivers-cpp_osxuniversalstatic",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/drivers/drivers-cpp/2027.1-1.0-beta/drivers-cpp-2027.1-1.0-beta-osxuniversalstatic.zip",
        sha256 = "a3765e82b9b1ea14d7beec407e9ee42dd5e1d3b4a6be3a6fad5bcae34cf63d5b",
        build_file = "@bzlmodrio-allwpilib//private/cpp/drivers:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_drivers_drivers-cpp_windowsx86-64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/drivers/drivers-cpp/2027.1-1.0-beta/drivers-cpp-2027.1-1.0-beta-windowsx86-64static.zip",
        sha256 = "b55d0edff38985394e07afa6eb1561d366e005c47a18cb3311ff998fbdc65e56",
        build_file = "@bzlmodrio-allwpilib//private/cpp/drivers:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_drivers_drivers-cpp_windowsarm64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/drivers/drivers-cpp/2027.1-1.0-beta/drivers-cpp-2027.1-1.0-beta-windowsarm64static.zip",
        sha256 = "faf64ad892185c7326e4ddf0d0e509231248b3ff49d01c088be847e2594e938c",
        build_file = "@bzlmodrio-allwpilib//private/cpp/drivers:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_drivers_drivers-cpp_linuxarm64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/drivers/drivers-cpp/2027.1-1.0-beta/drivers-cpp-2027.1-1.0-beta-linuxarm64debug.zip",
        sha256 = "4726329bd266a3999481915e41ff3c7692176051e54d5b6443ea9c19811a69d4",
        build_file = "@bzlmodrio-allwpilib//private/cpp/drivers:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_drivers_drivers-cpp_linuxx86-64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/drivers/drivers-cpp/2027.1-1.0-beta/drivers-cpp-2027.1-1.0-beta-linuxx86-64debug.zip",
        sha256 = "e9560c7d5f7cb48aac5d7542778e8c5e92717d448c077b22d7f96804b9d24cc3",
        build_file = "@bzlmodrio-allwpilib//private/cpp/drivers:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_drivers_drivers-cpp_osxuniversaldebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/drivers/drivers-cpp/2027.1-1.0-beta/drivers-cpp-2027.1-1.0-beta-osxuniversaldebug.zip",
        sha256 = "f347e6a9b3355fd444933c47705acca6a3e131ad95c18abe0c11924b4031d956",
        build_file = "@bzlmodrio-allwpilib//private/cpp/drivers:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libdrivers.dylib osx/universal/shared/libdrivers.dylib",
            "install_name_tool -change libdatalog.dylib @rpath/libdatalog.dylib osx/universal/shared/libdrivers.dylib",
            "install_name_tool -change libntcore.dylib @rpath/libntcore.dylib osx/universal/shared/libdrivers.dylib",
            "install_name_tool -change libtelemetry.dylib @rpath/libtelemetry.dylib osx/universal/shared/libdrivers.dylib",
            "install_name_tool -change libtunables.dylib @rpath/libtunables.dylib osx/universal/shared/libdrivers.dylib",
            "install_name_tool -change libwpiHal.dylib @rpath/libwpiHal.dylib osx/universal/shared/libdrivers.dylib",
            "install_name_tool -change libwpilibc.dylib @rpath/libwpilibc.dylib osx/universal/shared/libdrivers.dylib",
            "install_name_tool -change libwpimath.dylib @rpath/libwpimath.dylib osx/universal/shared/libdrivers.dylib",
            "install_name_tool -change libwpinet.dylib @rpath/libwpinet.dylib osx/universal/shared/libdrivers.dylib",
            "install_name_tool -change libwpiutil.dylib @rpath/libwpiutil.dylib osx/universal/shared/libdrivers.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_drivers_drivers-cpp_windowsx86-64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/drivers/drivers-cpp/2027.1-1.0-beta/drivers-cpp-2027.1-1.0-beta-windowsx86-64debug.zip",
        sha256 = "196b70aeaa5ca32f4721fdbf132b42aa188a9e3861221aa6a783f4f4289be26a",
        build_file = "@bzlmodrio-allwpilib//private/cpp/drivers:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_drivers_drivers-cpp_windowsarm64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/drivers/drivers-cpp/2027.1-1.0-beta/drivers-cpp-2027.1-1.0-beta-windowsarm64debug.zip",
        sha256 = "ca239aa7d22939ceafcc9ec2a5441eeee631ef75f1c74ace4bbfcd680f93557a",
        build_file = "@bzlmodrio-allwpilib//private/cpp/drivers:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_drivers_drivers-cpp_linuxarm64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/drivers/drivers-cpp/2027.1-1.0-beta/drivers-cpp-2027.1-1.0-beta-linuxarm64staticdebug.zip",
        sha256 = "20f3dc0712a084d1c9de8bce402669be8909cd37d40f45add57e772c3ea41139",
        build_file = "@bzlmodrio-allwpilib//private/cpp/drivers:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_drivers_drivers-cpp_linuxx86-64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/drivers/drivers-cpp/2027.1-1.0-beta/drivers-cpp-2027.1-1.0-beta-linuxx86-64staticdebug.zip",
        sha256 = "f0fdf98f1eb16ba73f9a63969012eae9b2474608c7a34ccd2486939a34eddeaf",
        build_file = "@bzlmodrio-allwpilib//private/cpp/drivers:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_drivers_drivers-cpp_osxuniversalstaticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/drivers/drivers-cpp/2027.1-1.0-beta/drivers-cpp-2027.1-1.0-beta-osxuniversalstaticdebug.zip",
        sha256 = "0ed0f5fa48827eb54f25dc51a0902e2ec8d98bd3c4afbacf0c378a0a74c63d30",
        build_file = "@bzlmodrio-allwpilib//private/cpp/drivers:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_drivers_drivers-cpp_windowsx86-64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/drivers/drivers-cpp/2027.1-1.0-beta/drivers-cpp-2027.1-1.0-beta-windowsx86-64staticdebug.zip",
        sha256 = "8c1cf84fafefa993c72e070035f7a8b7cc734295a6680265a2b90b071700cbee",
        build_file = "@bzlmodrio-allwpilib//private/cpp/drivers:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_drivers_drivers-cpp_windowsarm64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/drivers/drivers-cpp/2027.1-1.0-beta/drivers-cpp-2027.1-1.0-beta-windowsarm64staticdebug.zip",
        sha256 = "cced2b7874e1c63e05d246ab713fd5109a129d5b6c9040c405af792bbdd7ba69",
        build_file = "@bzlmodrio-allwpilib//private/cpp/drivers:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_drivers_drivers-cpp_linuxsystemcore",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/drivers/drivers-cpp/2027.1-1.0-beta/drivers-cpp-2027.1-1.0-beta-linuxsystemcore.zip",
        sha256 = "c5b69d17812942dfceb7508487ce74a210bb5677300a3a06a33f96c24f801009",
        build_file = "@bzlmodrio-allwpilib//private/cpp/drivers:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_drivers_drivers-cpp_linuxsystemcorestatic",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/drivers/drivers-cpp/2027.1-1.0-beta/drivers-cpp-2027.1-1.0-beta-linuxsystemcorestatic.zip",
        sha256 = "e70cd3b8815612c3a46e635532de40eb7b96013e7d22c7c7c5b75e0c8f4edb5d",
        build_file = "@bzlmodrio-allwpilib//private/cpp/drivers:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_drivers_drivers-cpp_linuxsystemcoredebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/drivers/drivers-cpp/2027.1-1.0-beta/drivers-cpp-2027.1-1.0-beta-linuxsystemcoredebug.zip",
        sha256 = "767ae93d825f584163d9ebd7b5dccea97daf95b1d06c84643c47597c7cb3b964",
        build_file = "@bzlmodrio-allwpilib//private/cpp/drivers:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_drivers_drivers-cpp_linuxsystemcorestaticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/drivers/drivers-cpp/2027.1-1.0-beta/drivers-cpp-2027.1-1.0-beta-linuxsystemcorestaticdebug.zip",
        sha256 = "ce3478e41be73c62dfd39a6396ed35f770b67010ff697f43d83de73d7596cd21",
        build_file = "@bzlmodrio-allwpilib//private/cpp/drivers:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_commandsv2_commandsv2-cpp_headers",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/commandsv2/commandsv2-cpp/2027.1-1.0-beta/commandsv2-cpp-2027.1-1.0-beta-headers.zip",
        sha256 = "258c6ff8b9a4cefa138d74c80929b77f728a1511aa24339d042f83f68c79ad98",
        build_file_content = cc_library_headers,
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_commandsv2_commandsv2-cpp_sources",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/commandsv2/commandsv2-cpp/2027.1-1.0-beta/commandsv2-cpp-2027.1-1.0-beta-sources.zip",
        sha256 = "4b4aa4be0e8b6ea01aa7c7c5ddb45370e68a9a985e0f35055eee2b7d89bfb76e",
        build_file_content = cc_library_sources,
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_commandsv2_commandsv2-cpp_linuxarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/commandsv2/commandsv2-cpp/2027.1-1.0-beta/commandsv2-cpp-2027.1-1.0-beta-linuxarm64.zip",
        sha256 = "3fc727e30e94fb8d55af87b62d9cd8bd93e32fb2d1fc287a0e05a237ed5ab10a",
        build_file = "@bzlmodrio-allwpilib//private/cpp/commandsv2:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_commandsv2_commandsv2-cpp_linuxx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/commandsv2/commandsv2-cpp/2027.1-1.0-beta/commandsv2-cpp-2027.1-1.0-beta-linuxx86-64.zip",
        sha256 = "61136121de6399c057b221dac079dafe3567d24b1933660c9505a84f62fccfdf",
        build_file = "@bzlmodrio-allwpilib//private/cpp/commandsv2:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_commandsv2_commandsv2-cpp_osxuniversal",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/commandsv2/commandsv2-cpp/2027.1-1.0-beta/commandsv2-cpp-2027.1-1.0-beta-osxuniversal.zip",
        sha256 = "31fd6970b4cbe024778f5874f0c41802fbce5d4e01c2e40173f831c5185ec771",
        build_file = "@bzlmodrio-allwpilib//private/cpp/commandsv2:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libcommandsv2.dylib osx/universal/shared/libcommandsv2.dylib",
            "install_name_tool -change libdatalog.dylib @rpath/libdatalog.dylib osx/universal/shared/libcommandsv2.dylib",
            "install_name_tool -change libntcore.dylib @rpath/libntcore.dylib osx/universal/shared/libcommandsv2.dylib",
            "install_name_tool -change libtelemetry.dylib @rpath/libtelemetry.dylib osx/universal/shared/libcommandsv2.dylib",
            "install_name_tool -change libtunables.dylib @rpath/libtunables.dylib osx/universal/shared/libcommandsv2.dylib",
            "install_name_tool -change libwpiHal.dylib @rpath/libwpiHal.dylib osx/universal/shared/libcommandsv2.dylib",
            "install_name_tool -change libwpilibc.dylib @rpath/libwpilibc.dylib osx/universal/shared/libcommandsv2.dylib",
            "install_name_tool -change libwpimath.dylib @rpath/libwpimath.dylib osx/universal/shared/libcommandsv2.dylib",
            "install_name_tool -change libwpinet.dylib @rpath/libwpinet.dylib osx/universal/shared/libcommandsv2.dylib",
            "install_name_tool -change libwpiutil.dylib @rpath/libwpiutil.dylib osx/universal/shared/libcommandsv2.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_commandsv2_commandsv2-cpp_windowsx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/commandsv2/commandsv2-cpp/2027.1-1.0-beta/commandsv2-cpp-2027.1-1.0-beta-windowsx86-64.zip",
        sha256 = "70d59b2605d367fac6cdeb1a5bad5e333340790ea442abb424b883e2cf4793b9",
        build_file = "@bzlmodrio-allwpilib//private/cpp/commandsv2:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_commandsv2_commandsv2-cpp_windowsarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/commandsv2/commandsv2-cpp/2027.1-1.0-beta/commandsv2-cpp-2027.1-1.0-beta-windowsarm64.zip",
        sha256 = "51716065450f5936ee1a6e8a6a5fe73bf403575c1e3e5902370d3ae06128edaf",
        build_file = "@bzlmodrio-allwpilib//private/cpp/commandsv2:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_commandsv2_commandsv2-cpp_linuxarm64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/commandsv2/commandsv2-cpp/2027.1-1.0-beta/commandsv2-cpp-2027.1-1.0-beta-linuxarm64static.zip",
        sha256 = "7db59be0400eb2f5a27729dd8d94689487d87062257d2e0f56cab06e425c5881",
        build_file = "@bzlmodrio-allwpilib//private/cpp/commandsv2:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_commandsv2_commandsv2-cpp_linuxx86-64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/commandsv2/commandsv2-cpp/2027.1-1.0-beta/commandsv2-cpp-2027.1-1.0-beta-linuxx86-64static.zip",
        sha256 = "b34013606934d660dc48b4099a7a525a94a35d827978b1fa23662cc167b18923",
        build_file = "@bzlmodrio-allwpilib//private/cpp/commandsv2:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_commandsv2_commandsv2-cpp_osxuniversalstatic",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/commandsv2/commandsv2-cpp/2027.1-1.0-beta/commandsv2-cpp-2027.1-1.0-beta-osxuniversalstatic.zip",
        sha256 = "1151da8dd758bf1bcb0735a360daa4420237b283c0707c59cd6a73542b00e1ac",
        build_file = "@bzlmodrio-allwpilib//private/cpp/commandsv2:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_commandsv2_commandsv2-cpp_windowsx86-64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/commandsv2/commandsv2-cpp/2027.1-1.0-beta/commandsv2-cpp-2027.1-1.0-beta-windowsx86-64static.zip",
        sha256 = "db89cc2fde8cf8db0ea64bbd0178cac7243cc22791cd2585b95b2516222cea70",
        build_file = "@bzlmodrio-allwpilib//private/cpp/commandsv2:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_commandsv2_commandsv2-cpp_windowsarm64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/commandsv2/commandsv2-cpp/2027.1-1.0-beta/commandsv2-cpp-2027.1-1.0-beta-windowsarm64static.zip",
        sha256 = "0fcca91c26c9ade4231478c9b543acd2bdbc13dafd7583f40e1963cd2b359bf6",
        build_file = "@bzlmodrio-allwpilib//private/cpp/commandsv2:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_commandsv2_commandsv2-cpp_linuxarm64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/commandsv2/commandsv2-cpp/2027.1-1.0-beta/commandsv2-cpp-2027.1-1.0-beta-linuxarm64debug.zip",
        sha256 = "04f70c03dd9f7cdfdfe056545f9b7f26270372358875b5b83fbe01da2cb030d7",
        build_file = "@bzlmodrio-allwpilib//private/cpp/commandsv2:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_commandsv2_commandsv2-cpp_linuxx86-64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/commandsv2/commandsv2-cpp/2027.1-1.0-beta/commandsv2-cpp-2027.1-1.0-beta-linuxx86-64debug.zip",
        sha256 = "36157e8a2371c2ced8931f9c2a2d2e1225b7d9c7985ca84448c5634fcfb125a4",
        build_file = "@bzlmodrio-allwpilib//private/cpp/commandsv2:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_commandsv2_commandsv2-cpp_osxuniversaldebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/commandsv2/commandsv2-cpp/2027.1-1.0-beta/commandsv2-cpp-2027.1-1.0-beta-osxuniversaldebug.zip",
        sha256 = "45d9c9fb8f4b18b9c18b07f99e675662c1ceefa865ac3017ce5c2039590e0677",
        build_file = "@bzlmodrio-allwpilib//private/cpp/commandsv2:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libcommandsv2.dylib osx/universal/shared/libcommandsv2.dylib",
            "install_name_tool -change libdatalog.dylib @rpath/libdatalog.dylib osx/universal/shared/libcommandsv2.dylib",
            "install_name_tool -change libntcore.dylib @rpath/libntcore.dylib osx/universal/shared/libcommandsv2.dylib",
            "install_name_tool -change libtelemetry.dylib @rpath/libtelemetry.dylib osx/universal/shared/libcommandsv2.dylib",
            "install_name_tool -change libtunables.dylib @rpath/libtunables.dylib osx/universal/shared/libcommandsv2.dylib",
            "install_name_tool -change libwpiHal.dylib @rpath/libwpiHal.dylib osx/universal/shared/libcommandsv2.dylib",
            "install_name_tool -change libwpilibc.dylib @rpath/libwpilibc.dylib osx/universal/shared/libcommandsv2.dylib",
            "install_name_tool -change libwpimath.dylib @rpath/libwpimath.dylib osx/universal/shared/libcommandsv2.dylib",
            "install_name_tool -change libwpinet.dylib @rpath/libwpinet.dylib osx/universal/shared/libcommandsv2.dylib",
            "install_name_tool -change libwpiutil.dylib @rpath/libwpiutil.dylib osx/universal/shared/libcommandsv2.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_commandsv2_commandsv2-cpp_windowsx86-64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/commandsv2/commandsv2-cpp/2027.1-1.0-beta/commandsv2-cpp-2027.1-1.0-beta-windowsx86-64debug.zip",
        sha256 = "1a289bf002f007039def75fd70a92133bb37c281431396776643b3eb8d815ade",
        build_file = "@bzlmodrio-allwpilib//private/cpp/commandsv2:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_commandsv2_commandsv2-cpp_windowsarm64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/commandsv2/commandsv2-cpp/2027.1-1.0-beta/commandsv2-cpp-2027.1-1.0-beta-windowsarm64debug.zip",
        sha256 = "7722c75116d608ddbb54087037bb20e27cf33636f8e1b95e979d533c71c6ba33",
        build_file = "@bzlmodrio-allwpilib//private/cpp/commandsv2:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_commandsv2_commandsv2-cpp_linuxarm64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/commandsv2/commandsv2-cpp/2027.1-1.0-beta/commandsv2-cpp-2027.1-1.0-beta-linuxarm64staticdebug.zip",
        sha256 = "504e41eb93cd7f0cb7e552669ee022f47c995b2abc7311bdfcba1ca7e4b39578",
        build_file = "@bzlmodrio-allwpilib//private/cpp/commandsv2:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_commandsv2_commandsv2-cpp_linuxx86-64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/commandsv2/commandsv2-cpp/2027.1-1.0-beta/commandsv2-cpp-2027.1-1.0-beta-linuxx86-64staticdebug.zip",
        sha256 = "95f292d1c5396fc8cd041ac85d5a182342df183b9ea83ad020669c07c53a2c61",
        build_file = "@bzlmodrio-allwpilib//private/cpp/commandsv2:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_commandsv2_commandsv2-cpp_osxuniversalstaticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/commandsv2/commandsv2-cpp/2027.1-1.0-beta/commandsv2-cpp-2027.1-1.0-beta-osxuniversalstaticdebug.zip",
        sha256 = "1ffc70fa093f08cad31486b9767779de799c69b3e074275f4a31ea50460d1700",
        build_file = "@bzlmodrio-allwpilib//private/cpp/commandsv2:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_commandsv2_commandsv2-cpp_windowsx86-64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/commandsv2/commandsv2-cpp/2027.1-1.0-beta/commandsv2-cpp-2027.1-1.0-beta-windowsx86-64staticdebug.zip",
        sha256 = "125fb1ae9cbd1a4db5a2da55a1380988dba5abbe20871353e506c846a9c8eace",
        build_file = "@bzlmodrio-allwpilib//private/cpp/commandsv2:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_commandsv2_commandsv2-cpp_windowsarm64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/commandsv2/commandsv2-cpp/2027.1-1.0-beta/commandsv2-cpp-2027.1-1.0-beta-windowsarm64staticdebug.zip",
        sha256 = "254182cdafef2d6a07a40891bce5ca4c383bf6987be0e00d2758933616b79559",
        build_file = "@bzlmodrio-allwpilib//private/cpp/commandsv2:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_commandsv2_commandsv2-cpp_linuxsystemcore",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/commandsv2/commandsv2-cpp/2027.1-1.0-beta/commandsv2-cpp-2027.1-1.0-beta-linuxsystemcore.zip",
        sha256 = "9f73e95b953042f1bbafca9c2c3d934d8c813d06ec4cc53221631fd55b2a86fd",
        build_file = "@bzlmodrio-allwpilib//private/cpp/commandsv2:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_commandsv2_commandsv2-cpp_linuxsystemcorestatic",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/commandsv2/commandsv2-cpp/2027.1-1.0-beta/commandsv2-cpp-2027.1-1.0-beta-linuxsystemcorestatic.zip",
        sha256 = "7f460fb815f5e44540289a152ee76bdd0372a449ea1f898c42e65b312f7f25bc",
        build_file = "@bzlmodrio-allwpilib//private/cpp/commandsv2:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_commandsv2_commandsv2-cpp_linuxsystemcoredebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/commandsv2/commandsv2-cpp/2027.1-1.0-beta/commandsv2-cpp-2027.1-1.0-beta-linuxsystemcoredebug.zip",
        sha256 = "2dfad95948e607e9a7e18f51cd0889d9933752dad128d3bc9c7e9611b3499738",
        build_file = "@bzlmodrio-allwpilib//private/cpp/commandsv2:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_commandsv2_commandsv2-cpp_linuxsystemcorestaticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/commandsv2/commandsv2-cpp/2027.1-1.0-beta/commandsv2-cpp-2027.1-1.0-beta-linuxsystemcorestaticdebug.zip",
        sha256 = "e83a3b23887760fb444737cc8b964496f8dbda9be560b807c299088278cffb4e",
        build_file = "@bzlmodrio-allwpilib//private/cpp/commandsv2:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_romivendordep_romivendordep-cpp_headers",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/romiVendordep/romiVendordep-cpp/2027.1-1.0-beta/romiVendordep-cpp-2027.1-1.0-beta-headers.zip",
        sha256 = "24f3196e1944e029c5b0a7da3971044641a72deb024537105bb9f77a3f24f414",
        build_file_content = cc_library_headers,
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_romivendordep_romivendordep-cpp_sources",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/romiVendordep/romiVendordep-cpp/2027.1-1.0-beta/romiVendordep-cpp-2027.1-1.0-beta-sources.zip",
        sha256 = "0cf8053b14bd27a459d79437387ccb59d73d1fe6588bb6194c7577de214ce1c8",
        build_file_content = cc_library_sources,
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_romivendordep_romivendordep-cpp_linuxarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/romiVendordep/romiVendordep-cpp/2027.1-1.0-beta/romiVendordep-cpp-2027.1-1.0-beta-linuxarm64.zip",
        sha256 = "47851fa3bde0e7ff686975bebded07457a0009d3ec0fecd12517765275ad7aff",
        build_file = "@bzlmodrio-allwpilib//private/cpp/romiVendordep:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_romivendordep_romivendordep-cpp_linuxx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/romiVendordep/romiVendordep-cpp/2027.1-1.0-beta/romiVendordep-cpp-2027.1-1.0-beta-linuxx86-64.zip",
        sha256 = "eecb23b8d12f28ced7a9998bd1b2fba5921b73fed32a38dcc6468308924358b9",
        build_file = "@bzlmodrio-allwpilib//private/cpp/romiVendordep:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_romivendordep_romivendordep-cpp_osxuniversal",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/romiVendordep/romiVendordep-cpp/2027.1-1.0-beta/romiVendordep-cpp-2027.1-1.0-beta-osxuniversal.zip",
        sha256 = "876709f6e9c2071dafb1ef4bf3040697ffabe01a01f5e0e18d3aac2fc1b2a166",
        build_file = "@bzlmodrio-allwpilib//private/cpp/romiVendordep:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libromiVendordep.dylib osx/universal/shared/libromiVendordep.dylib",
            "install_name_tool -change libdatalog.dylib @rpath/libdatalog.dylib osx/universal/shared/libromiVendordep.dylib",
            "install_name_tool -change libntcore.dylib @rpath/libntcore.dylib osx/universal/shared/libromiVendordep.dylib",
            "install_name_tool -change libtelemetry.dylib @rpath/libtelemetry.dylib osx/universal/shared/libromiVendordep.dylib",
            "install_name_tool -change libtunables.dylib @rpath/libtunables.dylib osx/universal/shared/libromiVendordep.dylib",
            "install_name_tool -change libwpiHal.dylib @rpath/libwpiHal.dylib osx/universal/shared/libromiVendordep.dylib",
            "install_name_tool -change libwpilibc.dylib @rpath/libwpilibc.dylib osx/universal/shared/libromiVendordep.dylib",
            "install_name_tool -change libwpimath.dylib @rpath/libwpimath.dylib osx/universal/shared/libromiVendordep.dylib",
            "install_name_tool -change libwpinet.dylib @rpath/libwpinet.dylib osx/universal/shared/libromiVendordep.dylib",
            "install_name_tool -change libwpiutil.dylib @rpath/libwpiutil.dylib osx/universal/shared/libromiVendordep.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_romivendordep_romivendordep-cpp_windowsx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/romiVendordep/romiVendordep-cpp/2027.1-1.0-beta/romiVendordep-cpp-2027.1-1.0-beta-windowsx86-64.zip",
        sha256 = "8137e6bb83c142a6d1e5e9a1552b2e0ac8e774f0ea194cc30f71499ba5a6832f",
        build_file = "@bzlmodrio-allwpilib//private/cpp/romiVendordep:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_romivendordep_romivendordep-cpp_windowsarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/romiVendordep/romiVendordep-cpp/2027.1-1.0-beta/romiVendordep-cpp-2027.1-1.0-beta-windowsarm64.zip",
        sha256 = "5f8d8e6ebafc0d353b53a864d107394d3bfa9343b63e5267d1d5c388371fc8c5",
        build_file = "@bzlmodrio-allwpilib//private/cpp/romiVendordep:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_romivendordep_romivendordep-cpp_linuxarm64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/romiVendordep/romiVendordep-cpp/2027.1-1.0-beta/romiVendordep-cpp-2027.1-1.0-beta-linuxarm64static.zip",
        sha256 = "6a3711f82ea37d276ebba87fa8f5138d2cfd7a04b1cfffb053c0efe373559421",
        build_file = "@bzlmodrio-allwpilib//private/cpp/romiVendordep:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_romivendordep_romivendordep-cpp_linuxx86-64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/romiVendordep/romiVendordep-cpp/2027.1-1.0-beta/romiVendordep-cpp-2027.1-1.0-beta-linuxx86-64static.zip",
        sha256 = "22f57445f29a79fd948c4561ec096ada8b477dfd9e80e3b8eeaf691854f7f5cd",
        build_file = "@bzlmodrio-allwpilib//private/cpp/romiVendordep:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_romivendordep_romivendordep-cpp_osxuniversalstatic",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/romiVendordep/romiVendordep-cpp/2027.1-1.0-beta/romiVendordep-cpp-2027.1-1.0-beta-osxuniversalstatic.zip",
        sha256 = "352c7bc5ffea300f6cdbdf187da2a4c58df104af8d652552cf08f3df8d7b8fc7",
        build_file = "@bzlmodrio-allwpilib//private/cpp/romiVendordep:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_romivendordep_romivendordep-cpp_windowsx86-64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/romiVendordep/romiVendordep-cpp/2027.1-1.0-beta/romiVendordep-cpp-2027.1-1.0-beta-windowsx86-64static.zip",
        sha256 = "6279f45ab0807d9b15e3454cc7ab648d9fb1c201bac0f95e71ea1b0d9e779757",
        build_file = "@bzlmodrio-allwpilib//private/cpp/romiVendordep:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_romivendordep_romivendordep-cpp_windowsarm64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/romiVendordep/romiVendordep-cpp/2027.1-1.0-beta/romiVendordep-cpp-2027.1-1.0-beta-windowsarm64static.zip",
        sha256 = "f17d74ff4455f79f435b77242781a87b26672f2ba33f15ff14c494dcb989f617",
        build_file = "@bzlmodrio-allwpilib//private/cpp/romiVendordep:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_romivendordep_romivendordep-cpp_linuxarm64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/romiVendordep/romiVendordep-cpp/2027.1-1.0-beta/romiVendordep-cpp-2027.1-1.0-beta-linuxarm64debug.zip",
        sha256 = "54514203b493325a25b61019bb01c6745e31f72b363a6345e896608bc712cb20",
        build_file = "@bzlmodrio-allwpilib//private/cpp/romiVendordep:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_romivendordep_romivendordep-cpp_linuxx86-64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/romiVendordep/romiVendordep-cpp/2027.1-1.0-beta/romiVendordep-cpp-2027.1-1.0-beta-linuxx86-64debug.zip",
        sha256 = "bfc869ef8fae0eff2feb3b857da27d1ff61fa61bee9306ee231689ae1dd1b83a",
        build_file = "@bzlmodrio-allwpilib//private/cpp/romiVendordep:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_romivendordep_romivendordep-cpp_osxuniversaldebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/romiVendordep/romiVendordep-cpp/2027.1-1.0-beta/romiVendordep-cpp-2027.1-1.0-beta-osxuniversaldebug.zip",
        sha256 = "78c17806203e793f9d52cff2d8c834ec96b8dc0638430f1a235ea592a79907f7",
        build_file = "@bzlmodrio-allwpilib//private/cpp/romiVendordep:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libromiVendordep.dylib osx/universal/shared/libromiVendordep.dylib",
            "install_name_tool -change libdatalog.dylib @rpath/libdatalog.dylib osx/universal/shared/libromiVendordep.dylib",
            "install_name_tool -change libntcore.dylib @rpath/libntcore.dylib osx/universal/shared/libromiVendordep.dylib",
            "install_name_tool -change libtelemetry.dylib @rpath/libtelemetry.dylib osx/universal/shared/libromiVendordep.dylib",
            "install_name_tool -change libtunables.dylib @rpath/libtunables.dylib osx/universal/shared/libromiVendordep.dylib",
            "install_name_tool -change libwpiHal.dylib @rpath/libwpiHal.dylib osx/universal/shared/libromiVendordep.dylib",
            "install_name_tool -change libwpilibc.dylib @rpath/libwpilibc.dylib osx/universal/shared/libromiVendordep.dylib",
            "install_name_tool -change libwpimath.dylib @rpath/libwpimath.dylib osx/universal/shared/libromiVendordep.dylib",
            "install_name_tool -change libwpinet.dylib @rpath/libwpinet.dylib osx/universal/shared/libromiVendordep.dylib",
            "install_name_tool -change libwpiutil.dylib @rpath/libwpiutil.dylib osx/universal/shared/libromiVendordep.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_romivendordep_romivendordep-cpp_windowsx86-64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/romiVendordep/romiVendordep-cpp/2027.1-1.0-beta/romiVendordep-cpp-2027.1-1.0-beta-windowsx86-64debug.zip",
        sha256 = "678f4f9f9bf2d0360cbdc8d583fe1eb18ac494b26cdc6602535ff39806b8ff96",
        build_file = "@bzlmodrio-allwpilib//private/cpp/romiVendordep:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_romivendordep_romivendordep-cpp_windowsarm64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/romiVendordep/romiVendordep-cpp/2027.1-1.0-beta/romiVendordep-cpp-2027.1-1.0-beta-windowsarm64debug.zip",
        sha256 = "447ededc72a19e664ed31ea7f40841c33c0ddc7e148616de8e039afbb62881f2",
        build_file = "@bzlmodrio-allwpilib//private/cpp/romiVendordep:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_romivendordep_romivendordep-cpp_linuxarm64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/romiVendordep/romiVendordep-cpp/2027.1-1.0-beta/romiVendordep-cpp-2027.1-1.0-beta-linuxarm64staticdebug.zip",
        sha256 = "e7f7a81e892751ec86cece1c6c5c3c38604130d9ec64174f9430782484c99575",
        build_file = "@bzlmodrio-allwpilib//private/cpp/romiVendordep:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_romivendordep_romivendordep-cpp_linuxx86-64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/romiVendordep/romiVendordep-cpp/2027.1-1.0-beta/romiVendordep-cpp-2027.1-1.0-beta-linuxx86-64staticdebug.zip",
        sha256 = "9e69cf98b355d23894beae6757a6f81c6278c683b34f6c4120c4c67e918c39a3",
        build_file = "@bzlmodrio-allwpilib//private/cpp/romiVendordep:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_romivendordep_romivendordep-cpp_osxuniversalstaticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/romiVendordep/romiVendordep-cpp/2027.1-1.0-beta/romiVendordep-cpp-2027.1-1.0-beta-osxuniversalstaticdebug.zip",
        sha256 = "ff4ee87847208345fd509d669d80e08a54661d0be4b057a3df74a29e2eee9a4a",
        build_file = "@bzlmodrio-allwpilib//private/cpp/romiVendordep:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_romivendordep_romivendordep-cpp_windowsx86-64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/romiVendordep/romiVendordep-cpp/2027.1-1.0-beta/romiVendordep-cpp-2027.1-1.0-beta-windowsx86-64staticdebug.zip",
        sha256 = "0eb6881c4775d81df379f4f300f0ee948ff565d5c8ca951bba596e267bbefff6",
        build_file = "@bzlmodrio-allwpilib//private/cpp/romiVendordep:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_romivendordep_romivendordep-cpp_windowsarm64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/romiVendordep/romiVendordep-cpp/2027.1-1.0-beta/romiVendordep-cpp-2027.1-1.0-beta-windowsarm64staticdebug.zip",
        sha256 = "eb457253a37341ee0da3eef805d2a96287ea4193b7aceba80d368bd03b82e2b8",
        build_file = "@bzlmodrio-allwpilib//private/cpp/romiVendordep:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_romivendordep_romivendordep-cpp_linuxsystemcore",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/romiVendordep/romiVendordep-cpp/2027.1-1.0-beta/romiVendordep-cpp-2027.1-1.0-beta-linuxsystemcore.zip",
        sha256 = "c38320e32a6c687b6c4eec524d92a05f1ef86953d10306578de1bb86e1925134",
        build_file = "@bzlmodrio-allwpilib//private/cpp/romiVendordep:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_romivendordep_romivendordep-cpp_linuxsystemcorestatic",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/romiVendordep/romiVendordep-cpp/2027.1-1.0-beta/romiVendordep-cpp-2027.1-1.0-beta-linuxsystemcorestatic.zip",
        sha256 = "b96b92732da4f441bd19de66b072374fabdf55e7aea1b447be40c1767de51748",
        build_file = "@bzlmodrio-allwpilib//private/cpp/romiVendordep:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_romivendordep_romivendordep-cpp_linuxsystemcoredebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/romiVendordep/romiVendordep-cpp/2027.1-1.0-beta/romiVendordep-cpp-2027.1-1.0-beta-linuxsystemcoredebug.zip",
        sha256 = "1344af58825950c60df8e0d5f589228055054cba970857922743830d91922653",
        build_file = "@bzlmodrio-allwpilib//private/cpp/romiVendordep:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_romivendordep_romivendordep-cpp_linuxsystemcorestaticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/romiVendordep/romiVendordep-cpp/2027.1-1.0-beta/romiVendordep-cpp-2027.1-1.0-beta-linuxsystemcorestaticdebug.zip",
        sha256 = "65c5cea0b5a2a80b0e7fc3975874f48708e7ea79a936265564bc1b0cd4cf17c3",
        build_file = "@bzlmodrio-allwpilib//private/cpp/romiVendordep:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_xrpvendordep_xrpvendordep-cpp_headers",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/xrpVendordep/xrpVendordep-cpp/2027.1-1.0-beta/xrpVendordep-cpp-2027.1-1.0-beta-headers.zip",
        sha256 = "90e350aa5f7cf041216763eed1918a4961f1f68aac68fab5e907fc15ee0ccd27",
        build_file_content = cc_library_headers,
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_xrpvendordep_xrpvendordep-cpp_sources",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/xrpVendordep/xrpVendordep-cpp/2027.1-1.0-beta/xrpVendordep-cpp-2027.1-1.0-beta-sources.zip",
        sha256 = "15784dcdeefa237637298e304ad8ca0228e103a63c5c629bf4b41aba9c9c3413",
        build_file_content = cc_library_sources,
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_xrpvendordep_xrpvendordep-cpp_linuxarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/xrpVendordep/xrpVendordep-cpp/2027.1-1.0-beta/xrpVendordep-cpp-2027.1-1.0-beta-linuxarm64.zip",
        sha256 = "a4ba26c2e374ed795f66390f039d498196a58be19b43d00480ac762996be4423",
        build_file = "@bzlmodrio-allwpilib//private/cpp/xrpVendordep:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_xrpvendordep_xrpvendordep-cpp_linuxx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/xrpVendordep/xrpVendordep-cpp/2027.1-1.0-beta/xrpVendordep-cpp-2027.1-1.0-beta-linuxx86-64.zip",
        sha256 = "9b9deffa18bec9152967b0e36d29caa58fe7892908a47e2d33e1d2e82da71b40",
        build_file = "@bzlmodrio-allwpilib//private/cpp/xrpVendordep:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_xrpvendordep_xrpvendordep-cpp_osxuniversal",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/xrpVendordep/xrpVendordep-cpp/2027.1-1.0-beta/xrpVendordep-cpp-2027.1-1.0-beta-osxuniversal.zip",
        sha256 = "8d92f495c33579f215925116bebc3b1df67bde4768e17ebc7dad9e2f52c6a3a1",
        build_file = "@bzlmodrio-allwpilib//private/cpp/xrpVendordep:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libxrpVendordep.dylib osx/universal/shared/libxrpVendordep.dylib",
            "install_name_tool -change libdatalog.dylib @rpath/libdatalog.dylib osx/universal/shared/libxrpVendordep.dylib",
            "install_name_tool -change libntcore.dylib @rpath/libntcore.dylib osx/universal/shared/libxrpVendordep.dylib",
            "install_name_tool -change libtelemetry.dylib @rpath/libtelemetry.dylib osx/universal/shared/libxrpVendordep.dylib",
            "install_name_tool -change libtunables.dylib @rpath/libtunables.dylib osx/universal/shared/libxrpVendordep.dylib",
            "install_name_tool -change libwpiHal.dylib @rpath/libwpiHal.dylib osx/universal/shared/libxrpVendordep.dylib",
            "install_name_tool -change libwpilibc.dylib @rpath/libwpilibc.dylib osx/universal/shared/libxrpVendordep.dylib",
            "install_name_tool -change libwpimath.dylib @rpath/libwpimath.dylib osx/universal/shared/libxrpVendordep.dylib",
            "install_name_tool -change libwpinet.dylib @rpath/libwpinet.dylib osx/universal/shared/libxrpVendordep.dylib",
            "install_name_tool -change libwpiutil.dylib @rpath/libwpiutil.dylib osx/universal/shared/libxrpVendordep.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_xrpvendordep_xrpvendordep-cpp_windowsx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/xrpVendordep/xrpVendordep-cpp/2027.1-1.0-beta/xrpVendordep-cpp-2027.1-1.0-beta-windowsx86-64.zip",
        sha256 = "fc9a6a99d5e83b9068bfdf16013752ed99fba91ee1ce4d77e128e4fa6867f8ca",
        build_file = "@bzlmodrio-allwpilib//private/cpp/xrpVendordep:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_xrpvendordep_xrpvendordep-cpp_windowsarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/xrpVendordep/xrpVendordep-cpp/2027.1-1.0-beta/xrpVendordep-cpp-2027.1-1.0-beta-windowsarm64.zip",
        sha256 = "a06c8cb6ae3f4d808ce8a175add500f22ed609713bb1ff9c9e0289be15b9dafd",
        build_file = "@bzlmodrio-allwpilib//private/cpp/xrpVendordep:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_xrpvendordep_xrpvendordep-cpp_linuxarm64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/xrpVendordep/xrpVendordep-cpp/2027.1-1.0-beta/xrpVendordep-cpp-2027.1-1.0-beta-linuxarm64static.zip",
        sha256 = "e6ae1d08bdd026dfe7c7a39bbcb02c0071b4366929c2847ce1f501a0b54ff77f",
        build_file = "@bzlmodrio-allwpilib//private/cpp/xrpVendordep:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_xrpvendordep_xrpvendordep-cpp_linuxx86-64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/xrpVendordep/xrpVendordep-cpp/2027.1-1.0-beta/xrpVendordep-cpp-2027.1-1.0-beta-linuxx86-64static.zip",
        sha256 = "eeda5de6567165cf0c1ea5e9f6ab42c62f71346bb5db8ba8e17ab9294ecc94fe",
        build_file = "@bzlmodrio-allwpilib//private/cpp/xrpVendordep:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_xrpvendordep_xrpvendordep-cpp_osxuniversalstatic",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/xrpVendordep/xrpVendordep-cpp/2027.1-1.0-beta/xrpVendordep-cpp-2027.1-1.0-beta-osxuniversalstatic.zip",
        sha256 = "722211817045306405810901283aefe40845612e72ff16e80df2b70b08a176e3",
        build_file = "@bzlmodrio-allwpilib//private/cpp/xrpVendordep:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_xrpvendordep_xrpvendordep-cpp_windowsx86-64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/xrpVendordep/xrpVendordep-cpp/2027.1-1.0-beta/xrpVendordep-cpp-2027.1-1.0-beta-windowsx86-64static.zip",
        sha256 = "a9386ceb049552c9badc0b699d695a9071880fc25fcee65b55068c66fc8f5aa4",
        build_file = "@bzlmodrio-allwpilib//private/cpp/xrpVendordep:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_xrpvendordep_xrpvendordep-cpp_windowsarm64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/xrpVendordep/xrpVendordep-cpp/2027.1-1.0-beta/xrpVendordep-cpp-2027.1-1.0-beta-windowsarm64static.zip",
        sha256 = "d321ee350528b53127e453ad29212867692b3a327704b67596e892861ade8a71",
        build_file = "@bzlmodrio-allwpilib//private/cpp/xrpVendordep:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_xrpvendordep_xrpvendordep-cpp_linuxarm64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/xrpVendordep/xrpVendordep-cpp/2027.1-1.0-beta/xrpVendordep-cpp-2027.1-1.0-beta-linuxarm64debug.zip",
        sha256 = "c3cf3ba43d8d3d3eed2176e380a084a8c728538b7fc05ea95ec345b5db352295",
        build_file = "@bzlmodrio-allwpilib//private/cpp/xrpVendordep:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_xrpvendordep_xrpvendordep-cpp_linuxx86-64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/xrpVendordep/xrpVendordep-cpp/2027.1-1.0-beta/xrpVendordep-cpp-2027.1-1.0-beta-linuxx86-64debug.zip",
        sha256 = "3a5171121077eaa0bb0361050d821076c9344d67db981ced991f74892d31f2df",
        build_file = "@bzlmodrio-allwpilib//private/cpp/xrpVendordep:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_xrpvendordep_xrpvendordep-cpp_osxuniversaldebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/xrpVendordep/xrpVendordep-cpp/2027.1-1.0-beta/xrpVendordep-cpp-2027.1-1.0-beta-osxuniversaldebug.zip",
        sha256 = "0ec99dd635c2c54b36c72979716a3c2afe0384b22869027e61d169d44d3e7731",
        build_file = "@bzlmodrio-allwpilib//private/cpp/xrpVendordep:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libxrpVendordep.dylib osx/universal/shared/libxrpVendordep.dylib",
            "install_name_tool -change libdatalog.dylib @rpath/libdatalog.dylib osx/universal/shared/libxrpVendordep.dylib",
            "install_name_tool -change libntcore.dylib @rpath/libntcore.dylib osx/universal/shared/libxrpVendordep.dylib",
            "install_name_tool -change libtelemetry.dylib @rpath/libtelemetry.dylib osx/universal/shared/libxrpVendordep.dylib",
            "install_name_tool -change libtunables.dylib @rpath/libtunables.dylib osx/universal/shared/libxrpVendordep.dylib",
            "install_name_tool -change libwpiHal.dylib @rpath/libwpiHal.dylib osx/universal/shared/libxrpVendordep.dylib",
            "install_name_tool -change libwpilibc.dylib @rpath/libwpilibc.dylib osx/universal/shared/libxrpVendordep.dylib",
            "install_name_tool -change libwpimath.dylib @rpath/libwpimath.dylib osx/universal/shared/libxrpVendordep.dylib",
            "install_name_tool -change libwpinet.dylib @rpath/libwpinet.dylib osx/universal/shared/libxrpVendordep.dylib",
            "install_name_tool -change libwpiutil.dylib @rpath/libwpiutil.dylib osx/universal/shared/libxrpVendordep.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_xrpvendordep_xrpvendordep-cpp_windowsx86-64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/xrpVendordep/xrpVendordep-cpp/2027.1-1.0-beta/xrpVendordep-cpp-2027.1-1.0-beta-windowsx86-64debug.zip",
        sha256 = "4a59e89aee6083daf8158155b07e2bff68c6a224d3d85738bf835ba562bc3987",
        build_file = "@bzlmodrio-allwpilib//private/cpp/xrpVendordep:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_xrpvendordep_xrpvendordep-cpp_windowsarm64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/xrpVendordep/xrpVendordep-cpp/2027.1-1.0-beta/xrpVendordep-cpp-2027.1-1.0-beta-windowsarm64debug.zip",
        sha256 = "8a8314fa23b5202273cc2f95e1f1fbdfd3aa378b8bd2a25d3971933ec1a66b2b",
        build_file = "@bzlmodrio-allwpilib//private/cpp/xrpVendordep:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_xrpvendordep_xrpvendordep-cpp_linuxarm64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/xrpVendordep/xrpVendordep-cpp/2027.1-1.0-beta/xrpVendordep-cpp-2027.1-1.0-beta-linuxarm64staticdebug.zip",
        sha256 = "6138e15e7da3750c1e11b2cb923835ec82af996abe855a13653c01863668ec11",
        build_file = "@bzlmodrio-allwpilib//private/cpp/xrpVendordep:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_xrpvendordep_xrpvendordep-cpp_linuxx86-64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/xrpVendordep/xrpVendordep-cpp/2027.1-1.0-beta/xrpVendordep-cpp-2027.1-1.0-beta-linuxx86-64staticdebug.zip",
        sha256 = "1bd0f1fda3b0148e33ed909d42390a4c4b979fef24f90fc310c527c36e29b995",
        build_file = "@bzlmodrio-allwpilib//private/cpp/xrpVendordep:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_xrpvendordep_xrpvendordep-cpp_osxuniversalstaticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/xrpVendordep/xrpVendordep-cpp/2027.1-1.0-beta/xrpVendordep-cpp-2027.1-1.0-beta-osxuniversalstaticdebug.zip",
        sha256 = "2c974139c0ecccb651819b6af9e9cb39bc859c7a1fff12ad77ef4937207821f6",
        build_file = "@bzlmodrio-allwpilib//private/cpp/xrpVendordep:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_xrpvendordep_xrpvendordep-cpp_windowsx86-64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/xrpVendordep/xrpVendordep-cpp/2027.1-1.0-beta/xrpVendordep-cpp-2027.1-1.0-beta-windowsx86-64staticdebug.zip",
        sha256 = "280a7d37685eba08d7bdce6e51a017a94d90b3d1bc9c7be3a2510dcb14f4f21d",
        build_file = "@bzlmodrio-allwpilib//private/cpp/xrpVendordep:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_xrpvendordep_xrpvendordep-cpp_windowsarm64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/xrpVendordep/xrpVendordep-cpp/2027.1-1.0-beta/xrpVendordep-cpp-2027.1-1.0-beta-windowsarm64staticdebug.zip",
        sha256 = "b001c8cdf06b617000d8403fdc730f5964ac099bb9e5caaf7f4487b9dcb15562",
        build_file = "@bzlmodrio-allwpilib//private/cpp/xrpVendordep:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_xrpvendordep_xrpvendordep-cpp_linuxsystemcore",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/xrpVendordep/xrpVendordep-cpp/2027.1-1.0-beta/xrpVendordep-cpp-2027.1-1.0-beta-linuxsystemcore.zip",
        sha256 = "3d32eb93f0d2af211205258b1a3a112d77a2fdcd3962bb34c42513d6810fb6c3",
        build_file = "@bzlmodrio-allwpilib//private/cpp/xrpVendordep:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_xrpvendordep_xrpvendordep-cpp_linuxsystemcorestatic",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/xrpVendordep/xrpVendordep-cpp/2027.1-1.0-beta/xrpVendordep-cpp-2027.1-1.0-beta-linuxsystemcorestatic.zip",
        sha256 = "9f63e5cad5860de4818548a74c0f6cc9b1efcdf2d4f905fd995b7ad36efd6a57",
        build_file = "@bzlmodrio-allwpilib//private/cpp/xrpVendordep:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_xrpvendordep_xrpvendordep-cpp_linuxsystemcoredebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/xrpVendordep/xrpVendordep-cpp/2027.1-1.0-beta/xrpVendordep-cpp-2027.1-1.0-beta-linuxsystemcoredebug.zip",
        sha256 = "22b52e1340c5492e831d9c769bfe2889e4b45112824c9ebfe4b11404aa9c38f0",
        build_file = "@bzlmodrio-allwpilib//private/cpp/xrpVendordep:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_xrpvendordep_xrpvendordep-cpp_linuxsystemcorestaticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/xrpVendordep/xrpVendordep-cpp/2027.1-1.0-beta/xrpVendordep-cpp-2027.1-1.0-beta-linuxsystemcorestaticdebug.zip",
        sha256 = "b7c475e51a92fef9e5bb931fa21c67c825e8997bbb522b912c20ce83f25bdf3b",
        build_file = "@bzlmodrio-allwpilib//private/cpp/xrpVendordep:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ds_socket_headers",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ds_socket/2027.1-1.0-beta/halsim_ds_socket-2027.1-1.0-beta-headers.zip",
        sha256 = "c8165e0cbcaf099f2c729dee3965c0700244e8d79a9bbcf023b8f0d491ffa79d",
        build_file_content = cc_library_headers,
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ds_socket_sources",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ds_socket/2027.1-1.0-beta/halsim_ds_socket-2027.1-1.0-beta-sources.zip",
        sha256 = "e737410dedcce51f34f445c0183d90c2e84581eb4e6de62faa57a4ad6a88151e",
        build_file_content = cc_library_sources,
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ds_socket_linuxarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ds_socket/2027.1-1.0-beta/halsim_ds_socket-2027.1-1.0-beta-linuxarm64.zip",
        sha256 = "a8a748c384750a6edb0ae0858e1d8b1159bfbb1d7f7d928b942137c45553ddd0",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ds_socket:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ds_socket_linuxx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ds_socket/2027.1-1.0-beta/halsim_ds_socket-2027.1-1.0-beta-linuxx86-64.zip",
        sha256 = "b33aec6d4e07368202f561119947d2976a90fa6d4889e15bc29f794767e26c22",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ds_socket:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ds_socket_osxuniversal",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ds_socket/2027.1-1.0-beta/halsim_ds_socket-2027.1-1.0-beta-osxuniversal.zip",
        sha256 = "7f347a439ca0bb04f9606c12885e054eb363b97bd74bc94b4f028ddab5ab1d56",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ds_socket:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libhalsim_ds_socket.dylib osx/universal/shared/libhalsim_ds_socket.dylib",
            "install_name_tool -change libdatalog.dylib @rpath/libdatalog.dylib osx/universal/shared/libhalsim_ds_socket.dylib",
            "install_name_tool -change libmrclib.dylib @rpath/libmrclib.dylib osx/universal/shared/libhalsim_ds_socket.dylib",
            "install_name_tool -change libntcore.dylib @rpath/libntcore.dylib osx/universal/shared/libhalsim_ds_socket.dylib",
            "install_name_tool -change libwpiHal.dylib @rpath/libwpiHal.dylib osx/universal/shared/libhalsim_ds_socket.dylib",
            "install_name_tool -change libwpinet.dylib @rpath/libwpinet.dylib osx/universal/shared/libhalsim_ds_socket.dylib",
            "install_name_tool -change libwpiutil.dylib @rpath/libwpiutil.dylib osx/universal/shared/libhalsim_ds_socket.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ds_socket_windowsx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ds_socket/2027.1-1.0-beta/halsim_ds_socket-2027.1-1.0-beta-windowsx86-64.zip",
        sha256 = "bdde80a9f4e2dc6c825a7afee2192ebbd3de0db13689a0c247bbe13a0eb71e74",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ds_socket:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ds_socket_windowsarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ds_socket/2027.1-1.0-beta/halsim_ds_socket-2027.1-1.0-beta-windowsarm64.zip",
        sha256 = "ac699aa843c4930704b2fab70bacafca2f0f9f6145c1209d19b441e77ddd166a",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ds_socket:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ds_socket_linuxarm64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ds_socket/2027.1-1.0-beta/halsim_ds_socket-2027.1-1.0-beta-linuxarm64static.zip",
        sha256 = "895e1814cc0e4c69d13c6ed571b4713af4bc1527b552f4aadfa6910392efc7a6",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ds_socket:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ds_socket_linuxx86-64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ds_socket/2027.1-1.0-beta/halsim_ds_socket-2027.1-1.0-beta-linuxx86-64static.zip",
        sha256 = "23c5a9b7fa42f8a826bf48913fc0c078c6d271a16b05524f7f9cde34b4310c19",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ds_socket:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ds_socket_osxuniversalstatic",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ds_socket/2027.1-1.0-beta/halsim_ds_socket-2027.1-1.0-beta-osxuniversalstatic.zip",
        sha256 = "40271302437198b8888623f5fb4a8c9deb35db32c8485f7b56d0d30340617f7e",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ds_socket:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ds_socket_windowsx86-64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ds_socket/2027.1-1.0-beta/halsim_ds_socket-2027.1-1.0-beta-windowsx86-64static.zip",
        sha256 = "7b17ebeeedd1b15b0e5ff8df66592e3c221eb7426846b87f77d297404e96be38",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ds_socket:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ds_socket_windowsarm64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ds_socket/2027.1-1.0-beta/halsim_ds_socket-2027.1-1.0-beta-windowsarm64static.zip",
        sha256 = "8740607bd8e5e0e4a561a2565561e1f3825fa2f7913d68d5a238fd38b883d3c0",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ds_socket:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ds_socket_linuxarm64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ds_socket/2027.1-1.0-beta/halsim_ds_socket-2027.1-1.0-beta-linuxarm64debug.zip",
        sha256 = "8aa97477d89f3756d8f90680ca2ed23fd0f2a17491975e46cc7829a242df2d25",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ds_socket:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ds_socket_linuxx86-64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ds_socket/2027.1-1.0-beta/halsim_ds_socket-2027.1-1.0-beta-linuxx86-64debug.zip",
        sha256 = "816804ef11a5c55515288faf11995c8d4e86c290a714caaa475464a49d4c6432",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ds_socket:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ds_socket_osxuniversaldebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ds_socket/2027.1-1.0-beta/halsim_ds_socket-2027.1-1.0-beta-osxuniversaldebug.zip",
        sha256 = "380f623852512ff32e8f2cdcb1757d8f7310e28012e759e1f734844c972c46f4",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ds_socket:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libhalsim_ds_socket.dylib osx/universal/shared/libhalsim_ds_socket.dylib",
            "install_name_tool -change libdatalog.dylib @rpath/libdatalog.dylib osx/universal/shared/libhalsim_ds_socket.dylib",
            "install_name_tool -change libmrclib.dylib @rpath/libmrclib.dylib osx/universal/shared/libhalsim_ds_socket.dylib",
            "install_name_tool -change libntcore.dylib @rpath/libntcore.dylib osx/universal/shared/libhalsim_ds_socket.dylib",
            "install_name_tool -change libwpiHal.dylib @rpath/libwpiHal.dylib osx/universal/shared/libhalsim_ds_socket.dylib",
            "install_name_tool -change libwpinet.dylib @rpath/libwpinet.dylib osx/universal/shared/libhalsim_ds_socket.dylib",
            "install_name_tool -change libwpiutil.dylib @rpath/libwpiutil.dylib osx/universal/shared/libhalsim_ds_socket.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ds_socket_windowsx86-64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ds_socket/2027.1-1.0-beta/halsim_ds_socket-2027.1-1.0-beta-windowsx86-64debug.zip",
        sha256 = "feaa3d2a6c07c4eb11ef0f5413acb18e83209c3b085073b52c51fd13cd15b1fc",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ds_socket:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ds_socket_windowsarm64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ds_socket/2027.1-1.0-beta/halsim_ds_socket-2027.1-1.0-beta-windowsarm64debug.zip",
        sha256 = "e0dd6e9814e6970c94759203b897a39b9d349b3bfe6df284bb6e8ce6210bb933",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ds_socket:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ds_socket_linuxarm64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ds_socket/2027.1-1.0-beta/halsim_ds_socket-2027.1-1.0-beta-linuxarm64staticdebug.zip",
        sha256 = "460756d08a9fb2e991f00b9addac73849f293135e596308551ed35c99660312f",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ds_socket:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ds_socket_linuxx86-64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ds_socket/2027.1-1.0-beta/halsim_ds_socket-2027.1-1.0-beta-linuxx86-64staticdebug.zip",
        sha256 = "c6c06ad3a870f7dc51f17a8eb026e4e94a0ac79864a3709e2fbe28d0c3f2ed5a",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ds_socket:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ds_socket_osxuniversalstaticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ds_socket/2027.1-1.0-beta/halsim_ds_socket-2027.1-1.0-beta-osxuniversalstaticdebug.zip",
        sha256 = "1ce2846128d768f041e57e2231a345f15c210b703fc20147e45f6eae9a29ee53",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ds_socket:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ds_socket_windowsx86-64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ds_socket/2027.1-1.0-beta/halsim_ds_socket-2027.1-1.0-beta-windowsx86-64staticdebug.zip",
        sha256 = "85373f5a570b2481113c6e40c6576f0c18470e27294c0dcd51f3e4627306d2a2",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ds_socket:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ds_socket_windowsarm64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ds_socket/2027.1-1.0-beta/halsim_ds_socket-2027.1-1.0-beta-windowsarm64staticdebug.zip",
        sha256 = "1ce68f2206bd90f6a0e4e29679bf4dfac8de7ebcaf0762049428f799b3438344",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ds_socket:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_gui_headers",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_gui/2027.1-1.0-beta/halsim_gui-2027.1-1.0-beta-headers.zip",
        sha256 = "36c9b451271b47088ad9dc290f36a2ff270a22a7d9800ee46a02862adee584dc",
        build_file_content = cc_library_headers,
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_gui_sources",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_gui/2027.1-1.0-beta/halsim_gui-2027.1-1.0-beta-sources.zip",
        sha256 = "fd3b4dd0c133a2d9edbe6bc3faa0d8b0ba8d8ccff2364a8c772517e4f157dc34",
        build_file_content = cc_library_sources,
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_gui_linuxarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_gui/2027.1-1.0-beta/halsim_gui-2027.1-1.0-beta-linuxarm64.zip",
        sha256 = "73d825b2d6f78603fe4296bb9cd94a3023cd488b28aa0c5419ace37a293f62ec",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_gui:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_gui_linuxx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_gui/2027.1-1.0-beta/halsim_gui-2027.1-1.0-beta-linuxx86-64.zip",
        sha256 = "616ba6b5ddb1b8ed013b9de6d0e5a2b3b74aebd2e810190e91722986ad4a5666",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_gui:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_gui_osxuniversal",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_gui/2027.1-1.0-beta/halsim_gui-2027.1-1.0-beta-osxuniversal.zip",
        sha256 = "dcc158a76807d553b4eff856a445a163aceb2d32a69bd615c9c948fc7bac0383",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_gui:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libhalsim_gui.dylib osx/universal/shared/libhalsim_gui.dylib",
            "install_name_tool -change libdatalog.dylib @rpath/libdatalog.dylib osx/universal/shared/libhalsim_gui.dylib",
            "install_name_tool -change libntcore.dylib @rpath/libntcore.dylib osx/universal/shared/libhalsim_gui.dylib",
            "install_name_tool -change libtelemetry.dylib @rpath/libtelemetry.dylib osx/universal/shared/libhalsim_gui.dylib",
            "install_name_tool -change libtunables.dylib @rpath/libtunables.dylib osx/universal/shared/libhalsim_gui.dylib",
            "install_name_tool -change libwpiHal.dylib @rpath/libwpiHal.dylib osx/universal/shared/libhalsim_gui.dylib",
            "install_name_tool -change libwpimath.dylib @rpath/libwpimath.dylib osx/universal/shared/libhalsim_gui.dylib",
            "install_name_tool -change libwpinet.dylib @rpath/libwpinet.dylib osx/universal/shared/libhalsim_gui.dylib",
            "install_name_tool -change libwpiutil.dylib @rpath/libwpiutil.dylib osx/universal/shared/libhalsim_gui.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_gui_windowsx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_gui/2027.1-1.0-beta/halsim_gui-2027.1-1.0-beta-windowsx86-64.zip",
        sha256 = "50ab6c71f97f1a5d6e486622d5d7e94605d16a13ef473ba5a6736b5d23850ae0",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_gui:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_gui_windowsarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_gui/2027.1-1.0-beta/halsim_gui-2027.1-1.0-beta-windowsarm64.zip",
        sha256 = "4819766a9a760239404c3188afcc376c069a196a6e42e5bf6579f020a5cc3b71",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_gui:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_gui_linuxarm64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_gui/2027.1-1.0-beta/halsim_gui-2027.1-1.0-beta-linuxarm64static.zip",
        sha256 = "1493b863f0b9c221a80690254b3bb06e6e2e534dbe41a838fa15c31e7313bf62",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_gui:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_gui_linuxx86-64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_gui/2027.1-1.0-beta/halsim_gui-2027.1-1.0-beta-linuxx86-64static.zip",
        sha256 = "9a92c805642e9f9a6acde309ca3faef0d95008ee2926db7244b9cc0f3ca216e0",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_gui:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_gui_osxuniversalstatic",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_gui/2027.1-1.0-beta/halsim_gui-2027.1-1.0-beta-osxuniversalstatic.zip",
        sha256 = "dcf5be80842ef01b777d396451cb4e4bd5a108f2067e25ba0b17017a8986a2f1",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_gui:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_gui_windowsx86-64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_gui/2027.1-1.0-beta/halsim_gui-2027.1-1.0-beta-windowsx86-64static.zip",
        sha256 = "8bcd3dcf2d1993bc91506a58b5610c558015879d1f37116be801af327f1b090b",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_gui:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_gui_windowsarm64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_gui/2027.1-1.0-beta/halsim_gui-2027.1-1.0-beta-windowsarm64static.zip",
        sha256 = "c30bfb57155ddcc8a62d596b3dd17b3241f90af571fa61ec77a6994b24454381",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_gui:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_gui_linuxarm64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_gui/2027.1-1.0-beta/halsim_gui-2027.1-1.0-beta-linuxarm64debug.zip",
        sha256 = "3e899e65b910e79ce94b3d43586fae2e5dedca7f04cbf62349fcaef76e99a4a0",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_gui:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_gui_linuxx86-64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_gui/2027.1-1.0-beta/halsim_gui-2027.1-1.0-beta-linuxx86-64debug.zip",
        sha256 = "bb8467f9c37489e3bd347a9d8cca4ede7ea94a72cf46e59ed62967e1f7cb9771",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_gui:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_gui_osxuniversaldebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_gui/2027.1-1.0-beta/halsim_gui-2027.1-1.0-beta-osxuniversaldebug.zip",
        sha256 = "8d7506139354f4453ec065d73c2491f620871a6870625d68a6a2c863748d6546",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_gui:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libhalsim_gui.dylib osx/universal/shared/libhalsim_gui.dylib",
            "install_name_tool -change libdatalog.dylib @rpath/libdatalog.dylib osx/universal/shared/libhalsim_gui.dylib",
            "install_name_tool -change libntcore.dylib @rpath/libntcore.dylib osx/universal/shared/libhalsim_gui.dylib",
            "install_name_tool -change libtelemetry.dylib @rpath/libtelemetry.dylib osx/universal/shared/libhalsim_gui.dylib",
            "install_name_tool -change libtunables.dylib @rpath/libtunables.dylib osx/universal/shared/libhalsim_gui.dylib",
            "install_name_tool -change libwpiHal.dylib @rpath/libwpiHal.dylib osx/universal/shared/libhalsim_gui.dylib",
            "install_name_tool -change libwpimath.dylib @rpath/libwpimath.dylib osx/universal/shared/libhalsim_gui.dylib",
            "install_name_tool -change libwpinet.dylib @rpath/libwpinet.dylib osx/universal/shared/libhalsim_gui.dylib",
            "install_name_tool -change libwpiutil.dylib @rpath/libwpiutil.dylib osx/universal/shared/libhalsim_gui.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_gui_windowsx86-64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_gui/2027.1-1.0-beta/halsim_gui-2027.1-1.0-beta-windowsx86-64debug.zip",
        sha256 = "e8e23a2048b9e8222b0360a11161c72a7d4b592811e48234120446d3b86a4460",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_gui:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_gui_windowsarm64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_gui/2027.1-1.0-beta/halsim_gui-2027.1-1.0-beta-windowsarm64debug.zip",
        sha256 = "cc79f18ec47a76ad2cec9c8c920c938d175eb16165bd4c2e4083500fd1ed8d17",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_gui:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_gui_linuxarm64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_gui/2027.1-1.0-beta/halsim_gui-2027.1-1.0-beta-linuxarm64staticdebug.zip",
        sha256 = "4b1377de152e2c38030d493b266f2739f61d6958d6d6dc0c7103d50f6a40009a",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_gui:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_gui_linuxx86-64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_gui/2027.1-1.0-beta/halsim_gui-2027.1-1.0-beta-linuxx86-64staticdebug.zip",
        sha256 = "1fb0bee8ea4b9a831b839759356ebeeaa0b808af6a504866d89202a73e936120",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_gui:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_gui_osxuniversalstaticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_gui/2027.1-1.0-beta/halsim_gui-2027.1-1.0-beta-osxuniversalstaticdebug.zip",
        sha256 = "f8b3f83218273f1603ce861535aa3d36c4fe42aa838b42e123b6db3e21c9826a",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_gui:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_gui_windowsx86-64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_gui/2027.1-1.0-beta/halsim_gui-2027.1-1.0-beta-windowsx86-64staticdebug.zip",
        sha256 = "2003394d836387f66008a493df793d2aec104b6083cd9a4e2766e135b2f9ad7d",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_gui:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_gui_windowsarm64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_gui/2027.1-1.0-beta/halsim_gui-2027.1-1.0-beta-windowsarm64staticdebug.zip",
        sha256 = "a38fc8df78144a6852c60e5818cb14937994405fefdb95ac5cfd847916eca45d",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_gui:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ws_client_headers",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ws_client/2027.1-1.0-beta/halsim_ws_client-2027.1-1.0-beta-headers.zip",
        sha256 = "582dd8a96a559f503b3bfbde136eb5ad54cd959687eb9af845d517d7dbd9818f",
        build_file_content = cc_library_headers,
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ws_client_sources",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ws_client/2027.1-1.0-beta/halsim_ws_client-2027.1-1.0-beta-sources.zip",
        sha256 = "11736aca050a2a7fd86adca1a2294dfbb14b99bb5bec68a0ee4594f5b4c1ac23",
        build_file_content = cc_library_sources,
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ws_client_linuxarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ws_client/2027.1-1.0-beta/halsim_ws_client-2027.1-1.0-beta-linuxarm64.zip",
        sha256 = "d64827e14ffb857ffdbbf7044084a378b0b797b36cf5d5fa1d6883ebc292cf92",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ws_client:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ws_client_linuxx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ws_client/2027.1-1.0-beta/halsim_ws_client-2027.1-1.0-beta-linuxx86-64.zip",
        sha256 = "2e1f5db12401d3e30f699402de1bd86c534155ec7813156fdd7d073469a36f0c",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ws_client:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ws_client_osxuniversal",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ws_client/2027.1-1.0-beta/halsim_ws_client-2027.1-1.0-beta-osxuniversal.zip",
        sha256 = "cf60f874b62f110280acfdcf8706a0d4ac3cc5e18fd7948bcb77332ee89d90b9",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ws_client:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libhalsim_ws_client.dylib osx/universal/shared/libhalsim_ws_client.dylib",
            "install_name_tool -change libdatalog.dylib @rpath/libdatalog.dylib osx/universal/shared/libhalsim_ws_client.dylib",
            "install_name_tool -change libntcore.dylib @rpath/libntcore.dylib osx/universal/shared/libhalsim_ws_client.dylib",
            "install_name_tool -change libwpiHal.dylib @rpath/libwpiHal.dylib osx/universal/shared/libhalsim_ws_client.dylib",
            "install_name_tool -change libwpinet.dylib @rpath/libwpinet.dylib osx/universal/shared/libhalsim_ws_client.dylib",
            "install_name_tool -change libwpiutil.dylib @rpath/libwpiutil.dylib osx/universal/shared/libhalsim_ws_client.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ws_client_windowsx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ws_client/2027.1-1.0-beta/halsim_ws_client-2027.1-1.0-beta-windowsx86-64.zip",
        sha256 = "14cd4b58fc839afdbe5bd16e8cf001efec1f354a988199c6a3b03c378aca2ce7",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ws_client:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ws_client_windowsarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ws_client/2027.1-1.0-beta/halsim_ws_client-2027.1-1.0-beta-windowsarm64.zip",
        sha256 = "170da8beb7355182cf3034ee210e9e4f9e2ca5305a64ff2b0a63c5ad17d5979b",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ws_client:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ws_client_linuxarm64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ws_client/2027.1-1.0-beta/halsim_ws_client-2027.1-1.0-beta-linuxarm64static.zip",
        sha256 = "67a7bfa5fee262699a7605c742e8ccea7bd6ee60ff966d77a9333359b3565a6c",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ws_client:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ws_client_linuxx86-64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ws_client/2027.1-1.0-beta/halsim_ws_client-2027.1-1.0-beta-linuxx86-64static.zip",
        sha256 = "2cd532812e327965d533db0124f07e5e78bb158f95930ff1df1ec4bc8eef8418",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ws_client:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ws_client_osxuniversalstatic",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ws_client/2027.1-1.0-beta/halsim_ws_client-2027.1-1.0-beta-osxuniversalstatic.zip",
        sha256 = "81ca40cafaedc3944546b548507dcf49b2c8a6753f3af06c25053d50929a44f4",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ws_client:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ws_client_windowsx86-64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ws_client/2027.1-1.0-beta/halsim_ws_client-2027.1-1.0-beta-windowsx86-64static.zip",
        sha256 = "b14eebc5cb61a15dc1c6cd008e945bd812161eee741bab7f64fb1a447bb1cc94",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ws_client:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ws_client_windowsarm64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ws_client/2027.1-1.0-beta/halsim_ws_client-2027.1-1.0-beta-windowsarm64static.zip",
        sha256 = "74d04ed30c34d172ee347073919442c743667fabc01d38e8665114593c790d1a",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ws_client:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ws_client_linuxarm64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ws_client/2027.1-1.0-beta/halsim_ws_client-2027.1-1.0-beta-linuxarm64debug.zip",
        sha256 = "34bfba51d71de572284992f23713b83823efd1856fb4516d4b99b804246bbff1",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ws_client:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ws_client_linuxx86-64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ws_client/2027.1-1.0-beta/halsim_ws_client-2027.1-1.0-beta-linuxx86-64debug.zip",
        sha256 = "55039660018bfb0e10417636b323aa753eebe8ccab5c74fd70a37fadee325ade",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ws_client:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ws_client_osxuniversaldebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ws_client/2027.1-1.0-beta/halsim_ws_client-2027.1-1.0-beta-osxuniversaldebug.zip",
        sha256 = "19e6562d2b5d818639569a0325a0d7eeda60a34927998c75b024876c76771534",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ws_client:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libhalsim_ws_client.dylib osx/universal/shared/libhalsim_ws_client.dylib",
            "install_name_tool -change libdatalog.dylib @rpath/libdatalog.dylib osx/universal/shared/libhalsim_ws_client.dylib",
            "install_name_tool -change libntcore.dylib @rpath/libntcore.dylib osx/universal/shared/libhalsim_ws_client.dylib",
            "install_name_tool -change libwpiHal.dylib @rpath/libwpiHal.dylib osx/universal/shared/libhalsim_ws_client.dylib",
            "install_name_tool -change libwpinet.dylib @rpath/libwpinet.dylib osx/universal/shared/libhalsim_ws_client.dylib",
            "install_name_tool -change libwpiutil.dylib @rpath/libwpiutil.dylib osx/universal/shared/libhalsim_ws_client.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ws_client_windowsx86-64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ws_client/2027.1-1.0-beta/halsim_ws_client-2027.1-1.0-beta-windowsx86-64debug.zip",
        sha256 = "5c85c35e94b00011ea842a1c2b31ff39488268164e454e611e1ae5cf9cee0135",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ws_client:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ws_client_windowsarm64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ws_client/2027.1-1.0-beta/halsim_ws_client-2027.1-1.0-beta-windowsarm64debug.zip",
        sha256 = "d52c295221deb59e379efe760d0a54ece8fe356af85afecc73aa9a9b16371838",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ws_client:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ws_client_linuxarm64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ws_client/2027.1-1.0-beta/halsim_ws_client-2027.1-1.0-beta-linuxarm64staticdebug.zip",
        sha256 = "f39fe8e3d0afb68eb397319bcbf902e3c53a9d196eee4341658a74eaddebaacb",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ws_client:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ws_client_linuxx86-64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ws_client/2027.1-1.0-beta/halsim_ws_client-2027.1-1.0-beta-linuxx86-64staticdebug.zip",
        sha256 = "0766d307c2a039914557878d61fc8362aa98bf0f3a45feb207d9afcf215451d4",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ws_client:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ws_client_osxuniversalstaticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ws_client/2027.1-1.0-beta/halsim_ws_client-2027.1-1.0-beta-osxuniversalstaticdebug.zip",
        sha256 = "bf0c7e55d55fa5e628642230d5fed87f47a529c955c24e33007796ba3a6845d9",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ws_client:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ws_client_windowsx86-64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ws_client/2027.1-1.0-beta/halsim_ws_client-2027.1-1.0-beta-windowsx86-64staticdebug.zip",
        sha256 = "54f4a19097129bd911e095a6f3feadbd41571320a5728724aa4552a2ba034371",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ws_client:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ws_client_windowsarm64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ws_client/2027.1-1.0-beta/halsim_ws_client-2027.1-1.0-beta-windowsarm64staticdebug.zip",
        sha256 = "1addbe969e4d5948efc044640d28f0c9192b034e75fc4b82a5e443cc5e31a9cd",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ws_client:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ws_server_headers",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ws_server/2027.1-1.0-beta/halsim_ws_server-2027.1-1.0-beta-headers.zip",
        sha256 = "6ec90c67f5dc7093e09b0db5f85d1617034454bb31df20100e69c88e162c76c4",
        build_file_content = cc_library_headers,
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ws_server_sources",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ws_server/2027.1-1.0-beta/halsim_ws_server-2027.1-1.0-beta-sources.zip",
        sha256 = "461ace9850903684f39dc7b49848995fb733dbeb3808dc8524e6dbedbf407496",
        build_file_content = cc_library_sources,
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ws_server_linuxarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ws_server/2027.1-1.0-beta/halsim_ws_server-2027.1-1.0-beta-linuxarm64.zip",
        sha256 = "9a2700151962b0473580d70569304cabfdba7d82c2deb4cb98bdd359e72bfaf3",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ws_server:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ws_server_linuxx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ws_server/2027.1-1.0-beta/halsim_ws_server-2027.1-1.0-beta-linuxx86-64.zip",
        sha256 = "092946de01e4f9496abdf9f96a2b9d2419dc38a5d31e9419bbfeafb090df3ebc",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ws_server:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ws_server_osxuniversal",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ws_server/2027.1-1.0-beta/halsim_ws_server-2027.1-1.0-beta-osxuniversal.zip",
        sha256 = "5f1d78ac4c1394722773e6e20a234b67d28f99412e48679471be8cd6a3b62185",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ws_server:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libhalsim_ws_server.dylib osx/universal/shared/libhalsim_ws_server.dylib",
            "install_name_tool -change libdatalog.dylib @rpath/libdatalog.dylib osx/universal/shared/libhalsim_ws_server.dylib",
            "install_name_tool -change libntcore.dylib @rpath/libntcore.dylib osx/universal/shared/libhalsim_ws_server.dylib",
            "install_name_tool -change libwpiHal.dylib @rpath/libwpiHal.dylib osx/universal/shared/libhalsim_ws_server.dylib",
            "install_name_tool -change libwpinet.dylib @rpath/libwpinet.dylib osx/universal/shared/libhalsim_ws_server.dylib",
            "install_name_tool -change libwpiutil.dylib @rpath/libwpiutil.dylib osx/universal/shared/libhalsim_ws_server.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ws_server_windowsx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ws_server/2027.1-1.0-beta/halsim_ws_server-2027.1-1.0-beta-windowsx86-64.zip",
        sha256 = "bf42209f2d291639e500fc510b455ae98e40f30dbe920df2d065607547a42346",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ws_server:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ws_server_windowsarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ws_server/2027.1-1.0-beta/halsim_ws_server-2027.1-1.0-beta-windowsarm64.zip",
        sha256 = "abe983997ff508da77ca17491235ffc3800e2b6bc59f18d47fd450f1b50e9fe3",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ws_server:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ws_server_linuxarm64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ws_server/2027.1-1.0-beta/halsim_ws_server-2027.1-1.0-beta-linuxarm64static.zip",
        sha256 = "c44cc12e0d6860874a0c35604c8ffa28b2d856580160fd7ef5cf5d184cb14d31",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ws_server:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ws_server_linuxx86-64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ws_server/2027.1-1.0-beta/halsim_ws_server-2027.1-1.0-beta-linuxx86-64static.zip",
        sha256 = "d94931996b058e61aa5889ed594c87db3df987cc72c719c9b2f83f8bba37ee66",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ws_server:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ws_server_osxuniversalstatic",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ws_server/2027.1-1.0-beta/halsim_ws_server-2027.1-1.0-beta-osxuniversalstatic.zip",
        sha256 = "8b1030e02d078a575d28cf625dff008746551306ff75b373ff053a2e8c5306cf",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ws_server:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ws_server_windowsx86-64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ws_server/2027.1-1.0-beta/halsim_ws_server-2027.1-1.0-beta-windowsx86-64static.zip",
        sha256 = "d4108669d4a4fafde949a0e9db2bd9c87f8ecb6a1a6c73fb2cc9ec220ca68a73",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ws_server:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ws_server_windowsarm64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ws_server/2027.1-1.0-beta/halsim_ws_server-2027.1-1.0-beta-windowsarm64static.zip",
        sha256 = "a30a72d65022f96c8814e54fea7354f8aa00cca0bada87a1dc5839090855b8fe",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ws_server:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ws_server_linuxarm64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ws_server/2027.1-1.0-beta/halsim_ws_server-2027.1-1.0-beta-linuxarm64debug.zip",
        sha256 = "e7f0c7236fd8834a5c982cf0cfc3e5688287e1a9529fcee59beb6f7bdf0c45cf",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ws_server:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ws_server_linuxx86-64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ws_server/2027.1-1.0-beta/halsim_ws_server-2027.1-1.0-beta-linuxx86-64debug.zip",
        sha256 = "f1577aa1fe401fa088b3eef535773918d969e288f424f7a820b683dc071f022a",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ws_server:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ws_server_osxuniversaldebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ws_server/2027.1-1.0-beta/halsim_ws_server-2027.1-1.0-beta-osxuniversaldebug.zip",
        sha256 = "e3291990102e811216a7885f0193855e2465dcb6cc01bded2721b845444784ff",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ws_server:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libhalsim_ws_server.dylib osx/universal/shared/libhalsim_ws_server.dylib",
            "install_name_tool -change libdatalog.dylib @rpath/libdatalog.dylib osx/universal/shared/libhalsim_ws_server.dylib",
            "install_name_tool -change libntcore.dylib @rpath/libntcore.dylib osx/universal/shared/libhalsim_ws_server.dylib",
            "install_name_tool -change libwpiHal.dylib @rpath/libwpiHal.dylib osx/universal/shared/libhalsim_ws_server.dylib",
            "install_name_tool -change libwpinet.dylib @rpath/libwpinet.dylib osx/universal/shared/libhalsim_ws_server.dylib",
            "install_name_tool -change libwpiutil.dylib @rpath/libwpiutil.dylib osx/universal/shared/libhalsim_ws_server.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ws_server_windowsx86-64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ws_server/2027.1-1.0-beta/halsim_ws_server-2027.1-1.0-beta-windowsx86-64debug.zip",
        sha256 = "bc80980f8c8f65ea80cad6cb12c7fdaf468c1c56e6a8ee0a573c494b1ac1f902",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ws_server:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ws_server_windowsarm64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ws_server/2027.1-1.0-beta/halsim_ws_server-2027.1-1.0-beta-windowsarm64debug.zip",
        sha256 = "41319e62e442e9bdebd238a351e9addde30ba28a1e18ef3d4d8ee3573c368e74",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ws_server:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ws_server_linuxarm64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ws_server/2027.1-1.0-beta/halsim_ws_server-2027.1-1.0-beta-linuxarm64staticdebug.zip",
        sha256 = "16ad9a62da3a2e7b87d8a6f0568be070b632e38bef910cc4712dfaac3263e4ea",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ws_server:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ws_server_linuxx86-64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ws_server/2027.1-1.0-beta/halsim_ws_server-2027.1-1.0-beta-linuxx86-64staticdebug.zip",
        sha256 = "bbc05c533b24bcf09a7a018a703ed923086b102d1f90549ca17dabb1d9befc16",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ws_server:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ws_server_osxuniversalstaticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ws_server/2027.1-1.0-beta/halsim_ws_server-2027.1-1.0-beta-osxuniversalstaticdebug.zip",
        sha256 = "c422b557bbb90f3462442fe0b50ebd87b2d0354a314ed4e22098e03b08f74ca2",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ws_server:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ws_server_windowsx86-64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ws_server/2027.1-1.0-beta/halsim_ws_server-2027.1-1.0-beta-windowsx86-64staticdebug.zip",
        sha256 = "c7af6fffe7c53a7a567aad90a35cfe58ab7b225f07755ebca847598e9334fcc2",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ws_server:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_ws_server_windowsarm64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_ws_server/2027.1-1.0-beta/halsim_ws_server-2027.1-1.0-beta-windowsarm64staticdebug.zip",
        sha256 = "c6bebf5d8ab2e9f69548c3b0230bebb8fe1af974813e19ee5204ad80b5e7d2e9",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_ws_server:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_xrp_headers",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_xrp/2027.1-1.0-beta/halsim_xrp-2027.1-1.0-beta-headers.zip",
        sha256 = "82b34c3372af08eaa6bf6e7b8a626091160da0a69606d6117fc3007e682f4953",
        build_file_content = cc_library_headers,
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_xrp_sources",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_xrp/2027.1-1.0-beta/halsim_xrp-2027.1-1.0-beta-sources.zip",
        sha256 = "7fbbde2009903712bb3198887012a8694338cd1620b588b07272a0c986fd5059",
        build_file_content = cc_library_sources,
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_xrp_linuxarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_xrp/2027.1-1.0-beta/halsim_xrp-2027.1-1.0-beta-linuxarm64.zip",
        sha256 = "b6a9197f5ecba02ab47551c7793a25e49a197df3557f7304c7ab4ccc1d7742d8",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_xrp:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_xrp_linuxx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_xrp/2027.1-1.0-beta/halsim_xrp-2027.1-1.0-beta-linuxx86-64.zip",
        sha256 = "5eb62c5d025cdd7845b7775b6cb4ca7a4d2a314f2b98f0de95ce19d3854434dc",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_xrp:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_xrp_osxuniversal",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_xrp/2027.1-1.0-beta/halsim_xrp-2027.1-1.0-beta-osxuniversal.zip",
        sha256 = "dcfe5f501a29a9fc015fb0b5e6610af472b180c8cccb723dd0986fdc27a94c0b",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_xrp:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libhalsim_xrp.dylib osx/universal/shared/libhalsim_xrp.dylib",
            "install_name_tool -change libdatalog.dylib @rpath/libdatalog.dylib osx/universal/shared/libhalsim_xrp.dylib",
            "install_name_tool -change libntcore.dylib @rpath/libntcore.dylib osx/universal/shared/libhalsim_xrp.dylib",
            "install_name_tool -change libwpiHal.dylib @rpath/libwpiHal.dylib osx/universal/shared/libhalsim_xrp.dylib",
            "install_name_tool -change libwpinet.dylib @rpath/libwpinet.dylib osx/universal/shared/libhalsim_xrp.dylib",
            "install_name_tool -change libwpiutil.dylib @rpath/libwpiutil.dylib osx/universal/shared/libhalsim_xrp.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_xrp_windowsx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_xrp/2027.1-1.0-beta/halsim_xrp-2027.1-1.0-beta-windowsx86-64.zip",
        sha256 = "b4d8e977c235d0e6432e2f1a26c670343dafcd3ee164dd41dfc23d61bff4137f",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_xrp:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_xrp_windowsarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_xrp/2027.1-1.0-beta/halsim_xrp-2027.1-1.0-beta-windowsarm64.zip",
        sha256 = "ca425790fba201d35aa7d4b548fcc28cfbb49347837b4dfb4e4c42e850973749",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_xrp:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_xrp_linuxarm64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_xrp/2027.1-1.0-beta/halsim_xrp-2027.1-1.0-beta-linuxarm64static.zip",
        sha256 = "f9339762888bb187d8c4f27577624f3a2f6638aa27f08b6020988f550c7bcb55",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_xrp:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_xrp_linuxx86-64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_xrp/2027.1-1.0-beta/halsim_xrp-2027.1-1.0-beta-linuxx86-64static.zip",
        sha256 = "10b34ea886f6c9d7e0d14f35b1d37c8173c7343609feb67b5b8e04756bb20d5c",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_xrp:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_xrp_osxuniversalstatic",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_xrp/2027.1-1.0-beta/halsim_xrp-2027.1-1.0-beta-osxuniversalstatic.zip",
        sha256 = "f3828ba7bda31ed9a96195da69feff3dd164168f3b0ab9a82d95423c61144ee3",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_xrp:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_xrp_windowsx86-64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_xrp/2027.1-1.0-beta/halsim_xrp-2027.1-1.0-beta-windowsx86-64static.zip",
        sha256 = "2d619dd53f12b5140f9638382e2107674eeb31eb0c14c7e09f37150f7ca2668e",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_xrp:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_xrp_windowsarm64static",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_xrp/2027.1-1.0-beta/halsim_xrp-2027.1-1.0-beta-windowsarm64static.zip",
        sha256 = "84ac23e81065be87189e8f9387b4ff31983d91f0925740c6e48af4caf4fb075f",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_xrp:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_xrp_linuxarm64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_xrp/2027.1-1.0-beta/halsim_xrp-2027.1-1.0-beta-linuxarm64debug.zip",
        sha256 = "9b9a9add626cc5f312f9c49f30cc5cb6636aedc037cbb71a9bd8a17d7e66e90b",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_xrp:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_xrp_linuxx86-64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_xrp/2027.1-1.0-beta/halsim_xrp-2027.1-1.0-beta-linuxx86-64debug.zip",
        sha256 = "53a9af02ce9061a0e45ffa421ad756374e325dc8c614aaa9228ca093b4c95d3b",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_xrp:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_xrp_osxuniversaldebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_xrp/2027.1-1.0-beta/halsim_xrp-2027.1-1.0-beta-osxuniversaldebug.zip",
        sha256 = "800da0f867d5a098f390c903ee72c73c43b792935a093a984618f1238c7abe3f",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_xrp:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libhalsim_xrp.dylib osx/universal/shared/libhalsim_xrp.dylib",
            "install_name_tool -change libdatalog.dylib @rpath/libdatalog.dylib osx/universal/shared/libhalsim_xrp.dylib",
            "install_name_tool -change libntcore.dylib @rpath/libntcore.dylib osx/universal/shared/libhalsim_xrp.dylib",
            "install_name_tool -change libwpiHal.dylib @rpath/libwpiHal.dylib osx/universal/shared/libhalsim_xrp.dylib",
            "install_name_tool -change libwpinet.dylib @rpath/libwpinet.dylib osx/universal/shared/libhalsim_xrp.dylib",
            "install_name_tool -change libwpiutil.dylib @rpath/libwpiutil.dylib osx/universal/shared/libhalsim_xrp.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_xrp_windowsx86-64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_xrp/2027.1-1.0-beta/halsim_xrp-2027.1-1.0-beta-windowsx86-64debug.zip",
        sha256 = "c31109e48a2f94bb5b3d3b7093813b227c5fea561b677c7fa7bd94a69bc62623",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_xrp:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_xrp_windowsarm64debug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_xrp/2027.1-1.0-beta/halsim_xrp-2027.1-1.0-beta-windowsarm64debug.zip",
        sha256 = "bcb78800f56d1ad4e21f02784b19f84b464755461d831eeafc0bee006e332a64",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_xrp:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_xrp_linuxarm64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_xrp/2027.1-1.0-beta/halsim_xrp-2027.1-1.0-beta-linuxarm64staticdebug.zip",
        sha256 = "b5a2ee9b2d7dd8c7cbc38aba148d0b20c976853939c8459c61bc57a459b3dd03",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_xrp:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_xrp_linuxx86-64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_xrp/2027.1-1.0-beta/halsim_xrp-2027.1-1.0-beta-linuxx86-64staticdebug.zip",
        sha256 = "14542e1a4cb184a69ef9c6ba1ce55621e3cb983cffe04818eee69d87877625b7",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_xrp:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_xrp_osxuniversalstaticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_xrp/2027.1-1.0-beta/halsim_xrp-2027.1-1.0-beta-osxuniversalstaticdebug.zip",
        sha256 = "f538cd67bf0aa8e6dc57e58a575a2cbaf01017670d4af740aaf85069d1710e3f",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_xrp:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_xrp_windowsx86-64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_xrp/2027.1-1.0-beta/halsim_xrp-2027.1-1.0-beta-windowsx86-64staticdebug.zip",
        sha256 = "b253405be5e31e6689d313afee08f853f9765647ac5e67c4f1bb7fc9074a2a60",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_xrp:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_wpilib_halsim_halsim_xrp_windowsarm64staticdebug",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/halsim/halsim_xrp/2027.1-1.0-beta/halsim_xrp-2027.1-1.0-beta-windowsarm64staticdebug.zip",
        sha256 = "a02ed2cd53541bc0914c1d1b463f7ec65202fd9b020b126c45534f291adcac67",
        build_file = "@bzlmodrio-allwpilib//private/cpp/halsim_xrp:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        name = "bazelrio_org_wpilib_tools_datalogtool_linuxarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/tools/DataLogTool/2027.1-1.0-beta/DataLogTool-2027.1-1.0-beta-linuxarm64.zip",
        sha256 = "4c4214f68a3d5daf6be17330b84c062f13a9b9d5b3485ce15a7ce9e0ec7397b5",
        build_file_content = "filegroup(name='all', srcs=glob(['**']), visibility=['//visibility:public'])",
    )
    maybe(
        http_archive,
        name = "bazelrio_org_wpilib_tools_datalogtool_linuxx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/tools/DataLogTool/2027.1-1.0-beta/DataLogTool-2027.1-1.0-beta-linuxx86-64.zip",
        sha256 = "ba9752236845e4927aebe173936f173790490bdf57483a0556a826062d3b9270",
        build_file_content = "filegroup(name='all', srcs=glob(['**']), visibility=['//visibility:public'])",
    )
    maybe(
        http_archive,
        name = "bazelrio_org_wpilib_tools_datalogtool_osxuniversal",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/tools/DataLogTool/2027.1-1.0-beta/DataLogTool-2027.1-1.0-beta-osxuniversal.zip",
        sha256 = "3065cc7a3f7f224c737d00a4a8a96a67c4804b034ecb3ce52ce4a5025200b65a",
        build_file_content = "filegroup(name='all', srcs=glob(['**']), visibility=['//visibility:public'])",
    )
    maybe(
        http_archive,
        name = "bazelrio_org_wpilib_tools_datalogtool_windowsx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/tools/DataLogTool/2027.1-1.0-beta/DataLogTool-2027.1-1.0-beta-windowsx86-64.zip",
        sha256 = "691a20ef7ff523220de82ed3031e45f87861ae43d82674ea04eebd853573fd56",
        build_file_content = "filegroup(name='all', srcs=glob(['**']), visibility=['//visibility:public'])",
    )
    maybe(
        http_archive,
        name = "bazelrio_org_wpilib_tools_datalogtool_windowsarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/tools/DataLogTool/2027.1-1.0-beta/DataLogTool-2027.1-1.0-beta-windowsarm64.zip",
        sha256 = "63e52eedfa41962940ad50028f57c8cc2b8dc7dd30aad2ec2df795b2f706b93f",
        build_file_content = "filegroup(name='all', srcs=glob(['**']), visibility=['//visibility:public'])",
    )
    maybe(
        http_archive,
        name = "bazelrio_org_wpilib_tools_filterdesigner_linuxarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/tools/FilterDesigner/2027.1-1.0-beta/FilterDesigner-2027.1-1.0-beta-linuxarm64.zip",
        sha256 = "901f707cb9a1b0f97dd86b55a7a4e4232e49f08872e8d53a136c0c8816ea8288",
        build_file_content = "filegroup(name='all', srcs=glob(['**']), visibility=['//visibility:public'])",
    )
    maybe(
        http_archive,
        name = "bazelrio_org_wpilib_tools_filterdesigner_linuxx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/tools/FilterDesigner/2027.1-1.0-beta/FilterDesigner-2027.1-1.0-beta-linuxx86-64.zip",
        sha256 = "051df098e468867f5bdf98a1ba5027a416b4631e73a9cc121ad290025f35551a",
        build_file_content = "filegroup(name='all', srcs=glob(['**']), visibility=['//visibility:public'])",
    )
    maybe(
        http_archive,
        name = "bazelrio_org_wpilib_tools_filterdesigner_osxuniversal",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/tools/FilterDesigner/2027.1-1.0-beta/FilterDesigner-2027.1-1.0-beta-osxuniversal.zip",
        sha256 = "4541a52b89911e5dc0c2b7872a3714f38424775aec29b1c545168f018732adde",
        build_file_content = "filegroup(name='all', srcs=glob(['**']), visibility=['//visibility:public'])",
    )
    maybe(
        http_archive,
        name = "bazelrio_org_wpilib_tools_filterdesigner_windowsx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/tools/FilterDesigner/2027.1-1.0-beta/FilterDesigner-2027.1-1.0-beta-windowsx86-64.zip",
        sha256 = "b94333f006a7e251e97989ceb275f94afddc27aae90edae804441c81d8ff1658",
        build_file_content = "filegroup(name='all', srcs=glob(['**']), visibility=['//visibility:public'])",
    )
    maybe(
        http_archive,
        name = "bazelrio_org_wpilib_tools_filterdesigner_windowsarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/tools/FilterDesigner/2027.1-1.0-beta/FilterDesigner-2027.1-1.0-beta-windowsarm64.zip",
        sha256 = "8da8dcff6a7d3355d068b72fc9ffa8e119b7bd737970665310ac817c63afb247",
        build_file_content = "filegroup(name='all', srcs=glob(['**']), visibility=['//visibility:public'])",
    )
    maybe(
        http_archive,
        name = "bazelrio_org_wpilib_tools_glass_linuxarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/tools/Glass/2027.1-1.0-beta/Glass-2027.1-1.0-beta-linuxarm64.zip",
        sha256 = "179091d7b1234c91b9e36dc47199f08f8cae4faa8abd43985fc1c04e7b5a23af",
        build_file_content = "filegroup(name='all', srcs=glob(['**']), visibility=['//visibility:public'])",
    )
    maybe(
        http_archive,
        name = "bazelrio_org_wpilib_tools_glass_linuxx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/tools/Glass/2027.1-1.0-beta/Glass-2027.1-1.0-beta-linuxx86-64.zip",
        sha256 = "55be89ec66d686cafddb8b7469ef6e2957dbbb69949e7332805dad0a1ad12e54",
        build_file_content = "filegroup(name='all', srcs=glob(['**']), visibility=['//visibility:public'])",
    )
    maybe(
        http_archive,
        name = "bazelrio_org_wpilib_tools_glass_osxuniversal",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/tools/Glass/2027.1-1.0-beta/Glass-2027.1-1.0-beta-osxuniversal.zip",
        sha256 = "5fb87deb68766329c5132277e3e92d01820a90f05c19c311d72b7126beadcce8",
        build_file_content = "filegroup(name='all', srcs=glob(['**']), visibility=['//visibility:public'])",
    )
    maybe(
        http_archive,
        name = "bazelrio_org_wpilib_tools_glass_windowsx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/tools/Glass/2027.1-1.0-beta/Glass-2027.1-1.0-beta-windowsx86-64.zip",
        sha256 = "341ab07af09dd4f8f13ae282e019d731f55c8bac0c13cdf636fd99fb69351a11",
        build_file_content = "filegroup(name='all', srcs=glob(['**']), visibility=['//visibility:public'])",
    )
    maybe(
        http_archive,
        name = "bazelrio_org_wpilib_tools_glass_windowsarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/tools/Glass/2027.1-1.0-beta/Glass-2027.1-1.0-beta-windowsarm64.zip",
        sha256 = "e775f247c2d4026095c54c447680eb427acc4ab34a1c0a0b91e460167895fdca",
        build_file_content = "filegroup(name='all', srcs=glob(['**']), visibility=['//visibility:public'])",
    )
    maybe(
        http_archive,
        name = "bazelrio_org_wpilib_tools_outlineviewer_linuxarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/tools/OutlineViewer/2027.1-1.0-beta/OutlineViewer-2027.1-1.0-beta-linuxarm64.zip",
        sha256 = "8ec91f247a368628dfae0f88a42c38fc09c9ce965019a85bafc05519900148d2",
        build_file_content = "filegroup(name='all', srcs=glob(['**']), visibility=['//visibility:public'])",
    )
    maybe(
        http_archive,
        name = "bazelrio_org_wpilib_tools_outlineviewer_linuxx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/tools/OutlineViewer/2027.1-1.0-beta/OutlineViewer-2027.1-1.0-beta-linuxx86-64.zip",
        sha256 = "98f5d72d781434a4b5af9110ea213c82b2458c2961ea76322463228eb2cb3356",
        build_file_content = "filegroup(name='all', srcs=glob(['**']), visibility=['//visibility:public'])",
    )
    maybe(
        http_archive,
        name = "bazelrio_org_wpilib_tools_outlineviewer_osxuniversal",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/tools/OutlineViewer/2027.1-1.0-beta/OutlineViewer-2027.1-1.0-beta-osxuniversal.zip",
        sha256 = "5996aebfdee00d02a4a21bd39664b530e14468b37c26e91c9758ae648fd2c359",
        build_file_content = "filegroup(name='all', srcs=glob(['**']), visibility=['//visibility:public'])",
    )
    maybe(
        http_archive,
        name = "bazelrio_org_wpilib_tools_outlineviewer_windowsx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/tools/OutlineViewer/2027.1-1.0-beta/OutlineViewer-2027.1-1.0-beta-windowsx86-64.zip",
        sha256 = "17a48f9d739499991bcff8f8cb6fbfbd52fc44c68ee00f8d12bc0303a9d22ee1",
        build_file_content = "filegroup(name='all', srcs=glob(['**']), visibility=['//visibility:public'])",
    )
    maybe(
        http_archive,
        name = "bazelrio_org_wpilib_tools_outlineviewer_windowsarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/tools/OutlineViewer/2027.1-1.0-beta/OutlineViewer-2027.1-1.0-beta-windowsarm64.zip",
        sha256 = "4b7c71ded36749fa775ae9d0c9c60ff42ff4017431093ffed8d48e8d0af8e32c",
        build_file_content = "filegroup(name='all', srcs=glob(['**']), visibility=['//visibility:public'])",
    )
    maybe(
        http_archive,
        name = "bazelrio_org_wpilib_tools_sysid_linuxarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/tools/SysId/2027.1-1.0-beta/SysId-2027.1-1.0-beta-linuxarm64.zip",
        sha256 = "7f043a5ea7a820baca76e1582aaec9d6941854b90615c8078712062b090fa239",
        build_file_content = "filegroup(name='all', srcs=glob(['**']), visibility=['//visibility:public'])",
    )
    maybe(
        http_archive,
        name = "bazelrio_org_wpilib_tools_sysid_linuxx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/tools/SysId/2027.1-1.0-beta/SysId-2027.1-1.0-beta-linuxx86-64.zip",
        sha256 = "5aa1769426ea9017e5b1e1be1b30a54abf43e138023d049411dff7731c87d9bb",
        build_file_content = "filegroup(name='all', srcs=glob(['**']), visibility=['//visibility:public'])",
    )
    maybe(
        http_archive,
        name = "bazelrio_org_wpilib_tools_sysid_osxuniversal",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/tools/SysId/2027.1-1.0-beta/SysId-2027.1-1.0-beta-osxuniversal.zip",
        sha256 = "867f91f4a290489960a36d2dd8064bfcc67f026628bdcf9f3f1f684157c77b19",
        build_file_content = "filegroup(name='all', srcs=glob(['**']), visibility=['//visibility:public'])",
    )
    maybe(
        http_archive,
        name = "bazelrio_org_wpilib_tools_sysid_windowsx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/tools/SysId/2027.1-1.0-beta/SysId-2027.1-1.0-beta-windowsx86-64.zip",
        sha256 = "419b71c47e129ea58b1103a74a360000c2d925cda92a47d8ee544664a885a667",
        build_file_content = "filegroup(name='all', srcs=glob(['**']), visibility=['//visibility:public'])",
    )
    maybe(
        http_archive,
        name = "bazelrio_org_wpilib_tools_sysid_windowsarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/tools/SysId/2027.1-1.0-beta/SysId-2027.1-1.0-beta-windowsarm64.zip",
        sha256 = "5766b2c0b7c39775556f1dd3099844981c13dce4f5183f49070e2e0170644323",
        build_file_content = "filegroup(name='all', srcs=glob(['**']), visibility=['//visibility:public'])",
    )
    maybe(
        http_archive,
        name = "bazelrio_org_wpilib_tools_wpical_linuxarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/tools/wpical/2027.1-1.0-beta/wpical-2027.1-1.0-beta-linuxarm64.zip",
        sha256 = "c175a16c25b1a963159cf281a204a97c894f8ef132eed748c72daeeea9617147",
        build_file_content = "filegroup(name='all', srcs=glob(['**']), visibility=['//visibility:public'])",
    )
    maybe(
        http_archive,
        name = "bazelrio_org_wpilib_tools_wpical_linuxx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/tools/wpical/2027.1-1.0-beta/wpical-2027.1-1.0-beta-linuxx86-64.zip",
        sha256 = "c5d14f9350055e9f844c3fa96eeece6c5561cea07a28dda47e9b79e7d4754fb4",
        build_file_content = "filegroup(name='all', srcs=glob(['**']), visibility=['//visibility:public'])",
    )
    maybe(
        http_archive,
        name = "bazelrio_org_wpilib_tools_wpical_osxuniversal",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/tools/wpical/2027.1-1.0-beta/wpical-2027.1-1.0-beta-osxuniversal.zip",
        sha256 = "112f13b1c71523cc6ce5d018f45d8e34ad4a79a0f69a070b2cc54f6e2de4077f",
        build_file_content = "filegroup(name='all', srcs=glob(['**']), visibility=['//visibility:public'])",
    )
    maybe(
        http_archive,
        name = "bazelrio_org_wpilib_tools_wpical_windowsx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/tools/wpical/2027.1-1.0-beta/wpical-2027.1-1.0-beta-windowsx86-64.zip",
        sha256 = "fa236101bf749db57a8e1eb913a981b5758600eef5f86fb6afd521b465d1e94b",
        build_file_content = "filegroup(name='all', srcs=glob(['**']), visibility=['//visibility:public'])",
    )
    maybe(
        http_archive,
        name = "bazelrio_org_wpilib_tools_wpical_windowsarm64",
        url = "https://frcmaven.wpi.edu/artifactory/release/org/wpilib/tools/wpical/2027.1-1.0-beta/wpical-2027.1-1.0-beta-windowsarm64.zip",
        sha256 = "ecddc2ecac8f98056b50d6f0695a7dd145643a866269d0348fc467f13c2dedb5",
        build_file_content = "filegroup(name='all', srcs=glob(['**']), visibility=['//visibility:public'])",
    )

    return mctx.extension_metadata(
        reproducible = True,
    )

deps = module_extension(
    __setup_bzlmodrio_allwpilib_cpp_dependencies,
)
