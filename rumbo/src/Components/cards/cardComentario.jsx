import './cardComentario.css'
import AvatarPublicacion from '../avatar/avatarPublicacion'

function CardComentario(){
  return(
    <div className='contenedor-card-comentario'>

      <div className='contenedor-avatar-comentario'>
        <div className='contenedor-imagen-avatar-comentario'>
          <AvatarPublicacion />
        </div>
      </div>

      <div className='contenedor-datos-comentario'>
        <div className='usuario-comentario'><p>Nususario</p><b>@nusuarios</b></div>
        <div className='texto-comentario'>Hola chicos quiero avisarles que este es mi primer ocmentario en la publicacones, tambien quiero decirles que los quiero muchismos, son como mi familia, los adoro</div>
      </div> 
    </div>
  )
}

export default CardComentario