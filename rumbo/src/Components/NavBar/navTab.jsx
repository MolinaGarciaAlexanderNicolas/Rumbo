import ButtonOutline from "../botones/buttonOutline";
import CardPublicacion from "../cards/cardPublicacion";
import './navTab.css'



function NavTab({setSubVentana}){
  return(
    <div>
      <div className="contenendor-navTab">
        <ButtonOutline text={'Publicaciones'} enable={true} action={()=> setSubVentana('publicaciones')}/>
        <ButtonOutline text={'Me gusta'} enable={true} action={()=> setSubVentana('megusta')}/>
        <ButtonOutline text={'Comentarios'} enable={true} action={()=> setSubVentana('comentarios')}/>
        <ButtonOutline text={'Favoritos'} enable={true} action={()=> setSubVentana('favoritos')}/>
      </div>
      <div className="contenedor-cambio-navTab">
        
      </div>
    </div>
  )
}

export default NavTab;