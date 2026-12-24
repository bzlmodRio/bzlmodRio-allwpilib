load("@bazel_tools//tools/build_defs/repo:jvm.bzl", "jvm_maven_import_external")

def __setup_bzlmodrio_allwpilib_java_dependencies(mctx):
    jvm_maven_import_external(
        name = "org_wpilib_annotations_java",
        artifact = "org.wpilib:annotations-java:2027.1-1.0-beta",
        artifact_sha256 = "02b168bcb0d77e92a30086d3ed4aa5705ff4ebb9f3d211964ae776d995ac42f4",
        server_urls = ["https://frcmaven.wpi.edu/artifactory/release"],
    )
    jvm_maven_import_external(
        name = "org_wpilib_wpiutil_wpiutil_java",
        artifact = "org.wpilib.wpiutil:wpiutil-java:2027.1-1.0-beta",
        artifact_sha256 = "8450b222077272c5c19efc5e0966dbb60c75d92471825b7e632d7586b86f48fd",
        server_urls = ["https://frcmaven.wpi.edu/artifactory/release"],
    )
    jvm_maven_import_external(
        name = "org_wpilib_wpinet_wpinet_java",
        artifact = "org.wpilib.wpinet:wpinet-java:2027.1-1.0-beta",
        artifact_sha256 = "5f162a4cee9c18101edbf49f15b51550fd6dae54d7825e22f5efeceac8df2f07",
        server_urls = ["https://frcmaven.wpi.edu/artifactory/release"],
    )
    jvm_maven_import_external(
        name = "org_wpilib_datalog_datalog_java",
        artifact = "org.wpilib.datalog:datalog-java:2027.1-1.0-beta",
        artifact_sha256 = "d3405f2fd839cf5a4603cedf2e9065ddca4b46889b7c0272e2ecefd5ba83b1ec",
        server_urls = ["https://frcmaven.wpi.edu/artifactory/release"],
    )
    jvm_maven_import_external(
        name = "org_wpilib_telemetry_telemetry_java",
        artifact = "org.wpilib.telemetry:telemetry-java:2027.1-1.0-beta",
        artifact_sha256 = "fcbed7b77d1b52a7b94ae52645d2a7318effdfc52d0405ff2542e8a2d50abec8",
        server_urls = ["https://frcmaven.wpi.edu/artifactory/release"],
    )
    jvm_maven_import_external(
        name = "org_wpilib_tunables_tunables_java",
        artifact = "org.wpilib.tunables:tunables-java:2027.1-1.0-beta",
        artifact_sha256 = "ce96d5a90524ae8ed6a7627f73edab9309b94d75e7f3d727a6df492f108fa351",
        server_urls = ["https://frcmaven.wpi.edu/artifactory/release"],
    )
    jvm_maven_import_external(
        name = "org_wpilib_wpiunits_wpiunits_java",
        artifact = "org.wpilib.wpiunits:wpiunits-java:2027.1-1.0-beta",
        artifact_sha256 = "406b26dd41e5e913e5af5cdff8f6bbe99b3a11fc2ab19aa49ac2de7f10bf1855",
        server_urls = ["https://frcmaven.wpi.edu/artifactory/release"],
    )
    jvm_maven_import_external(
        name = "org_wpilib_wpimath_wpimath_java",
        artifact = "org.wpilib.wpimath:wpimath-java:2027.1-1.0-beta",
        artifact_sha256 = "7f57117bde2dc3399213aa4566253dac597ba521aed6857c4440f4447037c337",
        server_urls = ["https://frcmaven.wpi.edu/artifactory/release"],
    )
    jvm_maven_import_external(
        name = "org_wpilib_apriltag_apriltag_java",
        artifact = "org.wpilib.apriltag:apriltag-java:2027.1-1.0-beta",
        artifact_sha256 = "23bbdb3c43b3aa67416283b0677b0e4de7282bd8b606156a5fd2682a3947266e",
        server_urls = ["https://frcmaven.wpi.edu/artifactory/release"],
    )
    jvm_maven_import_external(
        name = "org_wpilib_hal_hal_java",
        artifact = "org.wpilib.hal:hal-java:2027.1-1.0-beta",
        artifact_sha256 = "2d1109f3ce41ed4a898b718ee169cbf772b2d69b62151ff129910a726ca1d947",
        server_urls = ["https://frcmaven.wpi.edu/artifactory/release"],
    )
    jvm_maven_import_external(
        name = "org_wpilib_ntcore_ntcore_java",
        artifact = "org.wpilib.ntcore:ntcore-java:2027.1-1.0-beta",
        artifact_sha256 = "852abca93a57d6ea002139434fe0710ee4579035d55d212aa07e59dc99762b41",
        server_urls = ["https://frcmaven.wpi.edu/artifactory/release"],
    )
    jvm_maven_import_external(
        name = "org_wpilib_cscore_cscore_java",
        artifact = "org.wpilib.cscore:cscore-java:2027.1-1.0-beta",
        artifact_sha256 = "3ae5eef8abc512bba499267f046a2c0cba179b91f10126160563bde0b6b84f84",
        server_urls = ["https://frcmaven.wpi.edu/artifactory/release"],
    )
    jvm_maven_import_external(
        name = "org_wpilib_wpilibj_wpilibj_java",
        artifact = "org.wpilib.wpilibj:wpilibj-java:2027.1-1.0-beta",
        artifact_sha256 = "48f18d22f1cd87a0b884b651a026fce8e0b4eccd8dbe6238944d625acb10cb93",
        server_urls = ["https://frcmaven.wpi.edu/artifactory/release"],
    )
    jvm_maven_import_external(
        name = "org_wpilib_epilogue_epilogue_runtime_java",
        artifact = "org.wpilib.epilogue:epilogue-runtime-java:2027.1-1.0-beta",
        artifact_sha256 = "4f370c2b62df646f2335ca5b4e8c25de5d10e08b52a6f4b2be4ca710c1c2cb73",
        server_urls = ["https://frcmaven.wpi.edu/artifactory/release"],
    )
    jvm_maven_import_external(
        name = "org_wpilib_cameraserver_cameraserver_java",
        artifact = "org.wpilib.cameraserver:cameraserver-java:2027.1-1.0-beta",
        artifact_sha256 = "21ee100fca1734d178b53591ede274843e4436325d0817cb502463f0ca4070f1",
        server_urls = ["https://frcmaven.wpi.edu/artifactory/release"],
    )
    jvm_maven_import_external(
        name = "org_wpilib_drivers_drivers_java",
        artifact = "org.wpilib.drivers:drivers-java:2027.1-1.0-beta",
        artifact_sha256 = "c268453937fb6006b5a485a6aa046f47bb3ead8990eb35a46c6f6a7aea301e65",
        server_urls = ["https://frcmaven.wpi.edu/artifactory/release"],
    )
    jvm_maven_import_external(
        name = "org_wpilib_commandsv2_commandsv2_java",
        artifact = "org.wpilib.commandsv2:commandsv2-java:2027.1-1.0-beta",
        artifact_sha256 = "990066675adcbea49df5323e1a7953c317e453c4e96fcfbf264ef03eb346b65d",
        server_urls = ["https://frcmaven.wpi.edu/artifactory/release"],
    )
    jvm_maven_import_external(
        name = "org_wpilib_commandsv3_java",
        artifact = "org.wpilib:commandsv3-java:2027.1-1.0-beta",
        artifact_sha256 = "4b157264420b30c2c592147d0a9c461f7bad91621ef63099d06910aa08f1f8ff",
        server_urls = ["https://frcmaven.wpi.edu/artifactory/release"],
    )
    jvm_maven_import_external(
        name = "org_wpilib_epilogue_epilogue_processor_java",
        artifact = "org.wpilib.epilogue:epilogue-processor-java:2027.1-1.0-beta",
        artifact_sha256 = "bf9d982c3ed7d8bc4d49c1820f73c1852633e8bfbdb439a5bacb41d5d0e8e471",
        server_urls = ["https://frcmaven.wpi.edu/artifactory/release"],
    )
    jvm_maven_import_external(
        name = "org_wpilib_fields_fields_java",
        artifact = "org.wpilib.fields:fields-java:2027.1-1.0-beta",
        artifact_sha256 = "45a5dff5a170b4e03bb90f78ecc6dd08376f768d98ffa0f1d390afd7475b319c",
        server_urls = ["https://frcmaven.wpi.edu/artifactory/release"],
    )
    jvm_maven_import_external(
        name = "org_wpilib_romivendordep_romivendordep_java",
        artifact = "org.wpilib.romiVendordep:romiVendordep-java:2027.1-1.0-beta",
        artifact_sha256 = "7ebb808a1406b8ecfde6da7191e84802cb2493563b681954d11741a9980a6b54",
        server_urls = ["https://frcmaven.wpi.edu/artifactory/release"],
    )
    jvm_maven_import_external(
        name = "org_wpilib_xrpvendordep_xrpvendordep_java",
        artifact = "org.wpilib.xrpVendordep:xrpVendordep-java:2027.1-1.0-beta",
        artifact_sha256 = "8fe7a614883cdfd5eb16e0684a158cc5dd210ecd28c10b9295922efb83e04028",
        server_urls = ["https://frcmaven.wpi.edu/artifactory/release"],
    )

    return mctx.extension_metadata(
        reproducible = True,
    )

setup_bzlmodrio_allwpilib_java_dependencies = module_extension(
    __setup_bzlmodrio_allwpilib_java_dependencies,
)
