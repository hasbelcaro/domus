<template>
    <div class="p-6">
        <div class="bg-white dark:bg-gray-800 rounded-lg shadow-soft border border-gray-200 dark:border-gray-700 p-8">
            <div class="text-center">
                <h1 class="text-4xl font-bold text-gray-900 dark:text-white mb-4">¡Bienvenido al Dashboard!</h1>
                <p class="text-gray-600 dark:text-gray-400 text-lg mb-6">Esta es la página principal de tu aplicación</p>
                
                <div class="grid grid-cols-1 md:grid-cols-3 gap-6 mt-8">
                    <div class="bg-primary-50 dark:bg-primary-900 p-6 rounded-lg">
                        <div class="text-primary-600 dark:text-primary-400 text-3xl mb-2">
                            <i class="fa fa-users"></i>
                        </div>
                        <h3 class="text-lg font-semibold text-primary-900 dark:text-primary-100">Usuarios</h3>
                        <p class="text-primary-700 dark:text-primary-300">Gestiona los usuarios del sistema</p>
                    </div>
                    
                    <div class="bg-success-50 dark:bg-success-900 p-6 rounded-lg">
                        <div class="text-success-600 dark:text-success-400 text-3xl mb-2">
                            <i class="fa fa-chart-bar"></i>
                        </div>
                        <h3 class="text-lg font-semibold text-success-900 dark:text-success-100">Estadísticas</h3>
                        <p class="text-success-700 dark:text-success-300">Visualiza datos importantes</p>
                    </div>
                    
                    <div class="bg-warning-50 dark:bg-warning-900 p-6 rounded-lg">
                        <div class="text-warning-600 dark:text-warning-400 text-3xl mb-2">
                            <i class="fa fa-cog"></i>
                        </div>
                        <h3 class="text-lg font-semibold text-warning-900 dark:text-warning-100">Configuración</h3>
                        <p class="text-warning-700 dark:text-warning-300">Ajusta las preferencias</p>
                    </div>
                </div>
                
                <div class="mt-8">
                    <p class="text-gray-500 dark:text-gray-400">
                        <i class="fa fa-calendar mr-2"></i>
                        {{ new Date().toLocaleDateString('es-ES', { 
                            weekday: 'long', 
                            year: 'numeric', 
                            month: 'long', 
                            day: 'numeric' 
                        }) }}
                    </p>
                </div>
            </div>
        </div>
    </div>
</template>

<script>
import {defineComponent} from 'vue';

export default defineComponent({
    name: 'Dashboard',
    setup() {
        return {
            // No necesitamos nada especial aquí por ahora
        }
    }
});
</script>
