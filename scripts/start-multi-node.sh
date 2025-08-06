#!/bin/bash

# 多版本Node.js前端开发环境启动脚本
echo "🚀 启动多版本Node.js前端开发环境..."

# 检查Docker是否运行
if ! docker info > /dev/null 2>&1; then
    echo "❌ Docker未运行，请先启动Docker"
    exit 1
fi

# 构建并启动容器
echo "📦 构建多版本Node.js Docker镜像..."
docker-compose -f docker-compose.multi-node.yml build

echo "🔧 启动多版本Node.js开发容器..."
docker-compose -f docker-compose.multi-node.yml up -d

echo "✅ 多版本Node.js开发环境已启动！"
echo ""
echo "📋 可用端口："
echo "   - Vue开发服务器: http://localhost:8080"
echo "   - React开发服务器: http://localhost:3000"
echo "   - Angular开发服务器: http://localhost:4200"
echo "   - Vite开发服务器: http://localhost:5173"
echo "   - UniApp开发服务器: http://localhost:8081"
echo ""
echo "🔧 进入容器："
echo "   docker-compose -f docker-compose.multi-node.yml exec frontend-dev-multi sh"
echo ""
echo "🛑 停止环境："
echo "   docker-compose -f docker-compose.multi-node.yml down"
echo ""
echo "📋 Node.js版本管理："
echo "   ./scripts/node-version-manager.sh list"
echo "   ./scripts/node-version-manager.sh use 18.19.0"
echo "   ./scripts/node-version-manager.sh install 22.0.0" 