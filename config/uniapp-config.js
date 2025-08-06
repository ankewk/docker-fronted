// UniApp项目配置文件
module.exports = {
  // UniApp开发服务器配置
  devServer: {
    host: '0.0.0.0',
    port: 8081,
    hot: true,
    watchOptions: {
      poll: 1000,
      ignored: /node_modules/
    }
  },

  // UniApp项目配置
  uni: {
    // H5平台配置
    h5: {
      devServer: {
        host: '0.0.0.0',
        port: 8081,
        https: false
      }
    },
    
    // 小程序配置
    mp: {
      // 微信小程序
      weixin: {
        appid: '',
        setting: {
          urlCheck: false
        }
      },
      // 支付宝小程序
      alipay: {
        appid: ''
      },
      // 百度小程序
      baidu: {
        appid: ''
      },
      // 字节跳动小程序
      toutiao: {
        appid: ''
      }
    },

    // App配置
    app: {
      // 原生App配置
      plus: {
        // 应用标识
        appid: '',
        // 应用名称
        name: 'UniApp Demo',
        // 应用版本
        version: '1.0.0'
      }
    }
  },

  // 热加载配置
  hotReload: {
    // 启用热重载
    enabled: true,
    // 轮询间隔
    pollInterval: 1000,
    // 忽略的文件
    ignored: [
      /node_modules/,
      /dist/,
      /unpackage/
    ]
  }
}; 