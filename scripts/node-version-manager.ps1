# Node.js版本管理脚本 (PowerShell)
# 设置控制台编码为UTF-8
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$OutputEncoding = [System.Text.Encoding]::UTF8

Write-Host "🔧 Node.js版本管理工具" -ForegroundColor Green

# 检查参数
if ($args.Count -eq 0) {
    Write-Host "❌ 请指定操作: list, use, install, current" -ForegroundColor Red
    Write-Host "用法: .\scripts\node-version-manager.ps1 [操作] [版本]" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "可用操作：" -ForegroundColor Cyan
    Write-Host "  list     - 列出已安装的Node.js版本" -ForegroundColor White
    Write-Host "  use      - 切换到指定版本 (例如: use 18.19.0)" -ForegroundColor White
    Write-Host "  install  - 安装新版本 (例如: install 22.0.0)" -ForegroundColor White
    Write-Host "  current  - 显示当前使用的版本" -ForegroundColor White
    Read-Host "按任意键退出"
    exit 1
}

$OPERATION = $args[0]
$VERSION = if ($args.Count -gt 1) { $args[1] } else { "" }

# 进入容器执行操作
switch ($OPERATION) {
    "list" {
        Write-Host "📋 已安装的Node.js版本：" -ForegroundColor Yellow
        docker-compose exec frontend-dev sh -c "echo '📋 已安装的Node.js版本：' && n ls && echo '' && echo '当前使用的版本：' && node --version"
    }
    "use" {
        if ([string]::IsNullOrEmpty($VERSION)) {
            Write-Host "❌ 请指定要切换的版本" -ForegroundColor Red
            docker-compose exec frontend-dev sh -c "echo '可用版本：' && n ls"
            Read-Host "按任意键退出"
            exit 1
        }
        Write-Host "🔄 切换到Node.js版本: $VERSION" -ForegroundColor Yellow
        docker-compose exec frontend-dev sh -c "echo '🔄 切换到Node.js版本: $VERSION' && n $VERSION && echo '✅ 切换完成！当前版本：' && node --version"
    }
    "install" {
        if ([string]::IsNullOrEmpty($VERSION)) {
            Write-Host "❌ 请指定要安装的版本" -ForegroundColor Red
            Write-Host "示例: .\scripts\node-version-manager.ps1 install 22.0.0" -ForegroundColor Yellow
            Read-Host "按任意键退出"
            exit 1
        }
        Write-Host "📦 安装Node.js版本: $VERSION" -ForegroundColor Yellow
        docker-compose exec frontend-dev sh -c "echo '📦 安装Node.js版本: $VERSION' && n $VERSION && echo '✅ 安装完成！'"
    }
    "current" {
        Write-Host "📊 当前Node.js版本信息：" -ForegroundColor Yellow
        docker-compose exec frontend-dev sh -c "echo '📊 当前Node.js版本信息：' && echo '版本: ' \$(node --version) && echo 'npm版本: ' \$(npm --version) && echo '路径: ' \$(which node)"
    }
    default {
        Write-Host "❌ 不支持的操作: $OPERATION" -ForegroundColor Red
        Write-Host "支持的操作: list, use, install, current" -ForegroundColor Yellow
        Read-Host "按任意键退出"
        exit 1
    }
} 