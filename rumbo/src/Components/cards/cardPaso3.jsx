import { useState } from "react";
import ButtonGhost from "../botones/buttonGhost";
import Button from "../botones/buttonPrimary";
import InputBasic from "../forms/inputBasic"
import './cardPaso3.css'

function RegistroPaso3({paso}){
  const [error, setError] = useState(false);
  const [codigo, setCodigo] = useState('')

  const handleChange = (value)=>{
    setCodigo(value)
    setError(false)
  }

  const validacionCodigo = () =>{
    if(codigo.length != 6){
      setError(true)
      return false;
    }
    return true
  }

  const handleContinuar = ()=>{
    if(validacionCodigo()){
      paso('paso4')
    }
  }

  return(
    <div className="paso3-contenedor">
      <p>Te enviamos un codigo a tu correo electronico</p>
      <InputBasic holder={'Ingresa tu codigo de 6 digitos'} onChange={e => handleChange(e.target.value)} error={error} errorMessage={'El codigo es incorrecto'}/>
      <div className="paso3-contenedor-botones">
        <ButtonGhost text={'Regresar'} enable={true} action={()=>paso('paso2')}/>
        <Button text={'Continuar'} enable={!!codigo} action={handleContinuar}/>
      </div>
    </div>
  );
}

export default RegistroPaso3;