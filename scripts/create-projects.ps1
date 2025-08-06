# 快速创建前端项目脚本 (PowerShell)
# 设置控制台编码为UTF-8
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$OutputEncoding = [System.Text.Encoding]::UTF8

Write-Host "🎯 创建前端项目..." -ForegroundColor Green

# 进入容器创建项目
Write-Host "📁 创建Vue项目..." -ForegroundColor Yellow
docker-compose exec frontend-dev sh -c "echo '📁 创建Vue项目...' && cd /app/vue-projects && vue create vue-demo --default --no-git"

Write-Host "📁 创建React项目..." -ForegroundColor Yellow
docker-compose exec frontend-dev sh -c "echo '📁 创建React项目...' && cd /app/react-projects && npx create-react-app react-demo --template typescript"

Write-Host "📁 创建Angular项目..." -ForegroundColor Yellow
docker-compose exec frontend-dev sh -c "echo '📁 创建Angular项目...' && cd /app/angular-projects && ng new angular-demo --routing --style=css --skip-git --defaults"

Write-Host "📁 创建Vite Vue项目..." -ForegroundColor Yellow
docker-compose exec frontend-dev sh -c "echo '📁 创建Vite Vue项目...' && cd /app/vue-projects && npm create vite@latest vite-vue-demo -- --template vue-ts"

Write-Host "📁 创建Vite React项目..." -ForegroundColor Yellow
docker-compose exec frontend-dev sh -c "echo '📁 创建Vite React项目...' && cd /app/react-projects && npm create vite@latest vite-react-demo -- --template react-ts"

Write-Host "📁 创建UniApp项目..." -ForegroundColor Yellow
docker-compose exec frontend-dev sh -c "echo '📁 创建UniApp项目...' && cd /app/uniapp-projects && npx degit dcloudio/uni-preset-vue#vite uniapp-demo && cd uniapp-demo && npm install"

Write-Host "✅ 所有项目创建完成！" -ForegroundColor Green
Write-Host ""
Write-Host "📋 项目列表：" -ForegroundColor Cyan
Write-Host "   Vue CLI项目: /app/vue-projects/vue-demo" -ForegroundColor White
Write-Host "   React项目: /app/react-projects/react-demo" -ForegroundColor White
Write-Host "   Angular项目: /app/angular-projects/angular-demo" -ForegroundColor White
Write-Host "   Vite Vue项目: /app/vue-projects/vite-vue-demo" -ForegroundColor White
Write-Host "   Vite React项目: /app/react-projects/vite-react-demo" -ForegroundColor White
Write-Host "   UniApp项目: /app/uniapp-projects/uniapp-demo" -ForegroundColor White
Write-Host ""
Write-Host "🚀 启动项目命令：" -ForegroundColor Cyan
Write-Host "   # Vue项目" -ForegroundColor White
Write-Host "   cd /app/vue-projects/vue-demo && npm run serve" -ForegroundColor Gray
Write-Host ""
Write-Host "   # React项目" -ForegroundColor White
Write-Host "   cd /app/react-projects/react-demo && npm start" -ForegroundColor Gray
Write-Host ""
Write-Host "   # Angular项目" -ForegroundColor White
Write-Host "   cd /app/angular-projects/angular-demo && ng serve --host 0.0.0.0" -ForegroundColor Gray
Write-Host ""
Write-Host "   # Vite项目" -ForegroundColor White
Write-Host "   cd /app/vue-projects/vite-vue-demo && npm run dev" -ForegroundColor Gray
Write-Host "   cd /app/react-projects/vite-react-demo && npm run dev" -ForegroundColor Gray
Write-Host ""
Write-Host "   # UniApp项目" -ForegroundColor White
Write-Host "   cd /app/uniapp-projects/uniapp-demo && npm run dev:h5" -ForegroundColor Gray
Write-Host ""
Read-Host "按任意键退出" 