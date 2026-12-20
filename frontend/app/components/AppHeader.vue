<script setup lang="ts">
const customer = useState('auth-customer',() => null)
console.log(customer.value)

const {data, error} = await useFetch('/api/customer/auth/me')
if (error.value){
  customer.value = null
} else {
  customer.value = data.value.data
}

const handleLogout = async () => {
  try {
    const response = await $fetch('/api/customer/auth/logout',{
      method: 'POST'
    })
    customer.value = null
    isDropdownOpen.value = false
    await navigateTo('/')
  }catch(error){
    console.log('ログアウトに失敗しました', error) 
  }
}

const handleWithdraw = async () => {
  if (!confirm('本当に退会しますか？この操作は取り消せません。')) {
    return
  }
  try {
    await $fetch('/api/customer/auth/withdraw', {
      method: 'DELETE'
    })
    customer.value = null
    isDropdownOpen.value = false
    await navigateTo('/')
  } catch (error) {
    console.log('退会に失敗しました', error)
  }
}

const isDropdownOpen = ref(false)

</script>
<template>
  <header class="bg-gray-900 sticky top-0 z-50">
    <div class="max-w-6xl mx-auto px-4 h-16 flex items-center justify-between">
      <NuxtLink to="/" class="text-gray-200 font-bold">
        🛍️ ECommerce
      </NuxtLink>
      <nav class="flex items-center gap-6">
        <div v-if="customer" class="relative">
          <!-- <button @click="handleLogout" class="text-white active:text-gray-300 cursor-pointer">Log out</button> -->
          <button @click="isDropdownOpen = !isDropdownOpen" 
            type="button" 
            class="flex items-center justify-center rounded-md p-2 hover:bg-gray-800"
            :aria-expanded="isDropdownOpen">
            <svg class="h-6 w-6" viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
               <path fill="white" d="M288 320a224 224 0 1 0 448 0 224 224 0 1 0-448 0zm544 608H160a32 32 0 0 1-32-32v-96a160 160 0 0 1 160-160h448a160 160 0 0 1 160 160v96a32 32 0 0 1-32 32z"/>
            </svg>
          </button>
          <div v-if="isDropdownOpen" class="absolute right-0 mt-2 w-56 rounded-md border border-gray-200 bg-white shadow-lg">
            <div class="px-4 py-2">
              <p class="text-sm text-gray-900">
                Signed in as
              </p>
              <p class="truncate text-sm font-medium text-gray-900">
                {{ customer.email }}
              </p>
            </div>
            
            <div class="border-t border-gray-100 py-1 px-4">
              <NuxtLink to="/customer/edit" class="text-gray-900 active:text-gray-300 cursor-pointer">Account settings</NuxtLink>
            </div>
            
            <div class="border-t border-gray-100 py-1 px-4">
              <button @click="handleLogout" class="text-gray-900 active:text-gray-300 cursor-pointer">Log out</button>
            </div>
            <div class="border-t border-gray-100 py-1 px-4">
              <button @click="handleWithdraw" class="text-red-600 active:text-red-400 cursor-pointer">Delete account</button>
            </div>

          </div>
        </div>
        <div v-else>
          <NuxtLink to="/customer/login" class="text-white active:text-gray-300 mr-4" >Log in</NuxtLink>
          <NuxtLink to="/customer/signup" class="text-white active:text-gray-300" > Sign Up </NuxtLink>
        </div>
      </nav>
    </div>
  </header>
</template>