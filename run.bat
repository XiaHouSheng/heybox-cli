@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

set "BASE=%~dp0"
set "GIT=%BASE%mingit_runtime\cmd\git.exe"
set "REPO_URL=https://github.com/XiaHouSheng/heybox-core.git"
set "SRC_DIR=%BASE%heybox-core"
set "DEFAULT_ENV=%BASE%\.env"

if not exist "%BASE%caches\logs\"      md "%BASE%caches\logs"
if not exist "%BASE%caches\msg\"      md "%BASE%caches\msg"
if not exist "%BASE%addons\"         md "%BASE%addons"
if not exist "%BASE%caches\msg\dedup.json" echo. 2>"%BASE%caches\msg\dedup.json"

if not exist "%BASE%mingit_runtime\cmd\git.exe" (
    if exist "%BASE%mingit_runtime.zip" (
        echo [INFO] 解压 mingit_runtime.zip ...
        powershell -Command "Expand-Archive -Path '%BASE%mingit_runtime.zip' -DestinationPath '%BASE%mingit_runtime/' -Force"
        if !ERRORLEVEL! neq 0 (
            echo [ERROR] 解压失败，请检查 mingit_runtime.zip 是否完整。
            pause
            exit /b 1
        )
        echo [INFO] 解压完成。
    ) else (
        echo [ERROR] 未找到 mingit_runtime.zip，请确保文件存在。
        pause
        exit /b 1
    )
)

if exist "%SRC_DIR%" (
    if not exist "%SRC_DIR%\venv" (
        echo [INFO] 创建虚拟环境。
        python -m venv "%SRC_DIR%\venv"
        echo [INFO] 虚拟环境创建完成 - 已激活。
        call "%SRC_DIR%\venv\Scripts\activate"
        echo [INFO] 正在安装依赖。
        pip install -r "%SRC_DIR%\requirements.txt"
        echo [INFO] 依赖安装完成。
    )
    echo [INFO] 启动虚拟环境。
    call "%SRC_DIR%\venv\Scripts\activate"
    echo [INFO] 虚拟环境已激活。
    python "%SRC_DIR%\src\main\bot.py"
    echo [INFO] 机器人已启动。
) else (
    echo [INFO] 正在克隆仓库 %REPO_URL% ...
    "%GIT%" clone "%REPO_URL%" "%SRC_DIR%"
    if !ERRORLEVEL! neq 0 (
        echo [ERROR] 克隆失败，请检查网络连接或仓库地址。
        pause
        exit /b 1
    )
    echo [INFO] 克隆完成。
)

echo [INFO] CLI 初始化完成。
pause