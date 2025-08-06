#!/bin/bash

# 项目运行脚本（支持热加载）
echo "🚀 启动前端项目（热加载模式）..."

# 检查参数
if [ -z "$1" ]; then
    echo "❌ 请指定项目类型: vue, react, angular, vite-vue, vite-react, uniapp"
    echo "用法: ./scripts/run-projects.sh [项目类型]"
    exit 1
fi

PROJECT_TYPE=$1

# 进入容器并启动项目
docker-compose exec frontend-dev sh -c "
case '$PROJECT_TYPE' in
    'vue')
        echo '🔥 启动Vue项目（热加载模式）...'
        cd /app/vue-projects/vue-demo
        npm run serve -- --host 0.0.0.0 --port 8080
        ;;
    'react')
        echo '🔥 启动React项目（热加载模式）...'
        cd /app/react-projects/react-demo
        WATCHPACK_POLLING=true npm start
        ;;
    'angular')
        echo '🔥 启动Angular项目（热加载模式）...'
        cd /app/angular-projects/angular-demo
        ng serve --host 0.0.0.0 --port 4200 --poll 1000
        ;;
    'vite-vue')
        echo '🔥 启动Vite Vue项目（热加载模式）...'
        cd /app/vue-projects/vite-vue-demo
        npm run dev -- --host 0.0.0.0 --port 5173
        ;;
    'vite-react')
        echo '🔥 启动Vite React项目（热加载模式）...'
        cd /app/react-projects/vite-react-demo
        npm run dev -- --host 0.0.0.0 --port 5173
        ;;
    'uniapp')
        echo '🔥 启动UniApp项目（热加载模式）...'
        cd /app/uniapp-projects/uniapp-demo
        npm run dev:h5 -- --host 0.0.0.0 --port 8081
        ;;
    *)
        echo '❌ 不支持的项目类型: $PROJECT_TYPE'
        echo '支持的类型: vue, react, angular, vite-vue, vite-react, uniapp'
        exit 1
        ;;
esac
" 