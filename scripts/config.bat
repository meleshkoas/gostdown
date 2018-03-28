@echo off

: %~dp0 is the path of the directory containing the currently running script.
:   It is here so that the scripts could be run from anywhere.

set SOURCES_DIR=%~dp0\..\src
set TEMPLATES_DIR=%~dp0\..\templates
set BUILD_DIR=%~dp0\..\build

if not exist %BUILD_DIR% mkdir %BUILD_DIR%