export default defineNuxtRouteMiddleware(async () => {
  const requestFetch = useRequestFetch()

  try {
    await requestFetch('/api/customer/auth/me')
    return navigateTo('/')
  } catch {
    // 未ログインの場合はそのままページを表示する
  }
})
