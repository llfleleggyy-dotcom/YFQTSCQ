@echo off
chcp 65001 >nul
cd /d "%~dp0"
title 银发排版文案切图生成器 - 本地服务器
echo.
echo  正在启动本地服务器...
echo  启动成功后请在浏览器打开下面地址：
echo.
echo      http://localhost:8080/index.html
echo.
echo  不要关闭本窗口。按 Ctrl+C 可停止服务器。
echo.
python -m http.server 8080
if errorlevel 1 (
    echo.
    echo  未检测到 Python，正在尝试用 Node 启动...
    npx --yes serve -l 8080 .
)
pause
