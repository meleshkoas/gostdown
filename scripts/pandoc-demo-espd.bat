call %~dp0\config.bat

pandoc.exe ^
%SOURCES_DIR%\demo-espd-beginning.md %SOURCES_DIR%\demo-main.md %SOURCES_DIR%\demo-espd-end.md ^
-o %BUILD_DIR%\demo-espd-raw.docx ^
--resource-path %SOURCES_DIR% ^
--filter pandoc-crossref ^
--filter pandoc-citeproc ^
--reference-doc %TEMPLATES_DIR%\demo-template-espd.docx ^
--bibliography %SOURCES_DIR%\demo.bib ^
--csl %TEMPLATES_DIR%\gost-r-7-0-5-2008-numeric-iaa.csl
