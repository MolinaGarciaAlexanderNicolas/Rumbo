import { useState } from 'react';
import './App.css';
import VentanaInicio from './Components/ventanas/ventanaInicio';
import VentanaPrincipal from './Components/ventanas/ventanaPrincipal';

function App() {
  const [ventana, cambiarVentana] = useState('inicio');
    function cambioVentana(){
      switch (ventana){
      case 'inicio':
        return <VentanaInicio cambiarVentana={cambiarVentana} />
      case 'principal':
        return <VentanaPrincipal />
    }
  }
  

  return (
    <div className="App">
      {cambioVentana(ventana)}
    </div>
  );
}
 
export default App;