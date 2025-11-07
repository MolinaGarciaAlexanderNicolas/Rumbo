import ButtonSocial from '../botones/buttonSocial';
import logoFacebook from './img/Facebook_Logo_Primary.png'
import logoGoogle from './img/Google_Symbol_1.png'
import InputBasic from '../forms/inputBasic'
import ButtonPrimary from '../botones/buttonPrimary'
import './cardLogin.css'

function CardLogin({cambiarVista, cambiarVentana}){
  const validacion = () => {
    //validaciones
    cambiarVentana('principal')
  }

  return(
    <div className = "contendor-login">
      <div className='parte-superior'>
        <div className = "encabezado">
          <h1>Iniciar sesion</h1>
          <p style={{fontSize:'0.8rem'}}>Inicia sesion para acceder a todo nuestro contenido</p>
        </div>
        <div className='form-inicio'>
          <div className='Usuario'><InputBasic holder={"Ingresa tu nombre de usuario"} para='registro'/> </div>
          <div className='Contraseña'><InputBasic type={'password'} holder={"Ingresa tu contraseña"}> </InputBasic> </div>
          <div className='container-button'><ButtonPrimary enable={true} text={'Iniciar Sesion'} action={validacion}></ButtonPrimary></div>
          <div className='container-opciones'>
            <a href='#'>¿Olvidaste tu contraseña?</a>
            <a href='#' onClick={e=>{ e.preventDefault(); cambiarVista('registro')}}>¿No tienes una cuenta?</a>
          </div>
        </div>
      </div>
      <div className='parte-inferior'>
        <hr />
        <p>Prueba inciando sesion con tus redes</p>
        <div className = "contendor-inicioRapido">
          <ButtonSocial 
          texto="Continuar con google"
          img = {logoGoogle}
          identificador="google"
          ></ButtonSocial>

          <ButtonSocial 
          texto="Continuar con facebook"
          img={logoFacebook}
          bgcolor={'blue'}
          identificador='facebook'
          ></ButtonSocial>
        </div>
      </div>
    </div>
  );
}

export default CardLogin;