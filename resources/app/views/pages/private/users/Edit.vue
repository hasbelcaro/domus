<template>
    <div class="p-6">
        <div class="bg-white dark:bg-gray-800 rounded-lg shadow-soft border border-gray-200 dark:border-gray-700 p-8">
            <div class="mb-6">
                <h1 class="text-2xl font-bold text-gray-900 dark:text-white mb-2">Editar Usuario</h1>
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
                                <a href="/panel/users/list" class="text-sm font-medium text-gray-500 hover:text-gray-700 dark:text-gray-400 dark:hover:text-white">Usuarios</a>
                            </div>
                        </li>
                        <li>
                            <div class="flex items-center">
                                <i class="fa fa-chevron-right text-gray-400 mx-2"></i>
                                <span class="text-sm font-medium text-gray-900 dark:text-white">Editar Usuario</span>
                            </div>
                        </li>
                    </ol>
                </nav>
            </div>

            <form @submit.prevent="onSubmit" class="space-y-6">
                <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                    <div>
                        <label class="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-2">
                            Nombre *
                        </label>
                        <input 
                            v-model="form.first_name" 
                            type="text" 
                            required
                            class="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-md shadow-sm focus:outline-none focus:ring-primary-500 focus:border-primary-500 dark:bg-gray-700 dark:text-white"
                            placeholder="Ingresa el nombre"
                        />
                    </div>
                    
                    <div>
                        <label class="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-2">
                            Apellido *
                        </label>
                        <input 
                            v-model="form.last_name" 
                            type="text" 
                            required
                            class="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-md shadow-sm focus:outline-none focus:ring-primary-500 focus:border-primary-500 dark:bg-gray-700 dark:text-white"
                            placeholder="Ingresa el apellido"
                        />
                    </div>
                    
                    <div>
                        <label class="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-2">
                            Email *
                        </label>
                        <input 
                            v-model="form.email" 
                            type="email" 
                            required
                            class="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-md shadow-sm focus:outline-none focus:ring-primary-500 focus:border-primary-500 dark:bg-gray-700 dark:text-white"
                            placeholder="usuario@ejemplo.com"
                        />
                    </div>
                    
                    <div>
                        <label class="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-2">
                            Nueva Contraseña
                        </label>
                        <input 
                            v-model="form.password" 
                            type="password"
                            class="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-md shadow-sm focus:outline-none focus:ring-primary-500 focus:border-primary-500 dark:bg-gray-700 dark:text-white"
                            placeholder="Dejar vacío para mantener la actual"
                        />
                    </div>
                </div>

                <div class="flex items-center justify-end space-x-3 pt-6 border-t border-gray-200 dark:border-gray-700">
                    <a 
                        href="/panel/users/list" 
                        class="px-4 py-2 text-sm font-medium text-gray-700 dark:text-gray-300 bg-white dark:bg-gray-700 border border-gray-300 dark:border-gray-600 rounded-md hover:bg-gray-50 dark:hover:bg-gray-600 transition-colors duration-200"
                    >
                        <i class="fa fa-arrow-left mr-2"></i>
                        Cancelar
                    </a>
                    <button 
                        type="submit"
                        class="px-4 py-2 text-sm font-medium text-white bg-primary-600 hover:bg-primary-700 rounded-md transition-colors duration-200"
                    >
                        <i class="fa fa-save mr-2"></i>
                        Actualizar Usuario
                    </button>
                </div>
            </form>
        </div>
    </div>
</template>

<script>
import {defineComponent, reactive, onMounted} from "vue";
import {useRoute} from "vue-router";

export default defineComponent({
    name: 'EditUser',
    setup() {
        const route = useRoute();
        const form = reactive({
            first_name: 'Juan',
            last_name: 'Pérez',
            email: 'juan.perez@ejemplo.com',
            password: '',
        });

        function onSubmit() {
            console.log('Updating user:', form);
            // Aquí iría la lógica para actualizar el usuario
            alert('Usuario actualizado exitosamente!');
        }

        onMounted(() => {
            // Aquí cargarías los datos del usuario basado en route.params.id
            console.log('Editing user ID:', route.params.id);
        });

        return {
            form,
            onSubmit
        }
    }
});
</script>