import './sider.css'
import MenuOption from './menuOption';
import IconoHome from '../iconos/iconoHome';
import IconoInformacion from '../iconos/iconoInformacion';
import IconoEscuela from '../iconos/iconoEscuela';
import AvatarPublicacion from '../avatar/avatarPublicacion';

function Sider({cambioVentana, ventana}){
  return(
    <div className='sider-rumbo'>
      <div className='sider-perfil-usuario' onClick={()=>cambioVentana('perfil')}>
        <div className='sider-perfil-avatar'><AvatarPublicacion /></div><p>Nombre de usuario</p>
      </div>
      <MenuOption 
      texto={'Inicio'} 
      icono={<IconoHome color={ventana=='foro'?'white':''}/>} 
      funcion={()=>cambioVentana('foro')} 
      activo={ventana=='foro'?'activo':''}
      />

      <MenuOption 
      texto={'Recursos'} 
      icono={<IconoInformacion color={ventana=='recursos'?'white':''}/>} 
      funcion={()=>cambioVentana('recursos')} 
      activo={ventana=='recursos'?'activo':''}
      />

      <MenuOption 
      texto={'Oferta Educativa'} 
      icono={<IconoEscuela color={ventana=='informacion'?'white':''}/>} 
      funcion={()=> window.location.href="https://www.ipn.mx/oferta-educativa/educacion-superior/"} 
      activo={ventana=='informacion'?'activo':''}
      />
    </div>
  )
}

export default Sider;