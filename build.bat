@echo off

echo Searching for Visual Studio...
for /f "tokens=*" %%i in ('"%ProgramFiles(x86)%\Microsoft Visual Studio\Installer\vswhere.exe" -latest -property installationPath') do set VS_PATH=%%i

if not exist "%VS_PATH%" (
    echo ERROR: Could not find Visual Studio 
    pause
    exit /b 1
)

echo VS found: %VS_PATH%
call "%VS_PATH%\VC\Auxiliary\Build\vcvarsall.bat" x64

if not exist build mkdir build
pushd build

cl /W4 /nologo ..\double.c /Fedouble.exe
cl /W4 /nologo ..\gates.c /Fegates.exe
cl /W4 /nologo ..\xor.c /Fexor.exe

popd
