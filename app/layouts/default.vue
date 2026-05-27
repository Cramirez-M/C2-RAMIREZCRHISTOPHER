<script setup lang="ts">
const route = useRoute()

// Revisa si el botón está seleccionado
const isActive = (to: string) => route.path === to

const navigationItems = [
    { label: 'Inicio', to: '/' },
    { label: 'Admin', to: '/admin' },
]
</script>

<template>
    <div class="min-h-screen bg-gray-50">
        <header class="border-b bg-blue-950 shadow-sm sticky top-0">
            <div class="mx-auto flex max-w-7xl items-center justify-between p-4 sm:px-6">
                <div class="flex flex-row justify-center items-center">
                    <h1 class="text-lg font-bold text-gray-100">Panel de Eventos</h1>
                    <p class="text-yellow-500 font-bold tracking-widest px-4">USM Events</p>

                </div>

                <nav class="flex gap-2">
                    <NuxtLink v-for="item in navigationItems" :key="item.to" :to="item.to"
                        class="rounded-lg px-4 py-2 text-sm font-medium transition-colors border"
                        :class="isActive(item.to) ?
                            'border-blue-300 bg-blue-50 text-blue-700 shadow-sm'
                            : 'border-transparent bg-transparent text-gray-600 hover:border-gray-200 hover:bg-gray-50'">
                        {{ item.label }}
                    </NuxtLink>
                </nav>
            </div>
        </header>

        <main class="mx-auto max-w-7xl p-4 sm:p-6">
            <slot />
        </main>
    </div>
</template>