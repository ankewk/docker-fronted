# 多版本Node.js前端开发环境启动脚本 (PowerShell)
# 设置控制台编码为UTF-8
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$OutputEncoding = [System.Text.Encoding]::UTF8

Write-Host "🚀 启动多版本Node.js前端开发环境..." -ForegroundColor Green

# 检查Docker是否运行
try {
    docker info | Out-Null
    if ($LASTEXITCODE -ne 0) {
        throw "Docker未运行"
    }
} catch {
    Write-Host "❌ Docker未运行，请先启动Docker" -ForegroundColor Red
    Read-Host "按任意键退出"
    exit 1
}

# 构建并启动容器
Write-Host "📦 构建多版本Node.js Docker镜像..." -ForegroundColor Yellow
docker-compose -f docker-compose.multi-node.yml build

Write-Host "🔧 启动多版本Node.js开发容器..." -ForegroundColor Yellow
docker-compose -f docker-compose.multi-node.yml up -d

Write-Host "✅ 多版本Node.js开发环境已启动！" -ForegroundColor Green
Write-Host ""
Write-Host "📋 可用端口：" -ForegroundColor Cyan
Write-Host "   - Vue开发服务器: http://localhost:8080" -ForegroundColor White
Write-Host "   - React开发服务器: http://localhost:3000" -ForegroundColor White
Write-Host "   - Angular开发服务器: http://localhost:4200" -ForegroundColor White
Write-Host "   - Vite开发服务器: http://localhost:5173" -ForegroundColor White
Write-Host "   - UniApp开发服务器: http://localhost:8081" -ForegroundColor White
Write-Host ""
Write-Host "🔧 进入容器：" -ForegroundColor Cyan
Write-Host "   docker-compose -f docker-compose.multi-node.yml exec frontend-dev-multi sh" -ForegroundColor White
Write-Host ""
Write-Host "🛑 停止环境：" -ForegroundColor Cyan
Write-Host "   docker-compose -f docker-compose.multi-node.yml down" -ForegroundColor White
Write-Host ""
Write-Host "📋 Node.js版本管理：" -ForegroundColor Cyan
Write-Host "   .\scripts\node-version-manager.ps1 list" -ForegroundColor White
Write-Host "   .\scripts\node-version-manager.ps1 use 18.19.0" -ForegroundColor White
Write-Host "   .\scripts\node-version-manager.ps1 install 22.0.0" -ForegroundColor White
Write-Host ""
Read-Host "按任意键退出" 