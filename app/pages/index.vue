<script setup lang="ts">
import type { Evento } from '~/types/evento'
import type { Inscrito } from '~/types/inscrito'

// conexion a la bd
const { data: eventos, pending } = await useFetch<Evento[]>('/api/eventos') //traemos las bd convertidas en listas
const { data: inscritos, refresh: recargarInscritos } = await useFetch<Inscrito[]>('/api/inscritos')

//contar inscritos
const contarInscritos = (idDelEvento: number) => {
    if (!inscritos.value) return 0
    const genteAnotada = inscritos.value.filter(persona => persona.eventoId === idDelEvento)
    return genteAnotada.length
}

// variables reactivas para que funcione el Modal (abrir, cerrar, etc.)
const modalAbierto = ref(false)
const eventoAInscribirId = ref(0)
const nombreUsuario = ref('')
const guardando = ref(false)

// funciones del Modal
function abrirModal(idEvento: number) {
    eventoAInscribirId.value = idEvento
    nombreUsuario.value = ''
    modalAbierto.value = true
}

function cerrarModal() {
    modalAbierto.value = false
    eventoAInscribirId.value = 0
}

// 3. Función para guardar usando post
async function inscribirse() {
    if (!nombreUsuario.value) return //si esta vacio nos salimos de inmediato de la funcion
    guardando.value = true // 

    try {
        await $fetch('/api/inscritos', {
            method: 'POST',
            body: {
                nombre: nombreUsuario.value,
                eventoId: eventoAInscribirId.value
            }
        })

        cerrarModal()
        await recargarInscritos() //refrescamos la bd
        alert('¡Inscripción confirmada con éxito!')
    } catch (error) {
        alert('Hubo un error al procesar tu inscripción.')
    } finally {
        guardando.value = false
    }
}
</script>

<template>
    <div class="space-y-10">

        <section class="rounded-xl border border-gray-200 bg-white p-8 shadow-sm">
            <p class="text-sm font-semibold uppercase tracking-wider text-blue-600">Usm Events</p>
            <h2 class="mt-2 text-3xl font-bold text-gray-800">
                Bienvenido al Panel de Eventos
            </h2>
            <p class="mt-4 max-w-3xl text-gray-600">
                Desde aquí puedes visualizar y unirte a las distintas actividades de nuestra sede. Revisa el listado a
                continuación para ver los eventos disponibles e inscribirte.
            </p>
        </section>

        <div class="space-y-6">
            <div class="border-b border-gray-200 pb-4 text-center">
                <h1 class="text-3xl font-bold tracking-tight text-blue-950">Próximos Eventos</h1>
                <p class="text-sm text-gray-700 mt-2 font-medium">Explora y únete a las actividades de nuestra sede.</p>
            </div>

            <div v-if="pending" class="text-center text-gray-500 py-10">
                Cargando eventos...
            </div>

            <div v-else-if="eventos && eventos.length > 0" class="grid gap-6 md:grid-cols-2 lg:grid-cols-3">
                <article v-for="evento in eventos" :key="evento.id"
                    class="rounded-xl border border-blue-900 bg-blue-950 shadow-lg overflow-hidden hover:shadow-xl transition-shadow flex flex-col">

                    <img :src="evento.imagenUrl" :alt="evento.titulo" class="h-48 w-full object-cover bg-gray-100" />

                    <div class="p-5 space-y-3 flex-1 flex flex-col">
                        <h2 class="text-xl font-bold text-white">{{ evento.titulo }}</h2>

                        <div class="text-sm text-gray-300 space-y-1 mb-2">
                            <p> {{ evento.fecha }} a las {{ evento.hora }}</p>
                            <p> {{ evento.lugar }}</p>
                            <p class="font-bold text-yellow-500 mt-2"> Valor: ${{ evento.valor === 0 ? 'Gratis' :
                                evento.valor }}</p>
                        </div>

                        <p class="text-sm text-gray-400 mb-4">
                            Inscritos: <span class="text-white font-bold">{{ contarInscritos(evento.id) }}</span>
                        </p>

                        <div class="flex-1"></div>

                        <button @click="abrirModal(evento.id)"
                            class="w-full bg-yellow-500 hover:bg-yellow-400 text-blue-950 font-bold py-2 rounded-md transition-colors mt-auto">
                            Inscribirse al Evento
                        </button>
                    </div>
                </article>
            </div>

            <div v-else class="rounded-xl border-2 border-dashed border-gray-300 p-12 text-center">
                <h3 class="text-sm font-semibold text-gray-900">No hay eventos</h3>
                <p class="mt-1 text-sm text-gray-500">Actualmente no hay ningún evento registrado en el sistema.</p>
            </div>
        </div>

        <Modal v-model:open="modalAbierto" title="Completar Inscripción"
            description="Ingresa tu nombre para asegurar tu cupo en este evento.">
            <form @submit.prevent="inscribirse" class="space-y-4">
                <div>
                    <label class="block text-sm font-semibold text-white mb-1">Nombre Completo</label>
                    <input v-model="nombreUsuario" type="text" required
                        class="w-full rounded-md px-3 py-2 text-gray-100 focus:outline-none focus:ring-2 focus:ring-yellow-500"
                        placeholder="Ej: Juan Pérez">
                </div>

                <div class="flex justify-end gap-3 pt-4 border-t border-blue-900 mt-6">
                    <button type="button" @click="cerrarModal"
                        class="px-4 py-2 text-sm font-medium text-gray-300 hover:text-white transition-colors">
                        Cancelar
                    </button>
                    <button type="submit" :disabled="guardando"
                        class="bg-yellow-500 text-blue-950 px-5 py-2 rounded-md font-bold hover:bg-yellow-400 transition-colors disabled:opacity-50">
                        {{ guardando ? 'Guardando...' : 'Confirmar' }}
                    </button>
                </div>
            </form>
        </Modal>
    </div>
</template>