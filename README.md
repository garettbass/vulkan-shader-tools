# vulkan-shader-tools

Prebuilt `dxcompiler` (Microsoft DirectXShaderCompiler) and `spirv_cross`
(Khronos SPIRV-Cross) binaries, plus their public headers, extracted from
the LunarG Vulkan SDK 1.4.321.1 installer. Packaged as a fetchable zig
dependency (`build.zig.zon` + a no-op `build.zig`) so consumers can do:

```zig
const vulkan_shader_tools = b.dependency("vulkan_shader_tools", .{});
// vulkan_shader_tools.path("macos/lib/dxcompiler.dylib")
// vulkan_shader_tools.path("windows/x86_64/lib/dxcompiler.dll")
// vulkan_shader_tools.path("include") -- dxc/, shaderc/, spirv_cross/ headers
```

without installing the full Vulkan SDK or building DXC/SPIRV-Cross from
source (DXC embeds an LLVM fork; building it from source is a heavy,
slow addition most consumers don't want).

## Contents

- `macos/lib/{dxcompiler.dylib,spirv_cross.dylib}`
- `windows/{x86_64,aarch64}/lib/{dxcompiler.dll,spirv_cross.dll}`
- `include/{dxc,shaderc,spirv_cross}/*.h,*.hpp` (platform-independent)

No Linux binaries yet -- add `linux/x86_64/lib/*.so` (and
`linux/aarch64/lib/*.so` if needed) extracted the same way from the Linux
Vulkan SDK tarball when that platform is needed.

## Updating

When bumping the Vulkan SDK version this is extracted from: update
`.version` in `build.zig.zon` to match, re-extract the binaries/headers
listed above, and re-tag/re-release.

## License

These binaries are built from Microsoft's DirectXShaderCompiler
(Apache License 2.0 with LLVM Exceptions) and Khronos Group's
SPIRV-Cross (Apache License 2.0), as redistributed by LunarG in the
Vulkan SDK. No license/notice files were bundled alongside the binaries
in the SDK installer this was extracted from -- check LunarG's Vulkan SDK
license terms and the upstream projects' license/attribution
requirements before redistributing further.
