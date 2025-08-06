// 热加载配置文件
module.exports = {
  // Vue项目热加载配置
  vue: {
    devServer: {
      host: '0.0.0.0',
      port: 8080,
      hot: true,
      watchOptions: {
        poll: 1000,
        ignored: /node_modules/
      }
    }
  },

  // React项目热加载配置
  react: {
    devServer: {
      host: '0.0.0.0',
      port: 3000,
      hot: true,
      watchOptions: {
        poll: 1000,
        ignored: /node_modules/
      }
    }
  },

  // Angular项目热加载配置
  angular: {
    devServer: {
      host: '0.0.0.0',
      port: 4200,
      hot: true,
      watchOptions: {
        poll: 1000,
        ignored: /node_modules/
      }
    }
  },

  // Vite项目热加载配置
  vite: {
    server: {
      host: '0.0.0.0',
      port: 5173,
      hmr: {
        overlay: true
      },
      watch: {
        usePolling: true,
        interval: 1000
      }
    }
  }
}; 