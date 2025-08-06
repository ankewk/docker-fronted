#!/bin/bash

# Node.js版本管理脚本
echo "🔧 Node.js版本管理工具"

# 检查参数
if [ -z "$1" ]; then
    echo "❌ 请指定操作: list, use, install, current"
    echo "用法: ./scripts/node-version-manager.sh [操作] [版本]"
    echo ""
    echo "可用操作："
    echo "  list     - 列出已安装的Node.js版本"
    echo "  use      - 切换到指定版本 (例如: use 18.19.0)"
    echo "  install  - 安装新版本 (例如: install 22.0.0)"
    echo "  current  - 显示当前使用的版本"
    exit 1
fi

OPERATION=$1
VERSION=$2

# 进入容器执行操作
docker-compose exec frontend-dev sh -c "
case '$OPERATION' in
    'list')
        echo '📋 已安装的Node.js版本：'
        n ls
        echo ''
        echo '当前使用的版本：'
        node --version
        ;;
    'use')
        if [ -z '$VERSION' ]; then
            echo '❌ 请指定要切换的版本'
            echo '可用版本：'
            n ls
            exit 1
        fi
        echo '🔄 切换到Node.js版本: $VERSION'
        n $VERSION
        echo '✅ 切换完成！当前版本：'
        node --version
        ;;
    'install')
        if [ -z '$VERSION' ]; then
            echo '❌ 请指定要安装的版本'
            echo '示例: ./scripts/node-version-manager.sh install 22.0.0'
            exit 1
        fi
        echo '📦 安装Node.js版本: $VERSION'
        n $VERSION
        echo '✅ 安装完成！'
        ;;
    'current')
        echo '📊 当前Node.js版本信息：'
        echo '版本: ' \$(node --version)
        echo 'npm版本: ' \$(npm --version)
        echo '路径: ' \$(which node)
        ;;
    *)
        echo '❌ 不支持的操作: $OPERATION'
        echo '支持的操作: list, use, install, current'
        exit 1
        ;;
esac
" 