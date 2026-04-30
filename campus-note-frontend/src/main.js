import { createApp } from 'vue'
import './style.css'
import App from './App.vue'
import router from './router' // 1. 引入你在 router/index.js 里写的配置

const app = createApp(App)

app.use(router)            // 2. 告诉 Vue：我们要使用路由功能
app.mount('#app')