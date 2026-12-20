<script setup lang="ts">
let customer = useState('auth-customer', () => null)
const errorMessage = ref('')
const successMessage = ref('')
const form = reactive({
    name: customer.value?.name ?? '',
	email: customer.value?.email ?? '',
	password: '',
    password_confirmation: '',
    current_password: '',
})

watch(customer, (newCustomer) => {
    if (newCustomer) {
        form.name = newCustomer.name ?? ''
        form.email = newCustomer.email ?? ''
    }
})

const handleUpdate = async () => { 
    errorMessage.value = ''
    successMessage.value = ''
    try {
        const response = await $fetch('/api/customer/auth/edit',{
            method: 'PATCH',
            body: {
                name: form.name,
                email: form.email,
                password: form.password,
                password_confirmation: form.password_confirmation,
                current_password: form.current_password
            }
        })
        customer.value = response.data
        form.password = ''
        form.password_confirmation = ''
        form.current_password = ''
        successMessage.value = 'プロフィールを更新しました'
    } catch (error){
        errorMessage.value = 'エラーが発生しました'  
    }
}

definePageMeta({
    middleware: 'customer-auth',
})
</script>
<template>
    <div>
        <div class="max-w-4xl mx-auto mt-40">
            <h1 class="text-4xl font-bold mb-6 text-center">Edit Profile</h1>
            <form @submit.prevent="handleUpdate" class="space-y-6">
                <div>
                    <label for="name" class="text-lg text-gray-700">Name</label>
                    <input v-model="form.name" id="name" type="text" required class="h-12 w-full p-4 text-xl border border-gray-700 rounded-md">
                </div>
                <div>
                    <label for="email" class="text-lg text-gray-700">Email</label>
                    <input v-model="form.email" id="email" type="email" required class="h-12 w-full p-4 text-xl border border-gray-700 rounded-md">
                </div>
                <div>
                    <label for="password" class="text-lg text-gray-700">Password</label>
                    <input v-model="form.password" id="password" type="password" class="h-12 w-full p-4 border border-gray-700 rounded-md">
                </div>
                <div>
                    <label for="password_confirmation" class="text-lg text-gray-700">Password_confirmation</label>
                    <input v-model="form.password_confirmation" id="password_confirmation" type="password" class="h-12 w-full p-4 border border-gray-700 rounded-md">
                </div>
                <div>
                    <label for="current_password" class="text-lg text-gray-700">Current_password</label>
                    <input v-model="form.current_password" id="current_password" type="password" required class="h-12 w-full p-4 border border-gray-700 rounded-md">
                </div>
                <button type="submit" class="w-full h-12 bg-indigo-500 py-3 text-white rounded-lg hover:cursor-pointer active:bg-indigo-700">Update Profile</button>
                <p v-if="successMessage" class="text-green-600">{{ successMessage }}</p>
                <p v-if="errorMessage" class="text-red-600">{{ errorMessage }}</p>
            </form>
        </div>
    </div>
</template>