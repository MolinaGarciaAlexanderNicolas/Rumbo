import './buttonOutline.css'
const ButtonOutline = ({text, action, enable})=>{
  return <button 
   className = {`${enable ? 'common-button-outline': 'disabled-outline-button'}`}
   onClick={enable? action: null}>{text} </button>
}

export default ButtonOutline;