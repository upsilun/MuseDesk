@echo off
setlocal
cd /d "%~dp0"
"%SystemRoot%\Microsoft.NET\Framework64\v4.0.30319\csc.exe" /nologo /target:winexe /platform:x64 /optimize+ /codepage:65001 /out:MuseDesk.exe /r:System.Windows.Forms.dll /r:System.Drawing.dll /r:System.Management.dll MuseDesk.cs
exit /b %errorlevel%
