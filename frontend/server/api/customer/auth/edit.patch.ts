export default defineEventHandler(async (event) => {
    const { name, email, password, password_confirmation, current_password } = await readBody(event)
    const token = getCookie(event, 'auth_token')
    
    if(!token){
        throw createError({
            statusCode: 401,
            statusMessage: 'ログインしてください'
        })
    }

    const response = await $fetch('/api/customers', {
        baseURL: 'http://backend:3000',
        method: 'PATCH',
        headers: {
            Authorization: token
        },
        body: {
            customer: {
                name,
                email,
                password,
                password_confirmation,
                current_password
            }
        }
    })
    return response
})