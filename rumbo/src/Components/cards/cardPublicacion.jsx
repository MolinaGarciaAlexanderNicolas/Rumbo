import './cardPublicacion.css'
import AvatarPublicacion from '../avatar/avatarPublicacion'
import IconoLike from '../iconos/iconoLike';
import IconBookmark from '../iconos/iconoBookmark';
import IconoReport from '../iconos/iconoReport';
import IconoComentario from '../iconos/iconoComentario';
import VentanaComentarios from '../ventanas/ventanaComentarios';
import Tag from '../avatar/tag';
import { useState } from 'react';
import { Link } from 'react-router-dom';

function CardPublicacion({objeto}){
  const [comentario, setComentario] = useState(false);
  return(
    <div className = 'card'>
      <div className = 'avatar-container'>
        <div className='img-avatar-container'><AvatarPublicacion urlImagen={objeto.author_image}></AvatarPublicacion></div>
      </div>
        <div className = 'publicacion'>
          <div className='profile-user'>
            <Link
              to={`/perfil/${objeto.author_id}`}
              className='link-usuario'>
              <div className='nombre-usuario'>{objeto.author_full_name}</div>
              <div className='Usuario'>@{objeto.author_username }</div>
            </Link>
          </div>
          <div>
          
            <h4>{objeto.title}</h4>
            
            <p>
              {objeto.content}
            </p>
          </div>
          
          {objeto.media_url&&(
            <div className='contenedor-multimedia'>
              <img src={objeto.media_url} alt="" />
            </div>
          )}

          
          
          <div className='reacciones-publicacion'>
            <div className='reaccion-like'><IconoLike postId={objeto.id} initialLiked={objeto.liked_by_user == 1} initialCount={objeto.likes_count}/></div>
            <div className = 'reaccion-guardar'><IconBookmark postId={objeto.id} alreadySaved={objeto.favorited_by_user == 1}/></div>
            <div className = 'reaccion-reportar'><IconoReport/></div>
            <div className='reaccion-comentar'><IconoComentario funcion={()=> setComentario(!comentario)}/></div>
          </div>
          <div className='tags-container'>
            {objeto.tags.map(tag =>{ return <Tag key={objeto.tags.indexOf(tag)} tag={tag.text} color={tag.color} />})}
          </div>
          {comentario && <VentanaComentarios />}
      </div>
    </div>
  );
}

export default CardPublicacion;