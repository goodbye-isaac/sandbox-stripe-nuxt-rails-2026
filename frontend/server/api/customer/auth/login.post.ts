export default defineEventHandler(async (event) => {
    const { email, password } = await readBody(event)
    
    const response = await $fetch.raw('/api/customers/login', {
        baseURL: 'http://backend:3000',
        method: 'POST',
        body: {
            customer: {
                email,
                password
            }
        }
    })
    const token = response.headers.get('Authorization');
    
    if (!token){
        throw createError({
            statusCode: 401,
            statusMessage: 'JWTが取得できませんでした',
        })
    }
    
    setCookie(event, 'auth_token', token, {
        httpOnly: true,
        secure: process.env.NODE_ENV === 'production',
        sameSite: 'lax',
        path: '/',
        maxAge: 60 * 60 * 24,
    })

    return response._data
})