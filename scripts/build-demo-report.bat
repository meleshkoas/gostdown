call %~dp0\config.bat

powershell.exe ^
-command %~dp0\build.ps1 ^
-md %SOURCES_DIR%\demo-report-beginning.md,%SOURCES_DIR%\demo-main.md,%SOURCES_DIR%\demo-report-end.md ^
-template %TEMPLATES_DIR%\demo-template-report.docx ^
-resourcePath %SOURCES_DIR% ^
-bib %SOURCES_DIR%\demo.bib ^
-csl %TEMPLATES_DIR%\gost-r-7-0-5-2008-numeric-iaa.csl ^
-docx %BUILD_DIR%\demo-report.docx ^
-pdf %BUILD_DIR%\demo-report.pdf ^
-embedfonts ^
-counters
