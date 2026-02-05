# Useful Batch Files

Windows batch files for productivity. Place these in a directory in your PATH (e.g., `%LOCALAPPDATA%\Microsoft\WindowsApps\`).

## Files

### `ccdsp.cmd`
Shortcut to run Claude Code with `--dangerously-skip-permissions --resume` flags.

```
ccdsp
```

### `wstart.bat`
Opens Windows Terminal with 4 PowerShell panes in a 2x2 grid layout.

```
wstart           # All panes in %USERPROFILE%\claude
wstart myproject # All panes in %USERPROFILE%\claude\myproject
```

Layout:
```
[top-left]    | [top-right]
--------------+-------------
[bottom-left] | [bottom-right]
```

## Installation

Copy the batch files to a directory in your PATH:

```cmd
copy *.bat %LOCALAPPDATA%\Microsoft\WindowsApps\
copy *.cmd %LOCALAPPDATA%\Microsoft\WindowsApps\
```
