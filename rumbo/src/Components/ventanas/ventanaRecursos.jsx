import './ventanaRecursos.css'
import CardRecurso from '../cards/cardRecurso'

function VentanaRecursos(){
  return(
    <div className='ventana-recursos-contenedor'>
      <h1 className='titulo-recursos'>¡Ponte a prueba!</h1>
      <p>Elige un desafío y mide tus habilidades.</p>
      <div className='contenedor-lista-cards-recursos'>
        <CardRecurso />
        <CardRecurso />
        <CardRecurso />
        <CardRecurso />
        <CardRecurso />
        <CardRecurso />
        <CardRecurso />
        <CardRecurso />
      </div>
    </div>
  )
}

export default VentanaRecursos