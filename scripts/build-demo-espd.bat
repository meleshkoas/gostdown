call %~dp0\config.bat

powershell.exe ^
-command %~dp0\build.ps1 ^
-md %SOURCES_DIR%\demo-espd-beginning.md,%SOURCES_DIR%\demo-main.md,%SOURCES_DIR%\demo-espd-end.md ^
-template %TEMPLATES_DIR%\demo-template-espd.docx ^
-resourcePath %SOURCES_DIR% ^
-bib %SOURCES_DIR%\demo.bib ^
-csl %TEMPLATES_DIR%\gost-r-7-0-5-2008-numeric-iaa.csl ^
-docx %BUILD_DIR%\demo-espd.docx ^
-pdf %BUILD_DIR%\demo-espd.pdf ^
-embedfonts