import InputBasic from "../forms/inputBasic";
import Button from "../botones/buttonPrimary";
import './cardPaso4.css'
import { useState } from "react";

function RegistroPaso4({terminarRegistro, setDatos, datos}){
  const [error, setError] = useState(false)
  const [usuario, setUsuario] = useState('');
  const [contraseña, setContraseña] = useState('');
  const [confContraseña, setConfContraseña] = useState('');
  const [errorMessage, setErroMessage] = useState('')

  const validacion = () =>{
    if(!/^(?=(?:.*[a-zA-ZñÑ]){3,}).*$/.test(usuario)) return "El usuario debe de contener al menos 3 letras";
    if(!/^.{4,15}$/.test(usuario)) return "El usuario debe de ser de al menos 4 caracteres y no mayor a 15";
    if(!/^[a-zñA-ZÑ0-9_-]+$/.test(usuario)) return "El usuario solo puede contener los simbolos _ o -";
    if(!/^.{8,30}$/.test(contraseña)) return "La contraseña debe ser de entre 8 a 30 caracteres";
    if(!/^[a-zñA-ZÑ0-9_\-\*\+.,]+$/.test(contraseña)) return "La contraseña tiene caracteres no validos";
    if(!/^\S+$/.test(contraseña)) return "La contraseña contiene espacios";
    if(contraseña!==confContraseña) return "Las contraseñas no coinciden"
    
    return ""
  }

  const handleConfContraseña = (e) =>{
    setConfContraseña(e.target.value)
    setError(false);
  }

  const handleContraseña = (e) =>{
    setContraseña(e.target.value);
    setError(false);
  }

  const handleUsuario = (e) =>{
    setUsuario(e.target.value)
    setError(false);
  }

  const handleCrearCuenta = ()=>{
    if(validacion() == ""){
      setDatos(prev => ({...prev, usuario: usuario, contraseña: contraseña}))
      terminarRegistro('principal')
    }else{
      setError(true);
      setErroMessage(validacion());
    }
  }

  return(
    <div>
      <p>¡Ya casi terminamos!</p>
      <div className="formulario-datos-paso4">
        <InputBasic holder={'Ingresa un nombre de usuario unico'} onChange={handleUsuario} value={usuario} error={error}/>
        <InputBasic holder={'Contraseña'} onChange={handleContraseña} value={contraseña} type={'password'} error={error}/>
        <InputBasic holder={'Confirma tu contraseña'} onChange={handleConfContraseña} value={confContraseña} type={'password'} error={error} errorMessage={errorMessage}/>
      </div>
      <div>
        <Button text={'Crear cuenta'} enable={!!contraseña && !!usuario && !!confContraseña} action={handleCrearCuenta}/>
      </div>
    </div>
  );
}

export default RegistroPaso4;