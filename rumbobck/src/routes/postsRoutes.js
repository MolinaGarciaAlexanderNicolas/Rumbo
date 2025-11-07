import express from 'express';
import { funcionLikes } from '../controllers/obtencionLikes.js';
import { obtenerPosts } from '../controllers/listaForo.js';
import { tokenAuthenticator } from '../middleware/tokenAuthenticator.js';
import funcionSubirPost from '../controllers/uploadPost.js';
import funcionFavoritos from '../controllers/userSaves.js';

const router = express.Router();

router.get('/posts',tokenAuthenticator, async (req, res) => {
  const filtro = req.query.filtro;
  const usuarioIdPerfil = req.query.usuario_id_perfil;
  const usuarioIdSesion = req.user.id;
  try {
    const posts = await obtenerPosts(filtro, usuarioIdPerfil, usuarioIdSesion);
    res.json(posts);
  } catch (error) {
    console.error('Error al obtener los posts:', error);
    res.status(500).json({ error: 'Error al obtener los posts' });
  }
});

router.post('/post_like', tokenAuthenticator ,async(req, res)=>{
  const userID = req.user.id;
  const postID = req.body.post_id;

  try {
    const resultado = await funcionLikes(userID, postID);
    res.json(resultado)
  } catch (error) {
    res.status(500).json({error: 'Error en el toggle like'})
  }
})

router.post('/post_save', tokenAuthenticator, async(req, res)=>{
  const userID = req.user.id;
  const postID = req.body.post_id;

  try {
    const resultado = await funcionFavoritos(userID, postID)
    res.json(resultado);
  } catch (error) {
    res.status(500).json({error: 'Error en el toggle save'})
  }
})

router.post('/post_upload', tokenAuthenticator, async(req, res)=>{
  const userId = req.body.author_id;
  const postTitle = req.body.title;
  const postContent = req.body.content;
  const postImage = req.body.media_url;
  console.log(userId, postTitle, postContent, postImage);
  try {
    const resultado = await funcionSubirPost(userId, postTitle, postContent, postImage);
    res.json(resultado);
  } catch (error) {
    res.status(500).json({error: 'Error al subir el post'})
  }
})


export default router;