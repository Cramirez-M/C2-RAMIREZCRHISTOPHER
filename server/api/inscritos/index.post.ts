export default defineEventHandler(async (event) => {
    // Leemos el nombre y la ID 
    const body = await readBody(event)

    // Le pedimos a Prisma que anote a la persona
    const nuevaInscripcion = await prisma.inscrito.create({
        data: {
            nombre: body.nombre,
            eventoId: Number(body.eventoId) 
        }
    })

    return nuevaInscripcion
})