import './ventanaPerfil.css'
import AvatarPublicacion from "../avatar/avatarPublicacion";
import NavTab from '../NavBar/navTab';
import { useState } from 'react';
import VentanaForo from './ventanaForo';
import IconoEditar from '../iconos/iconoEdit';

function VentanaPerfil(){
  const [subVentana, setSubVentana] = useState('publicaciones')
  
  function switchSubVentana(subVentana){
    switch(subVentana){
      case 'publicaciones':
        return console.log('infomracion de sus publicaciones')
      case 'megusta':
        return console.log('infomracion de sus Me gusta')
      case 'comentarios':
        return console.log('infomracion de sus comentarios')
      case 'favoritos':
        return console.log('infomracion de sus favoritos')
    }
  }
  

  return(
    <div className="contenedor-ventana-perfil">
      <div className='contenedor-perfil'>
        <div className="contenendor-imagen-ventana-perfil">
          <AvatarPublicacion />
        </div>
        <div className='contenedor-datos-perfil'>
          <div className='datos-perfil'>
            <h1>Nombre de usuario</h1><p>@usuario</p><IconoEditar />
          </div>
          <div className='contendor-descripcion-perfil'>
          <p>¡Hola! Soy Juan, estudiante de Ingeniería de Sistemas en la Universidad Nacional de Innovación (UNI). Siempre buscando soluciones tecnológicas para el futuro 🚀💻. Entre códigos, algoritmos y proyectos, trato de encontrar tiempo para hacer deporte 🏀 y disfrutar de un buen videojuego 🎮. Estudiar no es fácil, pero la pasión por lo que hago me mantiene motivado 💡. ¡Vamos por más! 💪 #Estudiante #Ingeniería #Tecnología</p>
        </div>
        </div>
      </div>
      <div className='contenedor-navtab-perfil'>
        <NavTab setSubVentana={setSubVentana}/>
        <div className='sub-ventana-perfil'>
          {switchSubVentana(subVentana)}
          <VentanaForo />
        </div>
      </div>
    </div>
  )
}

export default VentanaPerfil;