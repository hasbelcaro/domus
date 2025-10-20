<template>
    <div class="overflow-hidden">
        <div class="overflow-x-auto">
            <table class="min-w-full divide-y divide-gray-200 dark:divide-gray-700">
                <thead class="bg-gray-50 dark:bg-gray-700">
                <tr>
                    <th v-for="(item, i) in headers" :key="i" scope="col" class="px-6 py-3 text-left text-xs font-medium text-gray-500 dark:text-gray-300 uppercase tracking-wider">
                        <div class="flex items-center space-x-2">
                            <span>{{ item }}</span>
                            <div class="flex flex-col" v-if="sorting.hasOwnProperty(i) && sorting[i]">
                                <button @click.prevent="onSortChange(i, 'asc')" :class="sortControlClasses(i, 'asc')" class="text-xs hover:text-primary-600 dark:hover:text-primary-400 transition-colors duration-200">
                                    <i class="fa fa-caret-up"></i>
                                </button>
                                <button @click.prevent="onSortChange(i, 'desc')" :class="sortControlClasses(i, 'desc')" class="text-xs hover:text-primary-600 dark:hover:text-primary-400 transition-colors duration-200">
                                    <i class="fa fa-caret-down"></i>
                                </button>
                            </div>
                        </div>
                    </th>
                    <th v-if="actions" scope="col" class="px-6 py-3 text-right text-xs font-medium text-gray-500 dark:text-gray-300 uppercase tracking-wider">
                        {{ trans('global.actions.name') }}
                    </th>
                </tr>
                </thead>
                <tbody v-if="records && records.length && !$props.isLoading" class="bg-white dark:bg-gray-800 divide-y divide-gray-200 dark:divide-gray-700">
                <tr v-for="(record, i) in records" :key="i" class="hover:bg-gray-50 dark:hover:bg-gray-700 transition-colors duration-200">
                    <td v-for="(header, j) in headers" :key="j" class="px-6 py-4 whitespace-nowrap text-sm text-gray-900 dark:text-gray-100">
                        <slot :item="record" :name="'content-'+j">
                            {{ record && record.hasOwnProperty(j) ? record[j] : '' }}
                        </slot>
                    </td>
                    <td v-if="actions" class="px-6 py-4 whitespace-nowrap text-right text-sm font-medium">
                        <div class="flex items-center justify-end space-x-2">
                            <template v-for="(action, j) in actions" :key="j">
                                <router-link 
                                    v-if="action.hasOwnProperty('to') && action.to" 
                                    :to="getActionPage(action, record)" 
                                    :class="getActionClass(action)" 
                                    :title="action.name"
                                    class="inline-flex items-center px-3 py-1.5 text-xs font-medium rounded-md transition-colors duration-200"
                                >
                                    <i v-if="action.icon" :class="action.icon" class="mr-1"></i>
                                    <span v-if="(!action.hasOwnProperty('showName') || action.showName)" v-html="action.name"></span>
                                </router-link>
                                <button 
                                    v-else 
                                    :class="getActionClass(action)" 
                                    @click="onActionClick({action: action, item: record})" 
                                    :title="action.name"
                                    class="inline-flex items-center px-3 py-1.5 text-xs font-medium rounded-md transition-colors duration-200"
                                >
                                    <i v-if="action.icon" :class="action.icon" class="mr-1"></i>
                                    <span v-if="(!action.hasOwnProperty('showName') || action.showName)" v-html="action.name"></span>
                                </button>
                            </template>
                        </div>
                    </td>
                </tr>
                </tbody>
                <tbody v-else>
                <tr>
                    <td :colspan="headersLength" class="px-6 py-12 text-center">
                        <template v-if="$props.isLoading">
                            <div class="flex flex-col items-center space-y-4">
                                <Spinner :text-new-line="true"></Spinner>
                                <p class="text-gray-500 dark:text-gray-400">Cargando datos...</p>
                            </div>
                        </template>
                        <template v-else>
                            <div class="flex flex-col items-center space-y-4">
                                <div class="w-16 h-16 bg-gray-100 dark:bg-gray-700 rounded-full flex items-center justify-center">
                                    <i class="fa fa-inbox text-2xl text-gray-400 dark:text-gray-500"></i>
                                </div>
                                <div>
                                    <p class="text-gray-500 dark:text-gray-400 text-lg font-medium">{{ trans('global.phrases.no_records') }}</p>
                                    <p class="text-gray-400 dark:text-gray-500 text-sm">No hay datos para mostrar en este momento</p>
                                </div>
                            </div>
                        </template>
                    </td>
                </tr>
                </tbody>
            </table>
        </div>
    </div>

    <!-- Pagination -->
    <div v-if="lastPage && lastPage > 1 && !$props.isLoading" class="bg-white dark:bg-gray-800 px-4 py-3 border-t border-gray-200 dark:border-gray-700 sm:px-6">
        <Pager :page-count="lastPage" :value="currentPage" @input="onPagerInput"/>
    </div>
</template>

<script>
import {trans} from "@/helpers/i18n";
import {computed, defineComponent, reactive} from "vue";
import Pager from "@/views/components/Pager";
import Spinner from "@/views/components/icons/Spinner";

export default defineComponent({
    components: {Spinner, Pager},
    emits: ['pageChanged', 'action', 'sort'],
    props: {
        id: {
            type: String,
            default: "",
        },
        headers: {
            type: [Array, Object],
            default: [],
        },
        records: {
            type: [Array, Object],
            default: [],
        },
        actions: {
            type: [Array, Object],
            default: [],
        },
        sorting: {
            type: [Object],
            default: {}
        },
        pagination: {
            type: Object,
            default: {
                meta: {
                    current_page: 1,
                    last_page: 1,
                },
                links: null,
            },
        },
        isLoading: {
            type: Boolean,
            default: false,
        },
    },
    setup(props, {emit}) {

        const currentSort = reactive({column: null, direction: 'ASC'});

        const headersLength = computed(() => {
            let total = 0;
            for (let i in props.headers) {
                total++;
            }
            if (props.actions) {
                total++;
            }
            return total;
        })

        function getPaginationMeta(key) {
            let value = null;
            if (props.pagination) {
                if (props.pagination.hasOwnProperty('meta') && props.pagination.meta) {
                    if (props.pagination.meta.hasOwnProperty(key)) {
                        value = props.pagination.meta[key];
                    }
                }
            }
            return value;
        }

        function getActionPage(action, record) {
            if (!action.hasOwnProperty('to')) {
                return '#';
            }
            for (let key in record) {
                if (action.to.indexOf('{' + key + '}') !== -1) {
                    return action.to.replace('{' + key + '}', record[key]);
                }
            }
            return action.to;
        }

        function getActionClass(action) {
            let classes = '';
            
            if (action.hasOwnProperty('danger') && action.danger) {
                classes = 'bg-danger-100 text-danger-800 hover:bg-danger-200 dark:bg-danger-900 dark:text-danger-200 dark:hover:bg-danger-800';
            } else {
                classes = 'bg-primary-100 text-primary-800 hover:bg-primary-200 dark:bg-primary-900 dark:text-primary-200 dark:hover:bg-primary-800';
            }

            return classes;
        }

        function onPagerInput(page) {
            emit('pageChanged', page);
        }

        function onActionClick(params) {
            emit('action', params)
        }

        function onSortChange(column, direction) {
            if (currentSort.column === column && currentSort.direction === direction) {
                clearSorting();
            } else {
                currentSort.column = column;
                currentSort.direction = direction;
            }
            emit('sort', {column: currentSort.column, direction: currentSort.direction});
        }

        function sortControlClasses(column, direction) {
            if (currentSort.column === column && currentSort.direction === direction) {
                return 'text-primary-600 dark:text-primary-400'
            }
            return 'text-gray-400 dark:text-gray-500';
        }

        function clearSorting() {
            currentSort.column = null;
            currentSort.direction = null;
        }

        const currentPage = computed(() => {
            return getPaginationMeta('current_page');
        })
        const lastPage = computed(() => {
            return getPaginationMeta('last_page')
        })

        return {
            currentPage,
            lastPage,
            getActionClass,
            getActionPage,
            onActionClick,
            onPagerInput,
            onSortChange,
            sortControlClasses,
            headersLength,
            trans,
        }
    }
});
</script>
