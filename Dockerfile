FROM node:20-alpine

# 安装 sqlite3 等原生模块编译所需的 Python 和构建工具
RUN apk add --no-cache python3 make g++ \
    && ln -sf python3 /usr/bin/python

# 创建应用目录
WORKDIR /usr/src/app

# 安装应用依赖
# 使用通配符确保 package.json 和 package-lock.json 都被复制
COPY package*.json ./

# 安装依赖（跳过 Puppeteer 浏览器下载，构建环境常因网络失败；应用使用客户端 Mermaid）
ENV PUPPETEER_SKIP_CHROMIUM_DOWNLOAD=1
ENV PUPPETEER_SKIP_DOWNLOAD=1
RUN npm install

# 复制应用程序代码
COPY . .

# 创建数据目录并设置权限
RUN mkdir -p /usr/src/app/data && \
    chmod -R 777 /usr/src/app/data

# 暴露端口
EXPOSE 8888

# 设置环境变量
ENV NODE_ENV=production \
    PORT=8888

# 启动应用
CMD ["node", "app.js"]
