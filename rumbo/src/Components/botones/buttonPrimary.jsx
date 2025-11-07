import './buttonPrimary.css'
const Button = ({text, action, enable}) =>{
  return <button 
   className = {`${enable ? 'common-button': 'disabled-button'}`}
   onClick={enable? action: null}
   disabled = {!enable}
   >{text}
   </button>  
}

export default Button;