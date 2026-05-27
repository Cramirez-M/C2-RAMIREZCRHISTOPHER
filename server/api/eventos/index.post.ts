
export default defineEventHandler(async (event) => {
    // leemos los datos
    const body = await readBody(event)

    // guardamos un nuevo evento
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