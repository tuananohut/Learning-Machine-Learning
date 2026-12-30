@echo off

if not exist build mkdir build
pushd build

cl /W4 /nologo ..\double.c /Fedouble.exe
cl /W4 /nologo ..\gates.c /Fegates.exe
cl /W4 /nologo ..\xor.c /Fexor.exe

popd
