<script setup lang="ts">
import type { Evento } from '~/types/evento'
import type { Inscrito } from '~/types/inscrito'

//traemos los datos de las dos bases de datos
const { data: eventos, refresh: refreshEventos } = await useFetch<Evento[]>('/api/eventos')
const { data: inscritos, refresh: refreshInscritos } = await useFetch<Inscrito[]>('/api/inscritos')

//guardar evento
const guardandoEvento = ref(false) //tipo interruptores -- para guardar evento
const errorFormulario = ref('') //lanza un error.

const formEvento = reactive({ //creamos la variable reactive para agrupar los datos
    titulo: '',
    fecha: '',
    hora: '',
    lugar: '',
    imagenUrl: '',
    valor: 0
})

function limpiarFormulario() { //limpia el formulario (para evitar errores visuales)
    formEvento.titulo = ''
    formEvento.fecha = ''
    formEvento.hora = ''
    formEvento.lugar = ''
    formEvento.imagenUrl = ''
    formEvento.valor = 0
    errorFormulario.value = ''
}

async function guardarEvento() { //funcion para guardar un evento
    errorFormulario.value = ''
    guardandoEvento.value = true

    try { //trycatch, por si hay algun error en medio del proceso
        await $fetch('/api/eventos', {
            method: 'POST',
            body: { //traemos los datos de la bd y los enlazamos a nuestra variable reactive
                titulo: formEvento.titulo,
                fecha: formEvento.fecha,
                hora: formEvento.hora,
                lugar: formEvento.lugar,
                imagenUrl: formEvento.imagenUrl,
                valor: formEvento.valor
            }
        })
        limpiarFormulario() //una vez hecho, limpiamos el formulario
        await refreshEventos() // Recarga la lista de eventos silenciosamente
        alert('¡Evento creado exitosamente!')
    } catch (err: any) {
        errorFormulario.value = 'No se pudo guardar el evento en la base de datos.' //en caso de error cambiamos el valor de errorFormulario a true
    } finally {
        guardandoEvento.value = false // dejamos ya el boton clikeable
    }
}

//bloque de la derecha
const eventoSeleccionadoId = ref(0) //variable para saber que boton apretamos (que evento), inicia en 0 porque al entrar en la apgina aun no hay clicks
const listaFiltrada = ref<Inscrito[]>([]) //en esta lista guardamos las personas del evento que seleccionamos

// funcion para hacer el filtro y llenar la lista con las personas inscritas al evento
function verInscritos(idDelEvento: number) {
    eventoSeleccionadoId.value = idDelEvento

    if (inscritos.value) {
        const personas = inscritos.value.filter(p => p.eventoId === idDelEvento) //filtramos a las peronas que tienen el id seleccionado
        listaFiltrada.value = personas
    }
}

// delete
async function borrarInscrito(idPersona: number) {
    const seguro = confirm('¿Estás seguro de eliminar a esta persona del evento?') //mensaje de confirmacion
    if (!seguro) return // si no esta seguro, salimos de la funcion y ya

    try {
        await $fetch('/api/inscritos', {
            method: 'DELETE',
            body: { id: idPersona } // la id a eliminar. (enlazamos el id de la bd con el id que le pasamos. asi sabemos que id eliminar. )
        })

        await refreshInscritos() // Trae la base de datos fresca (actualizada)
        verInscritos(eventoSeleccionadoId.value) // actualiza la bd, pero mas bien la pagina.
    } catch (err) {
        alert('Error al intentar borrar la inscripción.')
    }
}
</script>

<template>
    <div class="max-w-6xl mx-auto space-y-8 p-4">

        <div class="text-center space-y-2 pb-4">
            <h1 class="text-3xl font-bold tracking-tight text-blue-950">Panel de Administración</h1>
            <p class="text-gray-500 font-medium">Crea nuevos eventos o gestiona las inscripciones actuales.</p>
        </div>

        <div class="grid grid-cols-1 md:grid-cols-2 gap-8">

            <article class="bg-blue-950 p-6 rounded-xl shadow-lg border border-blue-900">
                <h2 class="text-xl font-bold text-yellow-500 mb-6 border-b border-blue-800 pb-2">Crear Nuevo Evento</h2>

                <form @submit.prevent="guardarEvento" class="space-y-4">

                    <div v-if="errorFormulario" class="bg-red-500 text-white p-2 rounded text-sm">
                        {{ errorFormulario }}
                    </div>

                    <div>
                        <label class="block text-sm font-semibold text-white mb-1">Título del Evento</label>
                        <input v-model="formEvento.titulo" type="text" required
                            class="w-full rounded-md px-3 py-2 text-gray-100 focus:outline-none focus:ring-2 focus:ring-yellow-500"
                            placeholder="Ej: Charla de Ciberseguridad">
                    </div>

                    <div class="grid grid-cols-2 gap-4">
                        <div>
                            <label class="block text-sm font-semibold text-white mb-1">Fecha</label>
                            <input v-model="formEvento.fecha" type="date" required
                                class="w-full rounded-md px-3 py-2 text-gray-100 focus:outline-none focus:ring-2 focus:ring-yellow-500">
                        </div>
                        <div>
                            <label class="block text-sm font-semibold text-white mb-1">Hora</label>
                            <input v-model="formEvento.hora" type="time" required
                                class="w-full rounded-md px-3 py-2 text-gray-100 focus:outline-none focus:ring-2 focus:ring-yellow-500">
                        </div>
                    </div>

                    <div>
                        <label class="block text-sm font-semibold text-white mb-1">Lugar / Sede</label>
                        <input v-model="formEvento.lugar" type="text" required
                            class="w-full rounded-md px-3 py-2 text-gray-100 focus:outline-none focus:ring-2 focus:ring-yellow-500"
                            placeholder="Ej: Auditorio Principal">
                    </div>

                    <div class="grid grid-cols-2 gap-4">
                        <div>
                            <label class="block text-sm font-semibold text-white mb-1">Valor ($)</label>
                            <input v-model="formEvento.valor" type="number" min="0" required
                                class="w-full rounded-md px-3 py-2 text-gray-100 focus:outline-none focus:ring-2 focus:ring-yellow-500">
                        </div>
                        <div>
                            <label class="block text-sm font-semibold text-white mb-1">URL Imagen</label>
                            <input v-model="formEvento.imagenUrl" type="url" required
                                class="w-full rounded-md px-3 py-2 text-gray-100 focus:outline-none focus:ring-2 focus:ring-yellow-500"
                                placeholder="https://...">
                        </div>
                    </div>

                    <div class="pt-4">
                        <button type="submit" :disabled="guardandoEvento"
                            class="w-full bg-yellow-500 text-blue-950 font-bold py-3 rounded-md hover:bg-yellow-400 transition-colors disabled:opacity-50">
                            {{ guardandoEvento ? 'Creando evento...' : 'Guardar Evento' }}
                        </button>
                    </div>
                </form>
            </article>

            <article class="bg-blue-950 p-6 rounded-xl shadow-lg border border-blue-900 flex flex-col">
                <h2 class="text-xl font-bold text-yellow-500 mb-6 border-b border-blue-800 pb-2">Gestión de Inscritos
                </h2>

                <p class="text-sm text-gray-300 mb-4">Haz clic en un evento para ver quiénes están anotados:</p>

                <div class="flex flex-wrap gap-2 mb-6">
                    <button v-for="evento in eventos" :key="evento.id" @click="verInscritos(evento.id)"
                        class="px-3 py-1.5 text-sm font-medium rounded-md border transition-colors"
                        :class="eventoSeleccionadoId === evento.id ? 'bg-yellow-500 text-blue-950 border-yellow-500 shadow-md' : 'bg-blue-900 text-gray-300 border-blue-700 hover:bg-blue-800'">
                        {{ evento.titulo }}
                    </button>
                </div>

                <div v-if="eventoSeleccionadoId !== 0" class="space-y-3 flex-1">

                    <div v-for="persona in listaFiltrada" :key="persona.id"
                        class="flex items-center justify-between bg-blue-900 px-4 py-3 rounded-md border border-blue-800 shadow-sm">
                        <span class="text-white font-medium"> {{ persona.nombre }}</span>

                        <button @click="borrarInscrito(persona.id)"
                            class="bg-red-500 hover:bg-red-600 text-white text-xs font-bold px-3 py-1.5 rounded transition-colors shadow">
                            Eliminar
                        </button>
                    </div>

                    <div v-if="listaFiltrada.length === 0"
                        class="text-center py-8 text-gray-400 text-sm italic border border-dashed border-blue-800 rounded-md bg-blue-950/50">
                        Aún no hay inscritos en este evento.
                    </div>
                </div>

                <div v-else
                    class="text-center py-12 text-gray-400 text-sm border border-dashed border-blue-800 rounded-md flex-1 flex items-center justify-center bg-blue-950/50">
                    Selecciona un evento arriba para ver la base de datos.
                </div>
            </article>

        </div>
    </div>
</template>