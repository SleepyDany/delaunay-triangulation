@echo off

set ProjectPath=%~dp0
set ThirdPartyPath=%ProjectPath%/ThirdParty
set ToolsPath=%ProjectPath%/Tools

echo --- Generate DelaunayTriangulation project files ----------
echo:

call %ThirdPartyPath%/premake/premake5.exe --file=%ProjectPath%/ProjectScript.lua vs2022

echo:
echo --- Generation complete -----------------------------------

pause