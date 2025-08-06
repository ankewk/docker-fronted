@echo off
chcp 65001 >nul
REM 项目运行脚本（支持热加载）(Windows)

echo 🚀 启动前端项目（热加载模式）...

REM 检查参数
if "%1"=="" (
    echo ❌ 请指定项目类型: vue, react, angular, vite-vue, vite-react, uniapp
    echo 用法: scripts\run-projects.bat [项目类型]
    pause
    exit /b 1
)

set PROJECT_TYPE=%1

REM 进入容器并启动项目
if "%PROJECT_TYPE%"=="vue" (
    echo 🔥 启动Vue项目（热加载模式）...
    docker-compose exec frontend-dev sh -c "cd /app/vue-projects/vue-demo && npm run serve -- --host 0.0.0.0 --port 8080"
) else if "%PROJECT_TYPE%"=="react" (
    echo 🔥 启动React项目（热加载模式）...
    docker-compose exec frontend-dev sh -c "cd /app/react-projects/react-demo && WATCHPACK_POLLING=true npm start"
) else if "%PROJECT_TYPE%"=="angular" (
    echo 🔥 启动Angular项目（热加载模式）...
    docker-compose exec frontend-dev sh -c "cd /app/angular-projects/angular-demo && ng serve --host 0.0.0.0 --port 4200 --poll 1000"
) else if "%PROJECT_TYPE%"=="vite-vue" (
    echo 🔥 启动Vite Vue项目（热加载模式）...
    docker-compose exec frontend-dev sh -c "cd /app/vue-projects/vite-vue-demo && npm run dev -- --host 0.0.0.0 --port 5173"
) else if "%PROJECT_TYPE%"=="vite-react" (
    echo 🔥 启动Vite React项目（热加载模式）...
    docker-compose exec frontend-dev sh -c "cd /app/react-projects/vite-react-demo && npm run dev -- --host 0.0.0.0 --port 5173"
) else if "%PROJECT_TYPE%"=="uniapp" (
    echo 🔥 启动UniApp项目（热加载模式）...
    docker-compose exec frontend-dev sh -c "cd /app/uniapp-projects/uniapp-demo && npm run dev:h5 -- --host 0.0.0.0 --port 8081"
) else (
    echo ❌ 不支持的项目类型: %PROJECT_TYPE%
    echo 支持的类型: vue, react, angular, vite-vue, vite-react, uniapp
    pause
    exit /b 1
) 