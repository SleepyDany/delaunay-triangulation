echo off

set ProjectPath=%~dp0
set ThirdPartyPath=%ProjectPath%/ThirdParty

echo --- Clean DelaunayTriangulation project files ----------
echo .

call %ThirdPartyPath%/premake/premake5.exe --file=%ProjectPath%/ProjectScript.lua clean

echo .
echo --- Cleaning complete -----------------------------------