const std = @import("std");

// This package has no source to build -- it exists so `b.dependency(...)`
// can fetch and pin the prebuilt dxcompiler/spirv_cross binaries and their
// headers, the same way SDL3/freetype are fetched as zig packages. Callers
// use `dep.path("macos/lib/dxcompiler.dylib")` etc. directly.
pub fn build(_: *std.Build) void {}
