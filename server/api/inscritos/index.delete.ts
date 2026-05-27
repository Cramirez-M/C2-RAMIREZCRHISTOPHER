export default defineEventHandler(async (event) => {
    // abrimos el body
    const body = await readBody(event)

    // buscamos al inscrito y lo eliminamos.
    await prisma.inscrito.delete({
        where: {
            id: Number(body.id)
        }
    })

    return { mensaje: 'Inscripción eliminada correctamente' }
})