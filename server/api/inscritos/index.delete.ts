export default defineEventHandler(async (event) => {
    // 1. Abrimos el "paquete" (body) que nos mandará el frontend oculto en la orden
    const body = await readBody(event)

    // 2. Le ordenamos a Prisma que busque a ese inscrito por el ID del paquete y lo elimine
    await prisma.inscrito.delete({
        where: {
            id: Number(body.id)
        }
    })

    return { mensaje: 'Inscripción eliminada correctamente' }
})