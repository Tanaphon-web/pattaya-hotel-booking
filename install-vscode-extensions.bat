@echo off
echo Installing VS Code Extensions for Pattaya Hotel Booking Project
echo ==================================================================
echo.

REM Check if code command is available
where code >nul 2>nul
if %errorlevel% neq 0 (
    echo ERROR: VS Code CLI not found!
    echo Please install VS Code first: https://code.visualstudio.com/
    echo.
    echo After installation:
    echo   1. Restart terminal
    echo   2. Run this script again
    pause
    exit /b 1
)

echo Installing essential extensions...
echo.

REM Docker
call :install_extension "ms-azuretools.vscode-docker"

REM Git
call :install_extension "eamodio.gitlens"
call :install_extension "mhutchie.git-graph"

REM JavaScript/Node.js
call :install_extension "dbaeumer.vscode-eslint"
call :install_extension "esbenp.prettier-vscode"
call :install_extension "christian-kohler.npm-intellisense"
call :install_extension "christian-kohler.path-intellisense"

REM Database
call :install_extension "cweijan.vscode-mysql-client2"
call :install_extension "mtxr.sqltools"
call :install_extension "mtxr.sqltools-driver-mysql"

REM Markdown
call :install_extension "yzhang.markdown-all-in-one"
call :install_extension "shd101wyy.markdown-preview-enhanced"

REM Remote Development
call :install_extension "ms-vscode-remote.remote-containers"

REM Productivity
call :install_extension "formulahendry.auto-rename-tag"
call :install_extension "oderwat.indent-rainbow"
call :install_extension "ritwickdey.LiveServer"

REM Jenkins/Groovy
call :install_extension "nikolovegor.vscode-groovy"

echo.
echo ==================================================================
echo Installation Complete!
echo ==================================================================
echo.
echo Next steps:
echo   1. Restart VS Code
echo   2. Open project: code .
echo   3. Configure extensions as needed
echo.
pause
exit /b 0

:install_extension
echo Installing %~1...
code --install-extension %~1 --force >nul 2>&1
if %errorlevel% equ 0 (
    echo   - Installed successfully
) else (
    echo   - Already installed or failed
)
goto :eof
