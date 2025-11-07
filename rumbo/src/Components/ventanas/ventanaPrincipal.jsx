import './ventanaPrincipal.css'
import Header from '../NavBar/header';
import Sider from '../NavBar/sider';
import VentanaForo from './ventanaForo';
import { useState } from 'react';
import VentanaRecursos from './ventanaRecursos';
import VentanaPerfil from './ventanaPerfil';

function VentanaPrincipal(){
  const [ventanaMostrada, setVentanaPrincipal] = useState('foro');
  
  function seleccionVentana(ventanaPrincipal){
    switch (ventanaPrincipal){
      case 'foro':
        return <VentanaForo />
      case 'recursos':
        return <VentanaRecursos />
      case 'perfil':
        return <VentanaPerfil />
    }
  }
  
  return(
    <div className='contendor-ventanaPrincipal'>
      <div className='contendor-header-principal'>
        <Header />
      </div>  
      <div className='contendor-cuerpo-principal'>
        <div className='contendor-menu-izquierda'>
          <Sider cambioVentana={setVentanaPrincipal} ventana={ventanaMostrada}/>
        </div>
        <div className='cambio-ventanas-principal'>
          {seleccionVentana(ventanaMostrada)}
        </div>
      </div>
    </div>
  )
}

export default VentanaPrincipal;