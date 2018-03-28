call %~dp0\config.bat

pandoc.exe ^
%SOURCES_DIR%\demo-report-beginning.md %SOURCES_DIR%\demo-main.md %SOURCES_DIR%\demo-report-end.md ^
-o %BUILD_DIR%\demo-report-raw.docx ^
--resource-path %SOURCES_DIR% ^
--filter pandoc-crossref ^
--filter pandoc-citeproc ^
--reference-doc %TEMPLATES_DIR%\demo-template-report.docx ^
--bibliography %SOURCES_DIR%\demo.bib ^
--csl %TEMPLATES_DIR%\gost-r-7-0-5-2008-numeric-iaa.csl
