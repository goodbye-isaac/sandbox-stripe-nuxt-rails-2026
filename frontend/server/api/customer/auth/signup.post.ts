export default defineEventHandler(async (event) => {
    const {name, email, password, password_confirmation} = await readBody(event)  
    
    const response = await $fetch('/api/customers', {
        baseURL: 'http://backend:3000',
        method: 'POST',
        body: {
            customer: {
                name,
                email,
                password,
                password_confirmation
            }
        }
    })
    return {
        response
    }
})