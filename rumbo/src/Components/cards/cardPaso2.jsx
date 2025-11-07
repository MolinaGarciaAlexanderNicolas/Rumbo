import ButtonGhost from "../botones/buttonGhost";
import Button from "../botones/buttonPrimary";
import InputBasic from "../forms/inputBasic";
import { useState, useEffect } from "react";
import './cardPaso2.css'

function RegistroPaso2({paso, setDatos, datos}){
  const [email, setEmail] = useState('');
  const [error, setError] = useState(false);
  const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
  
  useEffect(()=>{
    if(datos.correo){
      setEmail(datos.correo)
    }
  }, [datos.correo]);

  const handleChange = (value) => {
    setEmail(value);
    if (error) setError(false);
  };

  const validarEmail = () => {
    if (!emailRegex.test(email.trim())) {
      setError(true);
      return false;
    }
    return true;
  };

  const handleContinuar = () => {
    if (validarEmail()) {
      setDatos(prev =>({...prev, correo:email}))
      paso('paso3');
    }
  };

  return(
    <div>
      <p>Ingresa tu correo electronico</p>
      <InputBasic
        type={'email'}
        holder={'Correo electrónico'}
        required={true}
        value={email}
        onChange={(e) => handleChange(e.target.value)}
        error={error}
        errorMessage="Por favor, ingresa un correo válido."
      />
      
      <div className="paso2-button-container">
        <div>
          <ButtonGhost text={'Regresar'} enable={true} action={()=>paso('paso1')}/>
        </div>
        <div>
          <Button text={'Continuar'} enable={!!email} action={handleContinuar}/>
        </div>
      </div>
    </div>
  )
}

export default RegistroPaso2;