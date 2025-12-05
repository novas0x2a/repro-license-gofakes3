load("@rules_license//rules_gathering:generate_sbom.bzl", "generate_sbom")
load("@rules_python//python:defs.bzl", "py_test")

def _version_test(name, bazel_targets, go_package, expected_version, **kw):
    generate_sbom(
        name = name + "_sbom",
        out = name + "_sbom.spdx",
        deps = bazel_targets,
        **kw
    )

    native.filegroup(
        name = name + "_licenses",
        srcs = [name + "_sbom"],
        output_group = "licenses_file",
    )

    py_test(
        name = name + "_version_test",
        size = "small",
        srcs = [
            "//:version_test.py",
        ],
        data = [
            name + "_licenses",
        ],
        env = {
            "EXPECTED_VERSION": expected_version,
            "LICENSES_FILE": "$(rlocationpath " + name + "_licenses)",
            "PACKAGE_NAME": go_package,
        },
        main = "version_test.py",
        deps = [
            "@rules_python//python/runfiles",
        ],
        **kw
    )

version_test = macro(
    inherit_attrs = "common",
    attrs = {
        "go_package": attr.string(
            doc = "package name to look for in the licenses",
            mandatory = True,
            configurable = False,
        ),
        "bazel_targets": attr.label_list(
            doc = "bazel's name for the package to use as the root of the search",
            mandatory = True,
        ),
        "expected_version": attr.string(
            doc = "what version should the package be?",
            mandatory = True,
            configurable = False,
        ),
    },
    implementation = _version_test,
)
