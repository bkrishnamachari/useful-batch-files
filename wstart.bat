@echo off
REM Open Windows Terminal with 4 PowerShell panes in a 2x2 grid layout
REM
REM Usage: wstart.bat [subdirectory]
REM   No args:  all panes start in %USERPROFILE%\claude
REM   With arg: all panes start in %USERPROFILE%\claude\<subdirectory>
REM
REM Layout:
REM   [top-left]    | [top-right]
REM   --------------+-------------
REM   [bottom-left] | [bottom-right]

set "BASEDIR=%USERPROFILE%\claude"
if "%~1"=="" (
    set "STARTDIR=%BASEDIR%"
) else (
    set "STARTDIR=%BASEDIR%\%~1"
)

wt -d "%STARTDIR%" powershell -NoExit -Command cls ; split-pane -H -d "%STARTDIR%" powershell -NoExit -Command cls ; split-pane -V -d "%STARTDIR%" powershell -NoExit -Command cls ; move-focus up ; split-pane -V -d "%STARTDIR%" powershell -NoExit -Command cls
