import './ventanaForo.css'
import CardPublicacion from '../cards/cardPublicacion';
import CardNuevaPublicacion from '../cards/cardNuevaPublicacion.jsx';
import { useEffect, useState } from 'react';
import { useObtencionUsuario } from '../../hooks/obtencionUsuario.js';
import { useParams } from 'react-router-dom';

function VentanaForo({ ventanaActual }) {
  const [posts, setPosts] = useState([]);
  const [filtro, setFiltro] = useState('');
  const { perfil } = useObtencionUsuario();
  const { idUsuario } = useParams();

  function cambioFiltro(ventana) {
    switch (ventana) {
      case 'publicaciones':
        setFiltro('publicaciones_propias');
        break;
      case 'megusta':
        setFiltro('likes');
        break;
      case 'comentarios':
        setFiltro('comentarios');
        break;
      case 'favoritos':
        setFiltro('favoritos');
        break;
      default:
        setFiltro('todos');
        break;
    }
  }

  useEffect(() => {
    cambioFiltro(ventanaActual);
  }, [ventanaActual]);

  const obtenerPosts = async () => {
    if (!perfil.id) return;
    const idUsuarioPerfil = idUsuario || perfil.id;

    try {
      let url = `${import.meta.env.VITE_APP_API_BASE_URL}/posts`;
      if (filtro) url += `?filtro=${filtro}&usuario_id_perfil=${idUsuarioPerfil}`;

      const response = await fetch(url, {
        method: 'GET',
        credentials: 'include',
      });
      if (!response.ok) throw new Error('Error en la respuesta de la red');

      const data = await response.json();
      setPosts(data);
    } catch (error) {
      console.error('Error al obtener los posts:', error);
    }
  };

  useEffect(() => {
    obtenerPosts();
  }, [filtro, perfil, idUsuario]);

  return (
    <div className='contenedor-ventana-foro'>
      <div className='contenedor-lista-foros'>
        {filtro === 'todos' && (
          <CardNuevaPublicacion 
            usuario={perfil} 
            onPostSuccess={async () => {
              await obtenerPosts();
            }}
          />
        )}

        {posts.length > 0 ? (
          [...posts]
            .reverse()
            .map(post => (
              <CardPublicacion key={post.id} objeto={post} />
            ))
        ) : (
          <p>Sin publicaciones</p>
        )}
      </div>
    </div>
  );
}

export default VentanaForo;
