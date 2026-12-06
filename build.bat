@echo off
setlocal
set "NASM=C:\Program Files\NASM\nasm.exe"
set "LINKER=C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\VC\Tools\MSVC\14.44.35207\bin\Hostx64\x64\link.exe"
set "SDKLIB=C:\Program Files (x86)\Windows Kits\10\Lib\10.0.26100.0\um\x64"

"%NASM%" -f win64 "%~dp0sysinfo.asm" -o "%~dp0sysinfo.obj" || exit /b 1
"%LINKER%" /nologo /subsystem:windows /entry:main "%~dp0sysinfo.obj" /LIBPATH:"%SDKLIB%" kernel32.lib user32.lib /out:"%~dp0sysinfo.exe" || exit /b 1
del "%~dp0sysinfo.obj"
echo Built: %~dp0sysinfo.exe
