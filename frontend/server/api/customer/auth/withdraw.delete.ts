export default defineEventHandler(async (event) => {
    const token = getCookie(event, 'auth_token')

    if (!token) {
        throw createError({
            statusCode: 401,
            statusMessage: 'ログインしてください'
        })
    }

    const response = await $fetch('/api/customers', {
        baseURL: 'http://backend:3000',
        method: 'DELETE',
        headers: {
            Authorization: token
        }
    })

    deleteCookie(event, 'auth_token', {
        path: '/'
    })

    return response
})
