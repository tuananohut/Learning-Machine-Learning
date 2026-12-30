@echo off

if not exist build mkdir build
pushd build

double.exe
gates.exe
xor.exe

popd
