import './cardPublicacion.css'
import AvatarPublicacion from '../avatar/avatarPublicacion'
import IconoLike from '../iconos/iconoLike';
import IconBookmark from '../iconos/iconoBookmark';
import IconoReport from '../iconos/iconoReport';
import IconoComentario from '../iconos/iconoComentario';
import VentanaComentarios from '../ventanas/ventanaComentarios';
import { useState } from 'react';

/**
  const datosPublicacion = {
  nombre : "nombre-de-usuario",
  usuario: "usuario",
  cuerpo : "encabezado",
  num: "num likes",
  img: "imagen"
}
 */
function CardPublicacion({objeto}){
  const [comentario, setComentario] = useState(false);

  function generacionNum(num){
    num = Number.parseInt(num)
    if(num >= 1000 && num < 1000000){
      return (num/1000).toFixed(1) + "k"
    }else if(num>=1000000){
      return (num/1000000).toFixed(1) + "M"
    }else{
      return `${num}` 
    }
  }

  return(
    <div className = 'card'>
      <div className = 'avatar-container'>
        <div className='img-avatar-container'><AvatarPublicacion></AvatarPublicacion></div>
      </div>
        <div className = 'publicacion'>
          <div className='profile-user'>
            <a href='https://www.facebook.com'><div className='nombre-usuario'>{objeto.nombre}</div>
            <div className='Usuario'>@{objeto.usuario}</div></a>
          </div>
          <div>
            <h4>{objeto.titulo}</h4>
            <p>
              {objeto.cuerpo}
            </p>
          </div>
          
          {objeto.img&&(
            <div className='contenedor-multimedia'>
              <img src={objeto.img} alt="" />
            </div>
          )}
          <div className='reacciones-publicacion'>
            <div className='reaccion-like'><IconoLike></IconoLike>{generacionNum(objeto.num)}</div>
            <div className = 'reaccion-guardar'><IconBookmark> </IconBookmark></div>
            <div className = 'reaccion-reportar'><IconoReport> </IconoReport></div>
            <div className='reaccion-comentar'><IconoComentario funcion={()=> setComentario(!comentario)}></IconoComentario></div>
          </div>

          {comentario && <VentanaComentarios />}
      </div>
    </div>
  );
}

export default CardPublicacion;