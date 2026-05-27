export default defineEventHandler(async (event) => {
    // leer el curerpo
    const body = await readBody(event)

    // anotamos a la persona en la bd
    const nuevaInscripcion = await prisma.inscrito.create({
        data: {
            nombre: body.nombre,
            eventoId: Number(body.eventoId) 
        }
    })

    return nuevaInscripcion
})