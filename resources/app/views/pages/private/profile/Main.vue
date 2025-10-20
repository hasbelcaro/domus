<template>
    <div class="p-6">
        <div class="bg-white dark:bg-gray-800 rounded-lg shadow-soft border border-gray-200 dark:border-gray-700 p-8">
            <div class="mb-6">
                <h1 class="text-2xl font-bold text-gray-900 dark:text-white mb-2">Mi Perfil</h1>
                <nav class="flex" aria-label="Breadcrumb">
                    <ol class="inline-flex items-center space-x-1 md:space-x-3">
                        <li class="inline-flex items-center">
                            <a href="/panel/dashboard" class="inline-flex items-center text-sm font-medium text-gray-500 hover:text-gray-700 dark:text-gray-400 dark:hover:text-white">
                                <i class="fa fa-home mr-2"></i>
                                Inicio
                            </a>
                        </li>
                        <li>
                            <div class="flex items-center">
                                <i class="fa fa-chevron-right text-gray-400 mx-2"></i>
                                <span class="text-sm font-medium text-gray-900 dark:text-white">Mi Perfil</span>
                            </div>
                        </li>
                    </ol>
                </nav>
            </div>

            <div class="grid grid-cols-1 lg:grid-cols-3 gap-8">
                <!-- Información del Usuario -->
                <div class="lg:col-span-2">
                    <div class="bg-gray-50 dark:bg-gray-700 rounded-lg p-6">
                        <h3 class="text-lg font-semibold text-gray-900 dark:text-white mb-4">Información Personal</h3>
                        
                        <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
                            <div>
                                <label class="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-2">
                                    Nombre
                                </label>
                                <p class="text-gray-900 dark:text-white">Juan Carlos</p>
                            </div>
                            
                            <div>
                                <label class="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-2">
                                    Apellido
                                </label>
                                <p class="text-gray-900 dark:text-white">Pérez García</p>
                            </div>
                            
                            <div>
                                <label class="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-2">
                                    Email
                                </label>
                                <p class="text-gray-900 dark:text-white">juan.perez@ejemplo.com</p>
                            </div>
                            
                            <div>
                                <label class="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-2">
                                    Rol
                                </label>
                                <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium bg-primary-100 text-primary-800 dark:bg-primary-900 dark:text-primary-200">
                                    Administrador
                                </span>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Avatar y Acciones -->
                <div class="space-y-6">
                    <div class="text-center">
                        <div class="w-32 h-32 mx-auto bg-primary-100 dark:bg-primary-900 rounded-full flex items-center justify-center mb-4">
                            <i class="fa fa-user text-4xl text-primary-600 dark:text-primary-400"></i>
                        </div>
                        <h4 class="text-lg font-semibold text-gray-900 dark:text-white">Juan Carlos Pérez</h4>
                        <p class="text-gray-500 dark:text-gray-400">Administrador</p>
                    </div>

                    <div class="space-y-3">
                        <button class="w-full px-4 py-2 text-sm font-medium text-white bg-primary-600 hover:bg-primary-700 rounded-md transition-colors duration-200">
                            <i class="fa fa-edit mr-2"></i>
                            Editar Perfil
                        </button>
                        
                        <button class="w-full px-4 py-2 text-sm font-medium text-gray-700 dark:text-gray-300 bg-white dark:bg-gray-700 border border-gray-300 dark:border-gray-600 rounded-md hover:bg-gray-50 dark:hover:bg-gray-600 transition-colors duration-200">
                            <i class="fa fa-key mr-2"></i>
                            Cambiar Contraseña
                        </button>
                    </div>
                </div>
            </div>
        </div>
    </div>
</template>

<script>
import {defineComponent} from "vue";

export default defineComponent({
    name: 'Profile',
    setup() {
        return {
            // Datos del usuario vendrían de un store o API
        }
    }
});
</script>