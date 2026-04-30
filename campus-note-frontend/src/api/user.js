import request from '../utils/request'

export const userApi = {
  login(data) {
    return request.post('/api/user/login', data)
  },
  getUserInfo() {
    return request.get('/api/user/info')
  }
}