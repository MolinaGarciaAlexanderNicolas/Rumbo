import './avatarPublicacion.css'
import imagen from './img/stamhappy.png'

function AvatarPublicacion(){
  return(
    <div className='avatar'>
      <img src={imagen} className='avatar-imagen' alt = ''></img>
    </div>
  );
}

export default AvatarPublicacion;