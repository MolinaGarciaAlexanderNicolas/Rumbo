import { pool } from "../config/dataBase.js";

async function funcionSubirPost(userId, postTitle, postContent, postImage) {
  try {
    const [rows] = await pool.query('CALL sp_insert_post(?, ?, ?, ?)', [userId, postTitle, postContent, postImage]);
    if(rows.length > 0) {
      return rows[0];
    }else {
      return [];
    }
  } catch (error) {
    console.error('Error al subir el post:', error);
    throw error;
  }
}

export default funcionSubirPost;
