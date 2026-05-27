<script setup lang="ts">
// El interruptor reactivo que inventó Vue para abrir/cerrar (igual al del profe)
const open = defineModel<boolean>('open', { default: false })

// Las propiedades para cambiarle el texto desde afuera (igual al del profe)
defineProps<{
    title: string
    description?: string
}>()
</script>

<template>
    <div v-if="open"
        class="fixed inset-0 z-50 flex items-center justify-center bg-gray-200 bg-opacity-60 backdrop-blur-sm px-4">

        <div class="bg-blue-950 border border-blue-800 rounded-xl shadow-2xl w-full max-w-md p-6">

            <h3 class="text-xl font-bold text-yellow-500 mb-2">{{ title }}</h3>
            <p v-if="description" class="text-gray-300 text-sm mb-6">{{ description }}</p>

            <slot />

        </div>
    </div>
</template>