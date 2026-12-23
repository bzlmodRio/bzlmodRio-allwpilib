from bazelrio_gentool.deps.cc_dependency import CcDependency
from bazelrio_gentool.deps.dependency_container import (
    DependencyContainer,
    ModuleDependency,
)
from get_opencv_dependencies import get_opencv_dependencies


class _NoDebugSplitCcDependency(CcDependency):
    """
    A dependency that publishes no separate debug binaries (gradle's
    noDebugSplit). Debug resources download the release classifier, so debug
    configurations link the same library instead of getting nothing.
    """

    def get_url(self, resource):
        if resource.endswith("debug"):
            resource = resource[: -len("debug")]
        return CcDependency.get_url(self, resource)


def _add_cc_dependency(group, dependency_class, name, dependencies, **kwargs):
    """Like DependencyContainer.create_cc_dependency, with a custom class."""
    dep = dependency_class(
        artifact_name=name,
        maven_url=group.maven_url,
        dependencies=[group.dep_lookup[d] for d in dependencies],
        repo_name=group.repo_name,
        **kwargs,
    )
    group.cc_deps.append(dep)
    group.dep_lookup[name] = dep


def _default_native_shared_platforms():
    return [
        "linuxarm64",
        "linuxx86-64",
        "osxuniversal",
        "windowsx86-64",
        "windowsarm64",
    ]


def _make_native_static_platforms(platforms):
    return [x + "static" for x in platforms]


def _make_native_shared_debug_platforms(platforms):
    return [x + "debug" for x in platforms]


def _make_native_static_debug_platforms(platforms):
    return [x + "staticdebug" for x in platforms]


def _make_all_native_platforms(platforms):
    return (
        platforms
        + _make_native_static_platforms(platforms)
        + _make_native_shared_debug_platforms(platforms)
        + _make_native_static_debug_platforms(platforms)
    )


def _default_embedded_platforms():
    return ["linuxsystemcore"]


def _default_all_platforms():
    return (
        []
        + _make_all_native_platforms(_default_native_shared_platforms())
        + _make_all_native_platforms(_default_embedded_platforms())
    )


def _cc_dependency(group, parent_folder, resources=None, **kwargs):
    if resources == None:
        resources = _default_all_platforms()
    group.create_cc_dependency(
        f"{parent_folder}-cpp",
        group_id=f"org.wpilib.{parent_folder}",
        parent_folder=parent_folder,
        headers="headers",
        sources="sources",
        resources=resources,
        **kwargs,
    )


def _java_dependency(group, parent_folder, has_jni=False, group_id=None, **kwargs):
    group_id = group_id or f"org.wpilib.{parent_folder}"
    group.create_java_dependency(
        f"{parent_folder}-java",
        group_id=group_id,
        parent_folder=parent_folder,
        **kwargs,
    )


def _halsim_dependency(group, parent_folder, resources=None, **kwargs):
    if resources == None:
        resources = _make_all_native_platforms(_default_native_shared_platforms())
    group.create_cc_dependency(
        f"{parent_folder}",
        group_id=f"org.wpilib.halsim",
        has_jni=False,
        parent_folder=parent_folder,
        headers="headers",
        sources="sources",
        resources=resources,
        **kwargs,
    )


def _executable_tool(
    maven_dep,
    artifact_name,
    group_id="org.wpilib.tools",
    native_platforms=None,
    lower_target_name=False,
):
    native_platforms = native_platforms or _default_native_shared_platforms()

    maven_dep.create_executable_tool(
        artifact_name=artifact_name,
        group_id=group_id,
        resources=native_platforms,
        lower_target_name=lower_target_name,
        fail_on_hash_miss=not ("alpha" in maven_dep.version),
    )


def get_allwpilib_dependencies(
    use_local_opencv=False,
    use_local_ni=False,
    opencv_version_override="2027.4.13.0-4",
):
    year = "2027"
    version = "2027.1-1.0-beta"
    patch = ""

    opencv_dependency = ModuleDependency(
        get_opencv_dependencies(),
        use_local_version=use_local_opencv,
        override_version=opencv_version_override,
        local_rel_folder="../../libraries/bzlmodRio-opencv",
        remote_repo="bzlmodRio-opencv",
    )

    group = DependencyContainer(
        "bzlmodrio-allwpilib",
        version,
        year,
        "https://frcmaven.wpi.edu/artifactory/release",
        patch=patch,
    )
    group.add_module_dependency(opencv_dependency)

    _cc_dependency(
        group,
        "wpiutil",
        has_jni=True,
        dependencies=[],
    )
    # Only release shared libraries are published (shared/libmrclib.gradle).
    # hal links against it on systemcore, see the manual cleanup in generate.py.
    mrclib_platforms = (
        _default_native_shared_platforms() + _default_embedded_platforms()
    )
    _add_cc_dependency(
        group,
        _NoDebugSplitCcDependency,
        "mrclib-cpp",
        dependencies=[],
        group_id="org.wpilib.mrclib",
        parent_folder="mrclib",
        # Keep in sync with mrclib in allwpilib's gradle/libs.versions.toml
        version="2027.1.3",
        headers="headers",
        sources=None,
        resources=mrclib_platforms
        + _make_native_shared_debug_platforms(mrclib_platforms),
        has_jni=False,
    )
    _cc_dependency(
        group,
        "datalog",
        has_jni=True,
        dependencies=["wpiutil-cpp"],
    )
    _cc_dependency(
        group,
        "telemetry",
        has_jni=False,
        dependencies=["wpiutil-cpp"],
    )
    _cc_dependency(
        group,
        "tunables",
        has_jni=False,
        dependencies=["wpiutil-cpp"],
    )
    _cc_dependency(group, "wpinet", has_jni=True, dependencies=["wpiutil-cpp"])
    _cc_dependency(
        group,
        "wpimath",
        has_jni=True,
        dependencies=["wpiutil-cpp", "telemetry-cpp", "tunables-cpp"],
    )
    _cc_dependency(
        group, "apriltag", has_jni=True, dependencies=["wpiutil-cpp", "wpimath-cpp"]
    )
    _cc_dependency(
        group,
        "fields",
        has_jni=False,
        dependencies=["wpiutil-cpp", "wpimath-cpp"],
    )
    _cc_dependency(
        group,
        "ntcore",
        has_jni=True,
        dependencies=["wpiutil-cpp", "wpinet-cpp", "datalog-cpp"],
    )
    _cc_dependency(
        group,
        "hal",
        has_jni=True,
        dependencies=["wpiutil-cpp", "ntcore-cpp", "datalog-cpp", "wpinet-cpp"],
        artifact_install_name="wpiHal",
    )
    _cc_dependency(
        group,
        "cscore",
        has_jni=True,
        dependencies=["wpiutil-cpp", "wpinet-cpp", "opencv-cpp"],
    )
    _cc_dependency(
        group,
        "wpilibc",
        has_jni=False,
        dependencies=[
            "wpiutil-cpp",
            "wpimath-cpp",
            "ntcore-cpp",
            "hal-cpp",
            "datalog-cpp",
            "wpinet-cpp",
            "telemetry-cpp",
            "tunables-cpp",
        ],
    )
    _cc_dependency(
        group,
        "cameraserver",
        has_jni=False,
        dependencies=[
            "wpiutil-cpp",
            "cscore-cpp",
            "ntcore-cpp",
            "wpinet-cpp",
            "opencv-cpp",
            "wpilibc-cpp",
        ],
    )
    _cc_dependency(
        group,
        "drivers",
        has_jni=False,
        dependencies=[
            "wpiutil-cpp",
            "wpimath-cpp",
            "ntcore-cpp",
            "hal-cpp",
            "telemetry-cpp",
            "wpilibc-cpp",
        ],
    )
    _cc_dependency(
        group,
        "commandsv2",
        has_jni=False,
        dependencies=[
            "wpiutil-cpp",
            "wpimath-cpp",
            "ntcore-cpp",
            "hal-cpp",
            "wpilibc-cpp",
            "wpinet-cpp",
            "telemetry-cpp",
            "tunables-cpp",
        ],
    )

    _cc_dependency(
        group,
        "romiVendordep",
        has_jni=False,
        dependencies=[
            "hal-cpp",
            "wpilibc-cpp",
            "telemetry-cpp",
        ],
    )

    _cc_dependency(
        group,
        "xrpVendordep",
        has_jni=False,
        dependencies=[
            "hal-cpp",
            "wpilibc-cpp",
        ],
    )

    _java_dependency(group, "annotations", group_id=f"org.wpilib", dependencies=[])

    _java_dependency(
        group,
        "wpiutil",
        dependencies=["wpiutil-cpp"],
        maven_deps=[
            ("io.avaje:avaje-jsonb", "3.16"),
            ("us.hebi.quickbuf:quickbuf-runtime", "1.4"),
        ],
    )
    _java_dependency(
        group, "wpinet", dependencies=["wpiutil-java", "wpiutil-cpp", "wpinet-cpp"]
    )
    _java_dependency(
        group, "datalog", dependencies=["wpiutil-java", "wpiutil-cpp", "datalog-cpp"]
    )
    _java_dependency(group, "telemetry", dependencies=["wpiutil-java", "wpiutil-cpp"])
    _java_dependency(group, "tunables", dependencies=["wpiutil-java", "wpiutil-cpp"])
    _java_dependency(group, "wpiunits", dependencies=[])
    _java_dependency(
        group,
        "wpimath",
        dependencies=[
            "annotations-java",
            "telemetry-java",
            "tunables-java",
            "wpiunits-java",
            "wpiutil-java",
            "wpiutil-cpp",
            "wpimath-cpp",
        ],
        maven_deps=[
            ("io.avaje:avaje-jsonb", "3.16"),
            ("org.ejml:ejml-java9module", "0.46.0"),
        ],
    )
    _java_dependency(
        group,
        "apriltag",
        dependencies=["wpimath-java", "apriltag-cpp", "opencv-java", "opencv-cpp"],
    )
    _java_dependency(
        group, "hal", dependencies=["wpiutil-java", "wpiutil-cpp", "hal-cpp"]
    )
    _java_dependency(
        group,
        "ntcore",
        dependencies=["datalog-java", "wpiutil-java", "wpiutil-cpp", "ntcore-cpp"],
    )

    _java_dependency(
        group,
        "cscore",
        dependencies=[
            "wpiutil-java",
            "wpiutil-cpp",
            "cscore-cpp",
            "opencv-cpp",
            "opencv-java",
        ],
    )
    _java_dependency(
        group,
        "wpilibj",
        dependencies=[
            "wpiutil-cpp",
            "wpiutil-java",
            "wpimath-cpp",
            "wpimath-java",
            "ntcore-cpp",
            "ntcore-java",
            "hal-cpp",
            "hal-java",
            "datalog-java",
            "telemetry-java",
            "tunables-java",
            "wpiunits-java",
        ],
    )
    _java_dependency(
        group,
        "epilogue-runtime",
        group_id="org.wpilib.epilogue",
        dependencies=["wpilibj-java", "telemetry-java", "wpiunits-java"],
    )
    _java_dependency(
        group,
        "cameraserver",
        dependencies=[
            "wpiutil-java",
            "wpiutil-cpp",
            "cscore-cpp",
            "cscore-java",
            "ntcore-java",
            "ntcore-cpp",
            "hal-cpp",
            "hal-java",
            "opencv-cpp",
            "opencv-java",
            "wpilibj-java",
        ],
    )
    _java_dependency(
        group,
        "drivers",
        dependencies=[
            "wpiutil-cpp",
            "wpiutil-java",
            "wpimath-cpp",
            "wpimath-java",
            "ntcore-cpp",
            "ntcore-java",
            "hal-cpp",
            "hal-java",
            "wpilibj-java",
            "annotations-java",
            "telemetry-java",
            "wpiunits-java",
        ],
    )
    _java_dependency(
        group,
        "commandsv2",
        dependencies=[
            "wpiutil-cpp",
            "wpiutil-java",
            "wpimath-cpp",
            "wpimath-java",
            "ntcore-cpp",
            "ntcore-java",
            "hal-cpp",
            "hal-java",
            "wpilibj-java",
            "annotations-java",
            "telemetry-java",
            "tunables-java",
            "wpiunits-java",
        ],
    )
    _java_dependency(
        group,
        "commandsv3",
        group_id="org.wpilib",
        dependencies=[
            "wpiutil-cpp",
            "wpiutil-java",
            "wpimath-cpp",
            "wpimath-java",
            "ntcore-cpp",
            "ntcore-java",
            "hal-cpp",
            "hal-java",
            "wpilibj-java",
            "annotations-java",
            "tunables-java",
            "wpiunits-java",
        ],
    )
    _java_dependency(
        group,
        "epilogue-processor",
        group_id="org.wpilib.epilogue",
        dependencies=["epilogue-runtime-java"],
    )

    _java_dependency(
        group,
        "fields",
        dependencies=["wpiutil-java", "wpiutil-cpp", "wpimath-java", "wpimath-cpp"],
        maven_deps=[
            ("io.avaje:avaje-jsonb", "3.16"),
        ],
    )

    _java_dependency(
        group,
        "romiVendordep",
        dependencies=["hal-java", "wpilibj-java"],
    )
    _java_dependency(
        group,
        "xrpVendordep",
        dependencies=["hal-java", "wpilibj-java"],
    )

    _halsim_dependency(
        group,
        "halsim_ds_socket",
        dependencies=["hal-cpp", "wpinet-cpp", "wpiutil-cpp", "mrclib-cpp"],
    )
    _halsim_dependency(
        group,
        "halsim_gui",
        dependencies=[
            "hal-cpp",
            "wpimath-cpp",
            "wpiutil-cpp",
            "ntcore-cpp",
        ],
    )
    _halsim_dependency(
        group, "halsim_ws_client", dependencies=["hal-cpp", "wpinet-cpp", "wpiutil-cpp"]
    )
    _halsim_dependency(
        group, "halsim_ws_server", dependencies=["hal-cpp", "wpinet-cpp", "wpiutil-cpp"]
    )
    _halsim_dependency(
        group, "halsim_xrp", dependencies=["hal-cpp", "wpinet-cpp", "wpiutil-cpp"]
    )

    _executable_tool(group, "DataLogTool", lower_target_name=True)
    _executable_tool(group, "FilterDesigner", lower_target_name=True)
    _executable_tool(group, "Glass", lower_target_name=True)
    _executable_tool(group, "OutlineViewer", lower_target_name=True)
    _executable_tool(group, "SysId", lower_target_name=True)
    _executable_tool(group, "wpical", lower_target_name=True)

    return group


if __name__ == "__main__":
    get_allwpilib_dependencies()
