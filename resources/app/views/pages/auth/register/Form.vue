<template>
    <Alert class="mb-4"/>
    <form id="register-form" @submit.prevent="onFormSubmit" class="space-y-4">
        <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
            <div>
                <label for="first_name" class="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-2">
                    {{ trans('users.labels.first_name') }}*
                </label>
                <input 
                    type="text" 
                    id="first_name" 
                    name="first_name" 
                    v-model="form.first_name" 
                    required
                    class="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary-500 dark:focus:ring-primary-600 dark:bg-gray-700 dark:text-white text-gray-900 placeholder-gray-500 dark:placeholder-gray-400"
                    placeholder="First name"
                />
            </div>
            <div>
                <label for="last_name" class="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-2">
                    {{ trans('users.labels.last_name') }}*
                </label>
                <input 
                    type="text" 
                    id="last_name" 
                    name="last_name" 
                    v-model="form.last_name" 
                    required
                    class="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary-500 dark:focus:ring-primary-600 dark:bg-gray-700 dark:text-white text-gray-900 placeholder-gray-500 dark:placeholder-gray-400"
                    placeholder="Last name"
                />
            </div>
        </div>
        <div>
            <label for="email" class="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-2">
                {{ trans('users.labels.email') }}*
            </label>
            <input 
                type="email" 
                id="email" 
                name="email" 
                v-model="form.email" 
                required
                class="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary-500 dark:focus:ring-primary-600 dark:bg-gray-700 dark:text-white text-gray-900 placeholder-gray-500 dark:placeholder-gray-400"
                placeholder="Enter your email"
            />
        </div>
        <div>
            <label for="password" class="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-2">
                {{ trans('users.labels.password') }}*
            </label>
            <input 
                type="password" 
                id="password" 
                name="password" 
                v-model="form.password" 
                required
                class="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary-500 dark:focus:ring-primary-600 dark:bg-gray-700 dark:text-white text-gray-900 placeholder-gray-500 dark:placeholder-gray-400"
                placeholder="Create a password"
            />
        </div>
        <div>
            <label for="password-confirm" class="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-2">
                {{ trans('users.labels.confirm_password') }}*
            </label>
            <input 
                type="password" 
                id="password-confirm" 
                name="password-confirm" 
                v-model="form.passwordConfirm" 
                required
                class="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary-500 dark:focus:ring-primary-600 dark:bg-gray-700 dark:text-white text-gray-900 placeholder-gray-500 dark:placeholder-gray-400"
                placeholder="Confirm your password"
            />
        </div>
    </form>
</template>

<script>
import {reactive, defineComponent} from "vue";
import {trans} from "@/helpers/i18n"
import {useAuthStore} from "@/stores";
import Alert from "@/views/components/Alert";

export default defineComponent({
    name: "RegisterForm",
    components: {
        Alert,
    },
    setup() {
        const authStore = useAuthStore();
        const form = reactive({
            first_name: null,
            middle_name: null,
            last_name: null,
            email: null,
            password: null,
            passwordConfirm: null,
        })

        function onFormSubmit() {
            const payload = {
                first_name: form.first_name,
                middle_name: form.middle_name,
                last_name: form.last_name,
                email: form.email,
                password: form.password,
                password_confirmation: form.passwordConfirm,
            };

            authStore.register(payload)
        }

        return {
            onFormSubmit,
            form,
            trans
        }
    }
});
</script>
