import express from 'express';
import { tokenAuthenticator } from '../middleware/tokenAuthenticator.js';
import { obtenerDatosUsuario } from '../controllers/userData.js';

const router = express.Router();

router.get('/perfil', tokenAuthenticator, async (req, res) => {
  const userID = req.user.id;

  try {
    const datosUsuario = await obtenerDatosUsuario(userID);
    res.json(datosUsuario);
  } catch (error) {
    console.error('Error al obtener los datos del usuario:', error);
    res.status(500).json({ error: 'Error al obtener los datos del usuario' });
  }
});

router.get('/perfil-externo', async (req, res) => {
  const userID = req.query.usuarioExternoId;

  try {
    const datosUsuario = await obtenerDatosUsuario(userID);
    res.json(datosUsuario);
  } catch (error) {
    console.error('Error al obtener los datos del usuario:', error);
    res.status(500).json({ error: 'Error al obtener los datos del usuario' });
  }
});

export default router;