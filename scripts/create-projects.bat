@echo off
chcp 65001 >nul
REM 快速创建前端项目脚本 (Windows)

echo 🎯 创建前端项目...

REM 进入容器
docker-compose exec frontend-dev sh -c "echo '📁 创建Vue项目...' && cd /app/vue-projects && vue create vue-demo --default --no-git"

docker-compose exec frontend-dev sh -c "echo '📁 创建React项目...' && cd /app/react-projects && npx create-react-app react-demo --template typescript"

docker-compose exec frontend-dev sh -c "echo '📁 创建Angular项目...' && cd /app/angular-projects && ng new angular-demo --routing --style=css --skip-git --defaults"

docker-compose exec frontend-dev sh -c "echo '📁 创建Vite Vue项目...' && cd /app/vue-projects && npm create vite@latest vite-vue-demo -- --template vue-ts"

docker-compose exec frontend-dev sh -c "echo '📁 创建Vite React项目...' && cd /app/react-projects && npm create vite@latest vite-react-demo -- --template react-ts"

docker-compose exec frontend-dev sh -c "echo '📁 创建UniApp项目...' && cd /app/uniapp-projects && npx degit dcloudio/uni-preset-vue#vite uniapp-demo && cd uniapp-demo && npm install"

echo ✅ 所有项目创建完成！
echo.
echo 📋 项目列表：
echo    Vue CLI项目: /app/vue-projects/vue-demo
echo    React项目: /app/react-projects/react-demo
echo    Angular项目: /app/angular-projects/angular-demo
echo    Vite Vue项目: /app/vue-projects/vite-vue-demo
echo    Vite React项目: /app/react-projects/vite-react-demo
echo    UniApp项目: /app/uniapp-projects/uniapp-demo
echo.
echo 🚀 启动项目命令：
echo    # Vue项目
echo    cd /app/vue-projects/vue-demo ^&^& npm run serve
echo.
echo    # React项目
echo    cd /app/react-projects/react-demo ^&^& npm start
echo.
echo    # Angular项目
echo    cd /app/angular-projects/angular-demo ^&^& ng serve --host 0.0.0.0
echo.
echo    # Vite项目
echo    cd /app/vue-projects/vite-vue-demo ^&^& npm run dev
echo    cd /app/react-projects/vite-react-demo ^&^& npm run dev
echo.
echo    # UniApp项目
echo    cd /app/uniapp-projects/uniapp-demo ^&^& npm run dev:h5
echo.
pause 