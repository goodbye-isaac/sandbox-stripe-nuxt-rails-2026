export default defineNuxtRouteMiddleware(async () => {
  const requestFetch = useRequestFetch()

  try {
    await requestFetch('/api/customer/auth/me')
  } catch {
    return navigateTo('/customer/login')
  }
})
