<script setup lang="ts">
let customer = useState('auth-customer', () => null)
const errorMessage = ref('')
const form = reactive({
    name: '',
	email: '',
	password: '',
    password_confirmation: ''
})

const handleSignup = async () => { 
    try {
        const response =await $fetch('/api/customer/auth/signup',{
            method: 'POST',
            body: {
                name: form.name,
                email: form.email,
                password: form.password,
                password_confirmation: form.password_confirmation
            }
        })
        await navigateTo('/customer/login')
    } catch (error){
        errorMessage.value = 'エラーが発生しました'  
    }
}

definePageMeta({
    middleware: 'customer-guest',
})
</script>
<template>
    <div>
        <div class="max-w-4xl mx-auto mt-40">
            <h1 class="text-4xl font-bold mb-6 text-center">Sign Up</h1>
            <form @submit.prevent="handleSignup" class="space-y-6">
                <div>
                    <label for="name" class="text-lg text-gray-700">Name</label>
                    <input v-model="form.name" id="name" type="name" required class="h-12 w-full p-4 text-xl border border-gray-700 rounded-md">
                </div>
                <div>
                    <label for="email" class="text-lg text-gray-700">Email</label>
                    <input v-model="form.email" id="email" type="email" required class="h-12 w-full p-4 text-xl border border-gray-700 rounded-md">
                </div>
                <div>
                    <label for="password" class="text-lg text-gray-700">Password</label>
                    <input v-model="form.password" id="password" type="password" required class="h-12 w-full p-4 border border-gray-700 rounded-md">
                </div>
                <div>
                    <label for="password_confirmation" class="text-lg text-gray-700">Password_confirmation</label>
                    <input v-model="form.password_confirmation" id="password_confirmation" type="password" required class="h-12 w-full p-4 border border-gray-700 rounded-md">
                </div>
                <button type="submit" class="w-full h-12 bg-indigo-500 py-3 text-white rounded-lg hover:cursor-pointer active:bg-indigo-700">Sign up</button>
                <p v-if="errorMessage">{{ errorMessage }}</p>
            </form>
        </div>
    </div>
</template>