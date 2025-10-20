<template>
    <div class="min-h-screen bg-gray-50 dark:bg-gray-900 transition-colors duration-300" v-if="authStore.user && authStore.user.hasOwnProperty('id')">
        <!-- Sidebar -->
        <aside class="fixed inset-y-0 left-0 z-50 w-64 bg-white dark:bg-gray-800 shadow-xl transform transition-transform duration-300 ease-in-out" :class="sidebarOpen ? 'translate-x-0' : '-translate-x-full lg:translate-x-0'">
            <!-- Logo -->
            <div class="flex items-center justify-between h-16 px-6 border-b border-gray-200 dark:border-gray-700">
                <router-link class="flex items-center space-x-2" to="/panel/dashboard">
                    <div class="w-8 h-8 bg-primary-600 rounded-lg flex items-center justify-center">
                        <span class="text-white font-bold text-lg">D</span>
                    </div>
                    <span class="text-xl font-bold text-gray-900 dark:text-white">{{ state.app.name }}</span>
                </router-link>
                <button @click="toggleSidebar" class="lg:hidden text-gray-500 hover:text-gray-700 dark:text-gray-400 dark:hover:text-gray-200">
                    <i class="fa fa-times text-lg"></i>
                </button>
            </div>

            <!-- Navigation -->
            <nav class="mt-6 px-3">
                <div class="space-y-1">
                    <template v-for="item in state.mainMenu" :key="item.name">
                        <div v-if="!item.showIfRole || (item.showIfRole && authStore.user && authStore.user.roles && authStore.user.roles.some(role => role.name === item.showIfRole))">
                            <!-- Menu item with children -->
                            <div v-if="item.children && item.children.length > 0">
                                <button 
                                    @click="toggleSubmenu(item.name)"
                                    class="group flex items-center justify-between w-full px-3 py-2 text-sm font-medium rounded-lg transition-colors duration-200"
                                    :class="isActiveRoute(item.to) ? 'bg-primary-100 text-primary-700 dark:bg-primary-900 dark:text-primary-300' : 'text-gray-700 hover:bg-gray-100 hover:text-gray-900 dark:text-gray-300 dark:hover:bg-gray-700 dark:hover:text-white'"
                                >
                                    <div class="flex items-center">
                                        <i :class="item.icon" class="mr-3 text-lg"></i>
                                        {{ item.name }}
                                    </div>
                                    <i :class="state.expandedMenus[item.name] ? 'fa fa-chevron-up' : 'fa fa-chevron-down'" class="text-sm"></i>
                                </button>
                                <!-- Submenu -->
                                <div v-if="state.expandedMenus[item.name]" class="ml-6 mt-1 space-y-1">
                                    <router-link 
                                        v-for="child in item.children" 
                                        :key="child.name"
                                        :to="child.to" 
                                        class="group flex items-center px-3 py-2 text-sm font-medium rounded-lg transition-colors duration-200"
                                        :class="isActiveRoute(child.to) ? 'bg-primary-50 text-primary-600 dark:bg-primary-800 dark:text-primary-200' : 'text-gray-600 hover:bg-gray-50 hover:text-gray-900 dark:text-gray-400 dark:hover:bg-gray-600 dark:hover:text-white'"
                                    >
                                        <i :class="child.icon" class="mr-3 text-sm"></i>
                                        {{ child.name }}
                                    </router-link>
                                </div>
                            </div>
                            <!-- Simple menu item -->
                            <div v-else>
                                <router-link 
                                    v-if="item.to" 
                                    :to="item.to" 
                                    class="group flex items-center px-3 py-2 text-sm font-medium rounded-lg transition-colors duration-200"
                                    :class="isActiveRoute(item.to) ? 'bg-primary-100 text-primary-700 dark:bg-primary-900 dark:text-primary-300' : 'text-gray-700 hover:bg-gray-100 hover:text-gray-900 dark:text-gray-300 dark:hover:bg-gray-700 dark:hover:text-white'"
                                >
                                    <i :class="item.icon" class="mr-3 text-lg"></i>
                                    {{ item.name }}
                                </router-link>
                                <button 
                                    v-else-if="item.onClick" 
                                    @click="item.onClick"
                                    class="group flex items-center w-full px-3 py-2 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 hover:text-gray-900 dark:text-gray-300 dark:hover:bg-gray-700 dark:hover:text-white transition-colors duration-200"
                                >
                                    <i :class="item.icon" class="mr-3 text-lg"></i>
                                    {{ item.name }}
                                </button>
                            </div>
                        </div>
                    </template>
                </div>
            </nav>

            <!-- Footer Link -->
            <div class="absolute bottom-0 w-full p-3" v-if="state.footerLeftLink">
                <a 
                    v-if="state.footerLeftLink.href" 
                    :href="state.footerLeftLink.href" 
                    class="flex items-center px-3 py-2 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 hover:text-gray-900 dark:text-gray-300 dark:hover:bg-gray-700 dark:hover:text-white transition-colors duration-200"
                >
                    <i :class="state.footerLeftLink.icon" class="mr-3 text-lg"></i>
                    {{ state.footerLeftLink.name }}
                </a>
                <router-link 
                    v-else 
                    :to="state.footerLeftLink.to" 
                    class="flex items-center px-3 py-2 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 hover:text-gray-900 dark:text-gray-300 dark:hover:bg-gray-700 dark:hover:text-white transition-colors duration-200"
                >
                    <i :class="state.footerLeftLink.icon" class="mr-3 text-lg"></i>
                    {{ state.footerLeftLink.name }}
                </router-link>
            </div>
        </aside>

        <!-- Main Content -->
        <div class="lg:pl-64 flex flex-col min-h-screen">
            <!-- Top Navigation -->
            <header class="sticky top-0 z-40 bg-white dark:bg-gray-800 border-b border-gray-200 dark:border-gray-700">
                <div class="flex items-center justify-between h-16 px-4 sm:px-6 lg:px-8">
                    <!-- Mobile menu button -->
                    <button @click="toggleSidebar" class="lg:hidden text-gray-500 hover:text-gray-700 dark:text-gray-400 dark:hover:text-gray-200">
                        <i class="fa fa-bars text-lg"></i>
                    </button>

                    <!-- Search and Actions -->
                    <div class="flex-1 flex items-center justify-center lg:justify-end">
                        <div class="flex items-center space-x-4">
                            <!-- Dark Mode Toggle -->
                            <button @click="toggleDarkMode" class="p-2 text-gray-500 hover:text-gray-700 dark:text-gray-400 dark:hover:text-gray-200 transition-colors duration-200">
                                <i :class="isDarkMode ? 'fa fa-sun' : 'fa fa-moon'" class="text-lg"></i>
                            </button>

                            <!-- Notifications -->
                            <button class="p-2 text-gray-500 hover:text-gray-700 dark:text-gray-400 dark:hover:text-gray-200 transition-colors duration-200 relative">
                                <i class="fa fa-bell text-lg"></i>
                                <span class="absolute -top-1 -right-1 h-4 w-4 bg-danger-500 text-white text-xs rounded-full flex items-center justify-center">3</span>
                            </button>

                            <!-- User Menu -->
                            <div class="relative">
                                <button @click="state.isAccountDropdownOpen = !state.isAccountDropdownOpen" class="flex items-center space-x-3 p-2 text-gray-700 hover:text-gray-900 dark:text-gray-300 dark:hover:text-white transition-colors duration-200">
                                    <div class="w-8 h-8 rounded-full overflow-hidden bg-gray-200 dark:bg-gray-600">
                                        <img v-if="authStore.user.avatar_thumb_url" :src="authStore.user.avatar_thumb_url" :alt="authStore.user.full_name" class="w-full h-full object-cover">
                                        <div v-else class="w-full h-full flex items-center justify-center text-gray-500 dark:text-gray-400">
                                            <i class="fa fa-user"></i>
                                        </div>
                                    </div>
                                    <div class="hidden md:block text-left">
                                        <p class="text-sm font-medium">{{ authStore.user.full_name }}</p>
                                        <p class="text-xs text-gray-500 dark:text-gray-400">{{ authStore.user.email }}</p>
                                    </div>
                                    <i class="fa fa-chevron-down text-sm"></i>
                                </button>

                                <!-- Dropdown Menu -->
                                <div v-if="state.isAccountDropdownOpen" class="absolute right-0 mt-2 w-48 bg-white dark:bg-gray-800 rounded-lg shadow-lg border border-gray-200 dark:border-gray-700 py-1 z-50">
                                    <router-link to="/panel/profile" class="flex items-center px-4 py-2 text-sm text-gray-700 hover:bg-gray-100 dark:text-gray-300 dark:hover:bg-gray-700 transition-colors duration-200">
                                        <i class="fa fa-user mr-3"></i>
                                        {{ trans('global.pages.profile') }}
                                    </router-link>
                                    <router-link to="/panel/settings" class="flex items-center px-4 py-2 text-sm text-gray-700 hover:bg-gray-100 dark:text-gray-300 dark:hover:bg-gray-700 transition-colors duration-200">
                                        <i class="fa fa-cog mr-3"></i>
                                        Configuración
                                    </router-link>
                                    <div class="border-t border-gray-200 dark:border-gray-700 my-1"></div>
                                    <button @click="onLogout" class="flex items-center w-full px-4 py-2 text-sm text-danger-600 hover:bg-danger-50 dark:text-danger-400 dark:hover:bg-danger-900 transition-colors duration-200">
                                        <i class="fa fa-sign-out-alt mr-3"></i>
                                        {{ trans('global.phrases.sign_out') }}
                                    </button>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </header>

            <!-- Page Content -->
            <main class="flex-1 bg-gray-50 dark:bg-gray-900">
                <router-view/>
            </main>

            <!-- Footer -->
            <footer class="bg-white dark:bg-gray-800 border-t border-gray-200 dark:border-gray-700 py-4 px-4 sm:px-6 lg:px-8">
                <div class="text-center text-sm text-gray-500 dark:text-gray-400" v-html="trans('global.phrases.copyright')"></div>
            </footer>
        </div>

        <!-- Mobile Overlay -->
        <div v-if="sidebarOpen" @click="toggleSidebar" class="fixed inset-0 z-40 bg-black bg-opacity-50 lg:hidden"></div>
    </div>
    
    <!-- Login/Auth Pages -->
    <template v-else>
        <router-view/>
    </template>
</template>

<script>
import {computed, onBeforeMount, reactive, ref, watch} from "vue";
import {trans} from '@/helpers/i18n';
import {useAuthStore} from "@/stores/auth";
import {useGlobalStateStore} from "@/stores";
import {useRoute} from "vue-router";
import {useAlertStore} from "@/stores";
import {getAbilitiesForRoute} from "@/helpers/routing";

export default {
    name: "app",
    setup() {
        const alertStore = useAlertStore();
        const authStore = useAuthStore();
        const globalStateStore = useGlobalStateStore();
        const route = useRoute();

        const sidebarOpen = ref(false);
        const isDarkMode = ref(false);

        const isLoading = computed(() => {
            var value = false;
            for(var i in globalStateStore.loadingElements) {
                if(globalStateStore.loadingElements[i]){
                    value = true;
                    break;
                }
            }
            return value || globalStateStore.isUILoading;
        })

        const state = reactive({
            mainMenu: [
                {
                    name: trans('global.pages.home'),
                    icon: 'fa fa-tachometer-alt',
                    showDesktop: true,
                    showMobile: true,
                    requiresAbility: false,
                    to: '/panel/dashboard',
                },
                {
                    name: trans('global.pages.users'),
                    icon: 'fa fa-users',
                    showDesktop: true,
                    showMobile: true,
                    requiresAbility: false, // Temporalmente sin verificación de habilidades
                    to: '/panel/users/list',
                    children: [
                        {
                            name: trans('global.phrases.all_records'),
                            icon: 'fa fa-list',
                            showDesktop: true,
                            showMobile: true,
                            requiresAbility: false, // Temporalmente sin verificación de habilidades
                            to: '/panel/users/list',
                        },
                        {
                            name: trans('global.buttons.add_new'),
                            icon: 'fa fa-plus',
                            showDesktop: true,
                            showMobile: true,
                            requiresAbility: false, // Temporalmente sin verificación de habilidades
                            to: '/panel/users/create',
                        }
                    ]
                },
                {
                    name: trans('global.phrases.sign_out'),
                    icon: 'fa fa-sign-out-alt',
                    showDesktop: false,
                    showMobile: true,
                    showIfRole: false,
                    onClick: onLogout,
                    to: '',
                }
            ],
            headerLeftLink: {
                name: trans('global.buttons.new_record'),
                icon: 'fa fa-plus',
                to: '',
                href: '#',
            },
            footerLeftLink: {
                name: trans('global.buttons.documentation'),
                icon: 'fa fa-book',
                to: '',
                href: '#',
            },
            isAccountDropdownOpen: false,
            isMobileMenuOpen: false,
            currentExpandedMenuItem: null,
            expandedMenus: {},
            app: window.AppConfig,
        });

        function toggleSidebar() {
            sidebarOpen.value = !sidebarOpen.value;
        }

        function toggleSubmenu(menuName) {
            state.expandedMenus[menuName] = !state.expandedMenus[menuName];
        }

        function toggleDarkMode() {
            isDarkMode.value = !isDarkMode.value;
            if (isDarkMode.value) {
                document.documentElement.classList.add('dark');
                localStorage.setItem('darkMode', 'true');
            } else {
                document.documentElement.classList.remove('dark');
                localStorage.setItem('darkMode', 'false');
            }
        }

        function isActiveRoute(routePath) {
            // Normalizar las rutas para comparación
            const currentPath = route.path;
            const targetPath = routePath;
            
            // Si la ruta actual coincide exactamente con la ruta objetivo
            if (currentPath === targetPath) {
                return true;
            }
            
            // Si la ruta actual empieza con la ruta objetivo (para subrutas)
            if (currentPath.startsWith(targetPath) && targetPath !== '/') {
                return true;
            }
            
            return false;
        }

        function onLogout() {
            authStore.logout()
        }

        // Initialize dark mode from localStorage
        function initDarkMode() {
            const savedDarkMode = localStorage.getItem('darkMode');
            if (savedDarkMode === 'true') {
                isDarkMode.value = true;
                document.documentElement.classList.add('dark');
            }
        }

        onBeforeMount(() => {
            initDarkMode();
            if (route.query.hasOwnProperty('verified') && route.query.verified) {
                alertStore.success(trans('global.phrases.email_verified'));
            }
        });

        // Close dropdown when clicking outside
        watch(() => state.isAccountDropdownOpen, (isOpen) => {
            if (isOpen) {
                const handleClickOutside = (event) => {
                    if (!event.target.closest('.relative')) {
                        state.isAccountDropdownOpen = false;
                    }
                };
                document.addEventListener('click', handleClickOutside);
                return () => document.removeEventListener('click', handleClickOutside);
            }
        });

        return {
            state,
            authStore,
            globalStateStore,
            trans,
            onLogout,
            isLoading,
            sidebarOpen,
            isDarkMode,
            toggleSidebar,
            toggleSubmenu,
            toggleDarkMode,
            isActiveRoute,
        }
    }
};
</script>
