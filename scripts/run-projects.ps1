# 项目运行脚本（支持热加载）(PowerShell)
# 设置控制台编码为UTF-8
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$OutputEncoding = [System.Text.Encoding]::UTF8

Write-Host "🚀 启动前端项目（热加载模式）..." -ForegroundColor Green

# 检查参数
if ($args.Count -eq 0) {
    Write-Host "❌ 请指定项目类型: vue, react, angular, vite-vue, vite-react, uniapp" -ForegroundColor Red
    Write-Host "用法: .\scripts\run-projects.ps1 [项目类型]" -ForegroundColor Yellow
    Read-Host "按任意键退出"
    exit 1
}

$PROJECT_TYPE = $args[0]

# 进入容器并启动项目
switch ($PROJECT_TYPE) {
    "vue" {
        Write-Host "🔥 启动Vue项目（热加载模式）..." -ForegroundColor Yellow
        docker-compose exec frontend-dev sh -c "cd /app/vue-projects/vue-demo && npm run serve -- --host 0.0.0.0 --port 8080"
    }
    "react" {
        Write-Host "🔥 启动React项目（热加载模式）..." -ForegroundColor Yellow
        docker-compose exec frontend-dev sh -c "cd /app/react-projects/react-demo && WATCHPACK_POLLING=true npm start"
    }
    "angular" {
        Write-Host "🔥 启动Angular项目（热加载模式）..." -ForegroundColor Yellow
        docker-compose exec frontend-dev sh -c "cd /app/angular-projects/angular-demo && ng serve --host 0.0.0.0 --port 4200 --poll 1000"
    }
    "vite-vue" {
        Write-Host "🔥 启动Vite Vue项目（热加载模式）..." -ForegroundColor Yellow
        docker-compose exec frontend-dev sh -c "cd /app/vue-projects/vite-vue-demo && npm run dev -- --host 0.0.0.0 --port 5173"
    }
    "vite-react" {
        Write-Host "🔥 启动Vite React项目（热加载模式）..." -ForegroundColor Yellow
        docker-compose exec frontend-dev sh -c "cd /app/react-projects/vite-react-demo && npm run dev -- --host 0.0.0.0 --port 5173"
    }
    "uniapp" {
        Write-Host "🔥 启动UniApp项目（热加载模式）..." -ForegroundColor Yellow
        docker-compose exec frontend-dev sh -c "cd /app/uniapp-projects/uniapp-demo && npm run dev:h5 -- --host 0.0.0.0 --port 8081"
    }
    default {
        Write-Host "❌ 不支持的项目类型: $PROJECT_TYPE" -ForegroundColor Red
        Write-Host "支持的类型: vue, react, angular, vite-vue, vite-react, uniapp" -ForegroundColor Yellow
        Read-Host "按任意键退出"
        exit 1
    }
} 