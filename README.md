# win-sysinfo (x86-64 NASM)

Minimal ~2.5 KB Windows x64 GUI popup written in NASM assembly using Win32 APIs (`kernel32.lib` + `user32.lib`) to display the computer's host name (`sysinfo.exe`).

## Building & Usage (Windows x64)

```bat
build.bat
sysinfo.exe
```

Uses `nasm -f win64` + MSVC `link.exe`.
