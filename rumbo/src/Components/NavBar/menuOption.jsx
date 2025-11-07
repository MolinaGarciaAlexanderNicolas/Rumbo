import './menuOption.css'

function MenuOption({icono,texto,funcion,activo}){
  return(
    <div className={`contendor-opcion-menu ${activo}`} onClick={funcion}>
      <div className='contendor-icono-menu'>{icono}</div><p>{texto}</p>
    </div>
  )
}

export default MenuOption;