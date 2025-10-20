<template>
    <div class="min-h-screen bg-white dark:bg-gray-900 flex">
        <!-- Left Column - Sign In Form -->
        <div class="flex-1 flex items-center justify-center p-8">
            <div class="w-full max-w-md">
                <!-- Back to dashboard link -->
                <div class="mb-8">
                    <a href="#" class="text-gray-500 hover:text-gray-700 dark:text-gray-400 dark:hover:text-gray-300 text-sm transition-colors duration-200">
                        ← Back to dashboard
                    </a>
                </div>
                
                <!-- Auth Form Card -->
                <div class="bg-white dark:bg-gray-800 rounded-2xl shadow-soft-lg border border-gray-200 dark:border-gray-700 p-8">
                    <slot></slot>
                </div>
            </div>
        </div>

        <!-- Right Column - Branding -->
        <div class="hidden lg:flex lg:flex-1 bg-gradient-to-br from-primary-600 to-primary-800 relative overflow-hidden">
            <!-- Grid Pattern Background -->
            <div class="absolute inset-0 opacity-10">
                <div class="grid grid-cols-8 grid-rows-8 h-full w-full">
                    <div v-for="i in 64" :key="i" 
                         :class="[
                             'border border-white/20',
                             Math.random() > 0.7 ? 'bg-white/10' : ''
                         ]">
                    </div>
                </div>
            </div>
            
            <!-- Content -->
            <div class="relative z-10 flex flex-col items-center justify-center text-center text-white p-8">
                <!-- Logo -->
                <div class="mb-8">
                    <div class="flex items-center justify-center mb-4">
                        <div class="flex space-x-1">
                            <div class="w-2 h-8 bg-white rounded-sm"></div>
                            <div class="w-2 h-12 bg-white rounded-sm"></div>
                            <div class="w-2 h-6 bg-white rounded-sm"></div>
                        </div>
                        <span class="ml-4 text-3xl font-bold">TailAdmin</span>
                    </div>
                    <p class="text-white/80 text-sm max-w-xs">
                        Free and Open-Source Tailwind CSS Admin Dashboard Template
                    </p>
                </div>
            </div>

            <!-- Dark Mode Toggle -->
            <div class="absolute bottom-6 right-6">
                <button @click="toggleDarkMode" 
                        class="w-10 h-10 bg-white/20 hover:bg-white/30 rounded-full flex items-center justify-center transition-colors duration-200">
                    <i class="fa fa-moon text-white"></i>
                </button>
            </div>
        </div>
    </div>
</template>

<script>

import {defineComponent, ref, onMounted} from 'vue'
import {trans} from '@/helpers/i18n';

export default defineComponent({
    name: "Auth",
    setup() {
        let AppConfig = window.AppConfig;
        const isDarkMode = ref(false);

        const toggleDarkMode = () => {
            isDarkMode.value = !isDarkMode.value;
            if (isDarkMode.value) {
                document.documentElement.classList.add('dark');
                localStorage.setItem('darkMode', 'true');
            } else {
                document.documentElement.classList.remove('dark');
                localStorage.setItem('darkMode', 'false');
            }
        };

        onMounted(() => {
            const savedDarkMode = localStorage.getItem('darkMode');
            if (savedDarkMode === 'true') {
                isDarkMode.value = true;
                document.documentElement.classList.add('dark');
            }
        });

        return {
            trans,
            AppConfig,
            isDarkMode,
            toggleDarkMode
        }
    }
});
</script>
