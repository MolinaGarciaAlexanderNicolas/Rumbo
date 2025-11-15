import './ventanaRecursos.css';
import CardRecurso from '../cards/cardRecurso';
import VentanaResultados from '../tests/ventanaResultados';

function VentanaRecursos() {
  return (
    <div className='ventana-recursos-contenedor'>
      <h1 className='titulo-recursos'>¡Ponte a prueba!</h1>
      <p>Elige un desafío y mide tus habilidades.</p>

      <div className='contenedor-lista-cards-recursos'>
        <CardRecurso 
        id={1} 
        tiempo={"20 min"}
        descripcion={"Evalúa tus habilidades matemáticas resolviendo problemas de matemáticas. Ideal para medir tu comprensión y rapidez en conceptos básicos."}
        titulo={"Tests de habilidades matemáticas"}
        />
        <CardRecurso 
        id={2} 
        tiempo={"10 min"}
        descripcion={"Evalue sus habilidades Medico Biologicas resolviendo problemas de biologia. Ideal para medir tu comprensión y rapidez en conceptos básicos."}
        titulo={"Tests de habilidades medico biologicas"}
        />
      </div>
      <VentanaResultados />
    </div>
  );
}

export default VentanaRecursos;
