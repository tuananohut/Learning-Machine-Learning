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

popd
