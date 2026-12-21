load("@rules_cc//cc/common:cc_info.bzl", "CcInfo")

def _cc_headers_impl(ctx):
    return [CcInfo(compilation_context = ctx.attr.dep[CcInfo].compilation_context)]

cc_headers = rule(
    implementation = _cc_headers_impl,
    attrs = {
        "dep": attr.label(mandatory = True, providers = [CcInfo]),
    },
    doc = "Forwards the headers of a C++ target, without linking anything.",
)
