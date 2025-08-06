@echo off
chcp 65001 >nul
REM 前端开发环境启动脚本 (Windows)

echo 🚀 启动前端开发环境...

REM 检查Docker是否运行
docker info >nul 2>&1
if errorlevel 1 (
    echo ❌ Docker未运行，请先启动Docker
    pause
    exit /b 1
)

REM 构建并启动容器
echo 📦 构建Docker镜像...
docker-compose build

echo 🔧 启动开发容器...
docker-compose up -d

echo ✅ 开发环境已启动！
echo.
echo 📋 可用端口：
echo    - Vue开发服务器: http://localhost:8080
echo    - React开发服务器: http://localhost:3000
echo    - Angular开发服务器: http://localhost:4200
echo    - Vite开发服务器: http://localhost:5173
echo    - UniApp开发服务器: http://localhost:8081
echo.
echo 🔧 进入容器：
echo    docker-compose exec frontend-dev sh
echo.
echo 🛑 停止环境：
echo    docker-compose down
echo.
pause 