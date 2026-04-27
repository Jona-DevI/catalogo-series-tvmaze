body {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
  margin: 0;
  font-family: Arial, sans-serif;
  background: #f4f4f4;
  color: #222;
}

a {
  color: inherit;
  text-decoration: none;
}

header {
  background: #2e2e2e;
  padding: 12px 16px;
}
.barra {
  max-width: 1100px;
  margin: 0 auto;
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 12px;
  flex-wrap: wrap;
}

.logo img {
  height: 34px;
}
nav {
  display: flex;
  gap: 10px;
  flex-wrap: wrap;
}
nav a {
  padding: 7px 10px;
  border-radius: 8px;
  color: #fff;
  font-size: 14px;
}
nav a:hover {
  background: rgba(255, 255, 255, 0.12);
}
.header-busqueda {
  display: flex;
  gap: 8px;
  flex-wrap: wrap;
  align-items: center;
}
.header-busqueda input {
  width: 240px;
  padding: 8px 10px;
  border: 1px solid #555;
  border-radius: 10px;
  font-size: 14px;
  background: #fff;
}
.header-busqueda button {
  padding: 8px 10px;
  border-radius: 10px;
  border: 1px solid #0fb9b1;
  background: #0fb9b1;
  color: #fff;
  font-weight: bold;
  font-size: 14px;
  cursor: pointer;
}

.contenedor {
  max-width: 1100px;
  margin: 0 auto;
  padding: 16px;
  text-align: center;
}

.titulo {
  margin: 12px 0 14px;
  font-size: 24px;
}
.bloque {
  background: #fff;
  border: 1px solid #ddd;
  border-radius: 12px;
  padding: 12px;
  margin-top: 16px;
}
.bloque h2 {
  margin: 0 0 8px;
  font-size: 16px;
}

.perfil-series {
  text-align: left;
}

.lista {
  margin: 0;
  padding-left: 18px;
  color: #555;
  line-height: 1.6;
  font-size: 14px;
}

.btn {
  display: inline-block;
  padding: 10px 12px;
  border-radius: 10px;
  border: 1px solid #ddd;
  background: #0fb9b1;
  color: #fff;
  font-weight: bold;
  font-size: 14px;
  cursor: pointer;
}
.btn:hover {
  filter: brightness(0.95);
}

.btn-gris {
  background: #fff;
  color: #222;
}
.btn-rojo {
  background: #c0392b;
  border-color: #c0392b;
}
.form label {
  display: block;
  font-weight: bold;
  font-size: 13px;
  margin-top: 10px;
}
.form input,
.form textarea,
.form select {
  width: 100%;
  padding: 10px;
  margin-top: 6px;
  border: 1px solid #ddd;
  border-radius: 10px;
  font-size: 14px;
  background: #fff;
  box-sizing: border-box;
}
.form textarea {
  min-height: 110px;
  resize: vertical;
  
}
.fila {
  display: flex;
  gap: 12px;
  flex-wrap: wrap;
}
.col {
  flex: 1;
  min-width: 220px;
}
.catalogo {
  display: flex;
  flex-wrap: wrap;
  gap: 18px;
}
.serie {
  width: 200px;
}
.serie img {
  width: 100%;
  border-radius: 8px;
  border: 1px solid #ddd;
  background: #fff;
}
.serie p {
  margin: 8px 0 0;
  font-size: 14px;
  text-align: center;
  color: #333;
}
.perfil {
  display: flex;
  gap: 14px;
  flex-wrap: wrap;
  text-align: left;
}

.cover {
  width: 220px;
}
.cover img {
  width: 100%;
  border-radius: 10px;
  border: 1px solid #ddd;
  background: #fff;
}
.info {
  flex: 1;
  min-width: 240px;
}
.etiqueta {
  color: #555;
  font-size: 14px;
}
footer {
  margin-top: 24px;
  background: #2e2e2e;
  color: #ddd;
  padding: 16px;
}
.footer-interno {
  max-width: 1100px;
  margin: 0 auto;
  display: flex;
  justify-content: space-between;
  gap: 12px;
  flex-wrap: wrap;
  font-size: 13px;
}
footer a {
  color: #ddd;
  text-decoration: underline;
}

main {
  flex: 1;
}

.log-inp {
  height: 30px;
  width: 100%;
  max-width: 380px;
  border-radius: 5px;
  border: 1px #b7b4b4 solid;
  box-sizing: border-box;
}
.center {
  text-align: center;
}

.left {
  text-align: left;
}
.btn-fav {
  background: #fff;
  color: #222;
  border: 1px solid #ddd;
}
.btn-fav.activo {
  background: #f39c12;
  color: #fff;
  border-color: #f39c12;
}
