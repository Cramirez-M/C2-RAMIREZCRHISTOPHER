
export default defineEventHandler(async (event) => {
    // Leemos los datos que nos mandará tu formulario
    const body = await readBody(event)

    // Le pedimos a Prisma que guarde un nuevo evento
    const nuevoEvento = await prisma.evento.create({
        data: {
            titulo: body.titulo,
            fecha: body.fecha,
            hora: body.hora,
            lugar: body.lugar,
            imagenUrl: body.imagenUrl,
            valor: Number(body.valor) 
        }
    })

    return nuevoEvento
})