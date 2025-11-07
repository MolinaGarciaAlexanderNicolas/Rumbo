import './cardRecurso.css'

function CardRecurso({titulo, descripcion, tiempo, imagen}){
  return(
    <div className='contendor-card-recurso'>
      <div className='contendor-card-recurso-imagen'><img src="https://cdn.prod.website-files.com/5f65510b3a72cfb536ab067c/62038b6c35f61df01d5c377c_Habilidad%20gde.jpg" alt="" /></div>
      <div className='contendor-card-recurso-contenido'>
        <h3 className='titulo-card-recursos'>Titulo de la card</h3>
        <p className='descripcion-card-recursos'>Descripcion de la card a nivel de detalle, descripcion de la card con gran detalle</p>
        <p className='tiempo-card-recursos'>Tiempo estimado: x min</p>
      </div>
    </div>
  )
}

export default CardRecurso;