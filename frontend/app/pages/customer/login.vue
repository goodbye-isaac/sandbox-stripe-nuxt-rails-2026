<script setup lang="ts">
let customer = useState('auth-customer', () => null)
const errorMessage = ref('')
const form = reactive({
	email: '',
	password: ''
})

const handleLogin = async () => { 
    try {
        const response =await $fetch('/api/customer/auth/login',{
            method: 'POST',
            body: {
                email: form.email,
                password: form.password
            }
        })

        customer.value = response.data

        await navigateTo('/')
    } catch (error){
        errorMessage.value = 'メールアドレスまたはパスワードが違います'  
    }
}

definePageMeta({
    middleware: 'customer-guest',
})
</script>
<template>
    <div>
        <div class="max-w-4xl mx-auto mt-40">
            <h1 class="text-4xl font-bold mb-6 text-center">Sign In</h1>
            <form @submit.prevent="handleLogin" class="space-y-6">
                <div>
                    <label for="email" class="text-lg text-gray-700">Email</label>
                    <input v-model="form.email" id="email" type="email" required class="h-12 w-full p-4 text-xl border border-gray-700 rounded-md">
                </div>
                <div>
                    <label for="password" class="text-lg text-gray-700">Password</label>
                    <input v-model="form.password" id="password" type="password" required class="h-12 w-full p-4 border border-gray-700 rounded-md">
                </div>
                <button type="submit" class="w-full h-12 bg-indigo-500 py-3 text-white rounded-lg hover:cursor-pointer active:bg-indigo-700">Sign in</button>
                <p v-if="errorMessage">{{ errorMessage }}</p>
            </form>
        </div>
    </div>
</template>