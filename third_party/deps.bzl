"""Module extension for non-BCR dependencies."""

load("@bazel_tools//tools/build_defs/repo:http.bzl", "http_archive")

def _non_bcr_deps_impl(ctx):
    # Chromium sysroot for aarch64 cross-compilation
    http_archive(
        name = "sysroot_linux_aarch64",
        url = "https://commondatastorage.googleapis.com/chrome-linux-sysroot/toolchain/4fb3dc669a4c8347b1dc7c2ca94f12074da0b6e7/debian_bullseye_arm64_sysroot.tar.xz",
        sha256 = "d303cf3faf7804c9dd24c9b6b167d0345d41d7571c94f8cade5bcc69e109e606",
        build_file = "//third_party:BUILD.sysroot.bazel",
    )

    http_archive(
        name = "flatbuffers",
        url = "https://github.com/google/flatbuffers/archive/refs/tags/v23.5.26.tar.gz",
        strip_prefix = "flatbuffers-23.5.26",
        sha256 = "1cce06b17cddd896b6d73cc047e36a254fb8df4d7ea18a46acf16c4c0cd3f3f3",
        build_file = "//third_party:BUILD.flatbuffers.bazel",
    )

    http_archive(
        name = "onnx",
        url = "https://github.com/onnx/onnx/archive/refs/tags/v1.20.1.tar.gz",
        strip_prefix = "onnx-1.20.1",
        sha256 = "9bcd6473c689b1ac3aeba8df572891756e01c1a151ae788df5cbc7a4499e5db5",
        build_file = "//third_party:BUILD.onnx.bazel",
    )

    http_archive(
        name = "safeint",
        url = "https://github.com/dcleblanc/SafeInt/archive/refs/tags/3.0.28.tar.gz",
        strip_prefix = "SafeInt-3.0.28",
        sha256 = "d6b164bcea92a746e4d44132e505c7ab1816d1089ba99ebc674ccd4b70262ed5",
        build_file = "//third_party:BUILD.safeint.bazel",
    )

    http_archive(
        name = "date",
        url = "https://github.com/HowardHinnant/date/archive/refs/tags/v3.0.1.tar.gz",
        strip_prefix = "date-3.0.1",
        sha256 = "7a390f200f0ccd207e8cff6757e04817c1a0aec3e327b006b7eb451c57ee3538",
        build_file = "//third_party:BUILD.date.bazel",
    )

    http_archive(
        name = "psimd",
        url = "https://github.com/Maratyszcza/psimd/archive/072586a71b55b7f8c584153d223e95687148a900.tar.gz",
        strip_prefix = "psimd-072586a71b55b7f8c584153d223e95687148a900",
        sha256 = "f6c4dab91ae9a03b3019e7cab0572743afd0e1b6e75b97fcca50259c737c924e",
        build_file = "//third_party:BUILD.psimd.bazel",
    )

    http_archive(
        name = "cudnn",
        url = "https://developer.download.nvidia.com/compute/cudnn/redist/cudnn/linux-x86_64/cudnn-linux-x86_64-9.8.0.87_cuda12-archive.tar.xz",
        strip_prefix = "cudnn-linux-x86_64-9.8.0.87_cuda12-archive",
        sha256 = "321b9b33bb1287404d93d5672d352f16feabc4b220ac6ae0b86e4b27f257dcf4",
        build_file = "//third_party:BUILD.cudnn.bazel",
    )

    http_archive(
        name = "cudnn_aarch64",
        url = "https://developer.download.nvidia.com/compute/cudnn/redist/cudnn/linux-aarch64/cudnn-linux-aarch64-9.8.0.87_cuda12-archive.tar.xz",
        strip_prefix = "cudnn-linux-aarch64-9.8.0.87_cuda12-archive",
        build_file = "//third_party:BUILD.cudnn.bazel",
    )

    http_archive(
        name = "cutlass",
        url = "https://github.com/NVIDIA/cutlass/archive/refs/tags/v4.2.1.tar.gz",
        strip_prefix = "cutlass-4.2.1",
        sha256 = "a4513ba33ae82fd754843c6d8437bee1ac71a6ef1c74df886de2338e3917d4df",
        build_file = "//third_party:BUILD.cutlass.bazel",
    )

    http_archive(
        name = "tensorrt",
        url = "https://developer.download.nvidia.com/compute/machine-learning/tensorrt/10.8.0/tars/TensorRT-10.8.0.43.Linux.x86_64-gnu.cuda-12.8.tar.gz",
        strip_prefix = "TensorRT-10.8.0.43",
        sha256 = "577d6d8af538153414b9867c666b4f65852fc2eb1e7c0ea3a206e5fafbc7d49e",
        build_file = "//third_party:BUILD.tensorrt.bazel",
    )

    http_archive(
        name = "tensorrt_aarch64",
        url = "https://developer.download.nvidia.com/compute/machine-learning/tensorrt/10.8.0/tars/TensorRT-10.8.0.43.Linux.aarch64-gnu.cuda-12.8.tar.gz",
        strip_prefix = "TensorRT-10.8.0.43",
        build_file = "//third_party:BUILD.tensorrt.bazel",
    )

    http_archive(
        name = "cudnn_frontend",
        url = "https://github.com/NVIDIA/cudnn-frontend/archive/refs/tags/v1.12.0.tar.gz",
        strip_prefix = "cudnn-frontend-1.12.0",
        sha256 = "a0651e01a805063c17cc6251fe88e04529207184ed8909b7cb2dc264332b6388",
        build_file = "//third_party:BUILD.cudnn_frontend.bazel",
    )

non_bcr_deps = module_extension(
    implementation = _non_bcr_deps_impl,
)
