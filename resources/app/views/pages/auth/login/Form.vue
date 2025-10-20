<template>
    <Alert class="mb-4"></Alert>
    <form id="login-form" @submit.prevent="onFormSubmit" class="space-y-4">
        <div>
            <label for="email" class="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-2">
                Email*
            </label>
            <input 
                type="email" 
                id="email" 
                name="email" 
                v-model="form.email" 
                autocomplete="email"
                required
                class="w-full px-3 py-3 border border-gray-300 dark:border-gray-600 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary-500 dark:focus:ring-primary-600 dark:bg-gray-700 dark:text-white text-gray-900 placeholder-gray-500 dark:placeholder-gray-400"
                placeholder="info@gmail.com"
            />
        </div>
        <div>
            <label for="password" class="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-2">
                Password*
            </label>
            <div class="relative">
                <input 
                    :type="showPassword ? 'text' : 'password'" 
                    id="password" 
                    name="password" 
                    v-model="form.password" 
                    required
                    class="w-full px-3 py-3 pr-10 border border-gray-300 dark:border-gray-600 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary-500 dark:focus:ring-primary-600 dark:bg-gray-700 dark:text-white text-gray-900 placeholder-gray-500 dark:placeholder-gray-400"
                    placeholder="Enter your password"
                />
                <button 
                    type="button"
                    @click="togglePasswordVisibility"
                    class="absolute inset-y-0 right-0 pr-3 flex items-center"
                >
                    <i :class="showPassword ? 'fa fa-eye-slash' : 'fa fa-eye'" class="text-gray-400 hover:text-gray-600 dark:hover:text-gray-300"></i>
                </button>
            </div>
        </div>
    </form>
</template>

<script>
import {trans} from "@/helpers/i18n"
import {reactive, defineComponent, ref} from "vue";
import {useAuthStore} from "@/stores/auth";
import Alert from "@/views/components/Alert";

export default defineComponent({
    name: "LoginForm",
    components: {
        Alert,
    },
    emits: ['error'],
    setup(props, {emit}) {
        const authStore = useAuthStore();
        const showPassword = ref(false);
        const form = reactive({
            email: null,
            password: null,
        })

        function onFormSubmit() {
            const payload = {
                email: form.email,
                password: form.password,
            };
            authStore.login(payload)
        }

        function togglePasswordVisibility() {
            showPassword.value = !showPassword.value;
        }

        return {
            onFormSubmit,
            form,
            trans,
            showPassword,
            togglePasswordVisibility
        }
    }
});
</script>
