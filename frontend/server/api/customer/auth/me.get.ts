export default defineEventHandler(async (event) => {
    const token = getCookie(event, 'auth_token')
    
    if(!token){
        throw createError({
            statusCode: 401,
            statusMessage: 'ログインしてください'
        })
    }
    
    const response = await $fetch('/api/current_customer',{
        baseURL: 'http://backend:3000',
        headers: {
            Authorization: token
        }
    })
    
    return response
})