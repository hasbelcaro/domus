<template>
    <div class="p-6">
        <Alert class="mb-6"/>
        
        <!-- Page Header -->
        <div class="mb-8">
            <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between">
                <div class="mb-4 sm:mb-0">
                    <h1 class="text-2xl font-bold text-gray-900 dark:text-white mb-2">{{ $props.title }}</h1>
                    <!-- Breadcrumbs -->
                    <nav class="flex" aria-label="Breadcrumb" v-if="$props.breadcrumbs.length > 0">
                        <ol class="inline-flex items-center space-x-1 md:space-x-3">
                            <li class="inline-flex items-center">
                                <router-link :to="toUrl('/dashboard')" class="inline-flex items-center text-sm font-medium text-gray-500 hover:text-gray-700 dark:text-gray-400 dark:hover:text-white transition-colors duration-200">
                                    <i class="fa fa-home mr-2"></i>
                                    {{ trans('global.pages.home') }}
                                </router-link>
                            </li>
                            <li v-for="(item, index) in $props.breadcrumbs" :key="index" :aria-current="index < ($props.breadcrumbs.length -1) ? 'page' : ''">
                                <div class="flex items-center">
                                    <i class="fa fa-chevron-right text-gray-400 mx-2"></i>
                                    <router-link v-if="index < ($props.breadcrumbs.length -1)" :to="item.to" class="text-sm font-medium text-gray-500 hover:text-gray-700 dark:text-gray-400 dark:hover:text-white transition-colors duration-200">{{ item.name }}</router-link>
                                    <span v-else class="text-sm font-medium text-gray-900 dark:text-white" v-text="item.name"></span>
                                </div>
                            </li>
                        </ol>
                    </nav>
                </div>
                
                <!-- Page Actions -->
                <div class="flex items-center space-x-3" v-if="$props.actions.length > 0">
                    <template v-for="action in $props.actions" :key="action.id">
                        <Button 
                            v-if="action.hasOwnProperty('to') && action.to" 
                            :to="action.to" 
                            :title="action.name" 
                            :icon="action.hasOwnProperty('icon') ? action.icon : null" 
                            :theme="action.hasOwnProperty('theme') ? action.theme : 'primary'" 
                            :label="action.name"
                            class="transition-all duration-200 hover:shadow-md"
                        />
                        <Button 
                            v-else 
                            @click="onPageActionClick({action: action})" 
                            :title="action.name" 
                            :icon="action.hasOwnProperty('icon') ? action.icon : null" 
                            :theme="action.hasOwnProperty('theme') ? action.theme : 'primary'" 
                            :label="action.name"
                            class="transition-all duration-200 hover:shadow-md"
                        />
                    </template>
                </div>
            </div>
        </div>

        <!-- Main Content -->
        <div class="bg-white dark:bg-gray-800 rounded-lg shadow-soft border border-gray-200 dark:border-gray-700 overflow-hidden">
            <template v-if="isElementLoading">
                <div class="flex items-center justify-center py-12">
                    <div class="flex flex-col items-center space-y-4">
                        <Spinner/>
                        <p class="text-gray-500 dark:text-gray-400">Cargando...</p>
                    </div>
                </div>
            </template>
            <slot v-else></slot>
        </div>
    </div>
</template>

<script>
import {computed, defineComponent} from "vue";
import {trans} from "@/helpers/i18n";
import {toUrl} from "@/helpers/routing";
import Button from "@/views/components/input/Button";
import Alert from "@/views/components/Alert";
import Spinner from "@/views/components/icons/Spinner";
import {useGlobalStateStore} from "@/stores";
import {storeToRefs} from "pinia";

export default defineComponent({
    name: "Page",
    components: {Alert, Button, Spinner},
    props: {
        id: {
            type: String,
            default: "",
        },
        title: {
            type: String,
            default: "",
        },
        breadcrumbs: {
            type: Array,
            default: []
        },
        actions: {
            type: Array,
            default: []
        },
        isLoading: {
            type: Boolean,
            default: false,
        },
    },
    emits: ['action'],
    setup(props, {emit}) {
        function onPageActionClick(data) {
            emit('action', data);
        }

        const isElementLoading = computed(() => {
            return useGlobalStateStore().loadingElements[props.id] || props.isLoading;
        });

        return {
            trans,
            toUrl,
            onPageActionClick,
            isElementLoading
        }
    }
})
</script>
