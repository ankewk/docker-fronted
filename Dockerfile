# 使用Node.js官方镜像作为基础镜像
FROM node:18-alpine

# 设置工作目录
WORKDIR /app

# 安装系统依赖
RUN apk add --no-cache \
    git \
    curl \
    wget \
    vim \
    nano \
    && rm -rf /var/cache/apk/*

# 安装全局包管理器
RUN npm install -g npm@latest

# 安装Vue CLI
RUN npm install -g @vue/cli

# 安装React开发工具
RUN npm install -g create-react-app

# 安装Angular CLI
RUN npm install -g @angular/cli

# 安装UniApp CLI
RUN npm install -g @dcloudio/uvm
RUN uvm install latest
RUN uvm use latest

# 安装其他有用的全局包
RUN npm install -g \
    yarn \
    pnpm \
    typescript \
    @types/node \
    eslint \
    prettier \
    nodemon \
    concurrently

# 创建项目目录结构
RUN mkdir -p /app/vue-projects \
    && mkdir -p /app/react-projects \
    && mkdir -p /app/angular-projects \
    && mkdir -p /app/shared

# 设置环境变量
ENV NODE_ENV=development
ENV PATH /app/node_modules/.bin:$PATH

# 暴露常用端口
EXPOSE 3000 3001 4200 8080 5173 8081 8082

# 设置默认命令
CMD ["sh"] 