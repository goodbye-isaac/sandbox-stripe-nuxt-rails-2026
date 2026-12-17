<script setup lang="ts">
const customer = useState('auth-customer',() => null)
console.log(customer.value)

const {data, error} = await useFetch('/api/customer/auth/me')
if (error.value){
  customer.value = null
} else {
  customer.value = data.value
}

const handleLogout = async () => {
  try {
    const response = await $fetch('/api/customer/auth/logout',{
      method: 'POST'
    })
    customer.value = null
    await navigateTo('/')
  }catch(error){
    console.log('ログアウトに失敗しました', error) 
  }
}

</script>
<template>
  <header class="bg-gray-900 sticky top-0 z-50">
    <div class="max-w-6xl mx-auto px-4 h-16 flex items-center justify-between">
      <NuxtLink to="/" class="text-gray-200 font-bold">
        🛍️ ECommerce
      </NuxtLink>
      <nav class="flex items-center gap-6">
        <div v-if="customer">
          <button @click="handleLogout" class="text-white active:text-gray-300 cursor-pointer">Log out</button>
        </div>
        <div v-else>
          <NuxtLink to="/customer/login" class="text-white active:text-gray-300" >Log in</NuxtLink>
          <NuxtLink to="/customer/signup" class="text-white active:text-gray-300" > Sign Up </NuxtLink>
        </div>
      </nav>
    </div>
  </header>
</template>