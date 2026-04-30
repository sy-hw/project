import axios from 'axios'

const request = axios.create({
  baseURL: 'http://localhost:8080', 
  timeout: 5000 
})

request.interceptors.request.use(
  config => config,
  error => Promise.reject(error)
)

request.interceptors.response.use(
  response => {
    const res = response.data
    if (res.code !== 200) {
      alert(res.message || 'Error')
      return Promise.reject(new Error(res.message || 'Error'))
    } else {
      return res.data 
    }
  },
  error => {
    console.error('网络请求失败:', error)
    return Promise.reject(error)
  }
)

export default request