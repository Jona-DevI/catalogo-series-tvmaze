<%@page import="java.sql.ResultSet"%>
<%@page import="database.Dba"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    if (session.getAttribute("s_rol") == null || !session.getAttribute("s_rol").equals("admin")) {
        request.getRequestDispatcher("login.jsp").forward(request, response);
        return;
    }
    String ok    = request.getParameter("ok");
    String error = request.getParameter("error");
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>TV Maze - Administrar Series</title>
  <link rel="stylesheet" href="estilos.css">
  <style>
    .tabla-admin { width:100%; border-collapse:collapse; margin-top:12px; font-size:14px; }
    .tabla-admin th { background:#2e2e2e; color:#fff; padding:10px 12px; text-align:left; }
    .tabla-admin td { padding:10px 12px; border-bottom:1px solid #eee; text-align:left; vertical-align:top; }
    .tabla-admin tr:nth-child(even) td { background:#f9f9f9; }
    .tabla-admin tr:hover td { background:#f0fffe; }
    .acciones { display:flex; gap:6px; flex-wrap:wrap; }
    .seccion-titulo { font-size:16px; font-weight:bold; margin:24px 0 4px; color:#2e2e2e; text-align:left; border-bottom:2px solid #0fb9b1; padding-bottom:4px; }
    .modal-overlay { display:none; position:fixed; top:0; left:0; width:100%; height:100%; background:rgba(0,0,0,0.5); z-index:100; justify-content:center; align-items:center; }
    .modal-overlay.visible { display:flex; }
    .modal { background:#fff; border-radius:12px; padding:24px; width:100%; max-width:480px; box-shadow:0 4px 24px rgba(0,0,0,0.2); max-height:90vh; overflow-y:auto; }
    .modal h2 { margin:0 0 16px; font-size:18px; }
    .modal label { display:block; font-weight:bold; font-size:13px; margin-top:10px; }
    .modal input, .modal select, .modal textarea { width:100%; padding:10px; margin-top:6px; border:1px solid #ddd; border-radius:10px; font-size:14px; box-sizing:border-box; }
    .modal textarea { min-height:80px; resize:vertical; }
    .modal-btns { display:flex; gap:8px; justify-content:flex-end; margin-top:18px; }
    .campo-error { border:1px solid red !important; }
    .msg-error { color:red; font-size:0.82em; margin-top:2px; display:none; }
    .msg-error.visible { display:block; }
  </style>
</head>
<body>
<header>
  <div class="barra">
    <a class="logo" href="series.jsp"><img src="img/logo.png" alt="TV Maze"></a>
    <form class="header-busqueda" action="" method="get">
      <input type="text" name="q" placeholder="Buscar series">
      <button type="submit">Buscar</button>
    </form>
    <nav>
      <a href="series.jsp">Panel admin</a>
      <a href="home.jsp">Catalogo</a>
      <a href="usuarios.jsp">Usuarios</a>
      <a href="cerrarSesion.jsp">Cerrar sesion</a>
    </nav>
  </div>
</header>

<main class="contenedor">
  <h1 class="titulo">Administrar Series</h1>

  <% if ("serie_actualizada".equals(ok)) { %>
    <p style="color:green;font-weight:bold;">&#10003; Serie actualizada.</p>
  <% } else if ("serie_eliminada".equals(ok)) { %>
    <p style="color:green;font-weight:bold;">&#10003; Serie eliminada.</p>
  <% } else if ("temp_actualizada".equals(ok)) { %>
    <p style="color:green;font-weight:bold;">&#10003; Temporada actualizada.</p>
  <% } else if ("temp_eliminada".equals(ok)) { %>
    <p style="color:green;font-weight:bold;">&#10003; Temporada eliminada.</p>
  <% } else if ("ep_actualizado".equals(ok)) { %>
    <p style="color:green;font-weight:bold;">&#10003; Episodio actualizado.</p>
  <% } else if ("ep_eliminado".equals(ok)) { %>
    <p style="color:green;font-weight:bold;">&#10003; Episodio eliminado.</p>
  <% } else if ("error".equals(error)) { %>
    <p style="color:red;font-weight:bold;">&#9888; Ocurrió un error. Intenta de nuevo.</p>
  <% } %>

  <%
      Dba db = new Dba(application.getRealPath("") + "/tvmaze.mdb");
      db.conectar();
  %>

  
  <div class="seccion-titulo">Series</div>
  <div class="bloque" style="overflow-x:auto;">
    <table class="tabla-admin">
      <tr>
        <th>Cod.</th><th>Nombre</th><th>Género</th><th>Resumen</th><th>Acciones</th>
      </tr>
      <%
          db.query.execute("SELECT codigo, nombre, genero, resumen, imagen FROM Series ORDER BY codigo");
          ResultSet rsSeries = db.query.getResultSet();
          while (rsSeries.next()) {
              String cod = rsSeries.getString("codigo");
              String nom = rsSeries.getString("nombre");
              String gen = rsSeries.getString("genero");
              String res = rsSeries.getString("resumen") != null ? rsSeries.getString("resumen") : "";
              String img = rsSeries.getString("imagen") != null ? rsSeries.getString("imagen") : "";
              String resCorto = res.length() > 60 ? res.substring(0, 60) + "..." : res;
      %>
      <tr>
        <td><%= cod %></td>
        <td><%= nom %></td>
        <td><%= gen %></td>
        <td><%= resCorto %></td>
        <td>
          <div class="acciones">
            <button class="btn btn-gris" onclick="editarSerie('<%= cod %>','<%= nom.replace("'","\\'") %>','<%= gen %>','<%= img.replace("'","\\'") %>','<%= res.replace("'","\\'").replace("\n"," ") %>')">Editar</button>
            <button class="btn btn-rojo" onclick="eliminarSerie('<%= cod %>','<%= nom.replace("'","\\'") %>')">Eliminar</button>
          </div>
        </td>
      </tr>
      <%  } %>
    </table>
  </div>

  
  <div class="seccion-titulo">Temporadas</div>
  <div class="bloque" style="overflow-x:auto;">
    <table class="tabla-admin">
      <tr>
        <th>Cod.</th><th>Nombre temporada</th><th>Serie</th><th>Acciones</th>
      </tr>
      <%
          db.query.execute("SELECT t.codigo, t.nombre, s.nombre, t.codigo_serie FROM Temporadas t INNER JOIN Series s ON t.codigo_serie=s.codigo ORDER BY s.nombre, t.codigo");
          ResultSet rsTemp = db.query.getResultSet();
          while (rsTemp.next()) {
              String codT  = rsTemp.getString(1);
              String nomT  = rsTemp.getString(2);
              String nomS  = rsTemp.getString(3);
              String codS  = rsTemp.getString(4);
      %>
      <tr>
        <td><%= codT %></td>
        <td><%= nomT %></td>
        <td><%= nomS %></td>
        <td>
          <div class="acciones">
            <button class="btn btn-gris" onclick="editarTemp('<%= codT %>','<%= nomT.replace("'","\\'") %>','<%= codS %>')">Editar</button>
            <button class="btn btn-rojo" onclick="eliminarTemp('<%= codT %>','<%= nomT.replace("'","\\'") %>')">Eliminar</button>
          </div>
        </td>
      </tr>
      <% } %>
    </table>
  </div>

  
  <div class="seccion-titulo">Episodios</div>
  <div class="bloque" style="overflow-x:auto;">
    <table class="tabla-admin">
      <tr>
        <th>Cod.</th><th>Nombre episodio</th><th>Duración</th><th>Temporada</th><th>Serie</th><th>Acciones</th>
      </tr>
      <%
          db.query.execute("SELECT e.codigo, e.nombre, e.duracion, e.resumen, t.nombre, s.nombre, e.codigo_temporada FROM Episodios e INNER JOIN Temporadas t ON e.codigo_temporada=t.codigo INNER JOIN Series s ON t.codigo_serie=s.codigo ORDER BY s.nombre, t.codigo, e.codigo");
          ResultSet rsEp = db.query.getResultSet();
          while (rsEp.next()) {
              String codE  = rsEp.getString(1);
              String nomE  = rsEp.getString(2);
              String durE  = rsEp.getString(3);
              String resE  = rsEp.getString(4) != null ? rsEp.getString(4) : "";
              String nomT  = rsEp.getString(5);
              String nomS  = rsEp.getString(6);
              String codTe = rsEp.getString(7);
      %>
      <tr>
        <td><%= codE %></td>
        <td><%= nomE %></td>
        <td><%= durE %></td>
        <td><%= nomT %></td>
        <td><%= nomS %></td>
        <td>
          <div class="acciones">
            <button class="btn btn-gris" onclick="editarEp('<%= codE %>','<%= nomE.replace("'","\\'") %>','<%= durE %>','<%= resE.replace("'","\\'").replace("\n"," ") %>','<%= codTe %>')">Editar</button>
            <button class="btn btn-rojo" onclick="eliminarEp('<%= codE %>','<%= nomE.replace("'","\\'") %>')">Eliminar</button>
          </div>
        </td>
      </tr>
      <% } %>
    </table>
  </div>

  <%  db.desconectar(); %>
  <br>
  <a class="btn btn-gris" href="series.jsp">Volver</a>
</main>

<div class="modal-overlay" id="modalEditarSerie">
  <div class="modal">
    <h2>Editar serie</h2>
    <form action="procesarSerie.jsp" method="post" onsubmit="return validarEditarSerie()">
      <input type="hidden" name="accion" value="editar">
      <input type="hidden" name="codigo" id="es_codigo">
      <label>Nombre *</label>
      <input type="text" name="nombre" id="es_nombre">
      <span class="msg-error" id="ees_nombre"></span>
      <label>Género *</label>
      <select name="genero" id="es_genero">
        <option>Acción</option><option>Animación</option><option>Ciencia ficción</option>
        <option>Drama</option><option>Crimen</option><option>Terror</option>
        <option>Thriller</option><option>Documental</option><option>Otro</option>
      </select>
      <label>Imagen (URL o ruta)</label>
      <input type="text" name="imagen" id="es_imagen">
      <label>Resumen *</label>
      <textarea name="resumen" id="es_resumen"></textarea>
      <span class="msg-error" id="ees_resumen"></span>
      <div class="modal-btns">
        <button type="button" class="btn btn-gris" onclick="cerrarModal('modalEditarSerie')">Cancelar</button>
        <button type="submit" class="btn">Guardar</button>
      </div>
    </form>
  </div>
</div>

<div class="modal-overlay" id="modalEliminarSerie">
  <div class="modal">
    <h2>Eliminar serie</h2>
    <p id="msg_elim_serie"></p>
    <p style="color:#c0392b; font-size:13px;">Se eliminarán también todas sus temporadas y episodios.</p>
    <form action="procesarSerie.jsp" method="post">
      <input type="hidden" name="accion" value="eliminar">
      <input type="hidden" name="codigo" id="els_codigo">
      <div class="modal-btns">
        <button type="button" class="btn btn-gris" onclick="cerrarModal('modalEliminarSerie')">Cancelar</button>
        <button type="submit" class="btn btn-rojo">Eliminar</button>
      </div>
    </form>
  </div>
</div>

<div class="modal-overlay" id="modalEditarTemp">
  <div class="modal">
    <h2>Editar temporada</h2>
    <form action="procesarSerie.jsp" method="post" onsubmit="return validarEditarTemp()">
      <input type="hidden" name="accion" value="editar_temp">
      <input type="hidden" name="codigo" id="et_codigo">
      <label>Serie</label>
      <select name="codigo_serie" id="et_serie">
        <%
            Dba db2 = new Dba(application.getRealPath("") + "/tvmaze.mdb");
            db2.conectar();
            db2.query.execute("SELECT codigo, nombre FROM Series ORDER BY nombre");
            ResultSet rsSel = db2.query.getResultSet();
            while (rsSel.next()) {
                out.println("<option value='" + rsSel.getString(1) + "'>" + rsSel.getString(2) + "</option>");
            }
            db2.desconectar();
        %>
      </select>
      <label>Nombre *</label>
      <input type="text" name="nombre" id="et_nombre">
      <span class="msg-error" id="eet_nombre"></span>
      <div class="modal-btns">
        <button type="button" class="btn btn-gris" onclick="cerrarModal('modalEditarTemp')">Cancelar</button>
        <button type="submit" class="btn">Guardar</button>
      </div>
    </form>
  </div>
</div>

<div class="modal-overlay" id="modalEliminarTemp">
  <div class="modal">
    <h2>Eliminar temporada</h2>
    <p id="msg_elim_temp"></p>
    <p style="color:#c0392b; font-size:13px;">Se eliminarán también todos sus episodios.</p>
    <form action="procesarSerie.jsp" method="post">
      <input type="hidden" name="accion" value="eliminar_temp">
      <input type="hidden" name="codigo" id="elt_codigo">
      <div class="modal-btns">
        <button type="button" class="btn btn-gris" onclick="cerrarModal('modalEliminarTemp')">Cancelar</button>
        <button type="submit" class="btn btn-rojo">Eliminar</button>
      </div>
    </form>
  </div>
</div>

<div class="modal-overlay" id="modalEditarEp">
  <div class="modal">
    <h2>Editar episodio</h2>
    <form action="procesarSerie.jsp" method="post" onsubmit="return validarEditarEp()">
      <input type="hidden" name="accion" value="editar_ep">
      <input type="hidden" name="codigo" id="ee_codigo">
      <label>Temporada</label>
      <select name="codigo_temporada" id="ee_temp">
        <%
            Dba db3 = new Dba(application.getRealPath("") + "/tvmaze.mdb");
            db3.conectar();
            db3.query.execute("SELECT t.codigo, t.nombre, s.nombre FROM Temporadas t INNER JOIN Series s ON t.codigo_serie=s.codigo ORDER BY s.nombre, t.nombre");
            ResultSet rsSelT = db3.query.getResultSet();
            while (rsSelT.next()) {
                out.println("<option value='" + rsSelT.getString(1) + "'>" + rsSelT.getString(3) + " - " + rsSelT.getString(2) + "</option>");
            }
            db3.desconectar();
        %>
      </select>
      <label>Nombre *</label>
      <input type="text" name="nombre" id="ee_nombre">
      <span class="msg-error" id="eee_nombre"></span>
      <label>Duración *</label>
      <input type="time" name="duracion" id="ee_duracion">
      <span class="msg-error" id="eee_duracion"></span>
      <label>Resumen</label>
      <textarea name="resumen" id="ee_resumen"></textarea>
      <div class="modal-btns">
        <button type="button" class="btn btn-gris" onclick="cerrarModal('modalEditarEp')">Cancelar</button>
        <button type="submit" class="btn">Guardar</button>
      </div>
    </form>
  </div>
</div>

<div class="modal-overlay" id="modalEliminarEp">
  <div class="modal">
    <h2>Eliminar episodio</h2>
    <p id="msg_elim_ep"></p>
    <form action="procesarSerie.jsp" method="post">
      <input type="hidden" name="accion" value="eliminar_ep">
      <input type="hidden" name="codigo" id="ele_codigo">
      <div class="modal-btns">
        <button type="button" class="btn btn-gris" onclick="cerrarModal('modalEliminarEp')">Cancelar</button>
        <button type="submit" class="btn btn-rojo">Eliminar</button>
      </div>
    </form>
  </div>
</div>

<script>
  function cerrarModal(id) { document.getElementById(id).classList.remove("visible"); }
  document.querySelectorAll(".modal-overlay").forEach(function(el) {
    el.addEventListener("click", function(e) { if (e.target===el) el.classList.remove("visible"); });
  });
  function mostrarError(id, msg) {
    var el=document.getElementById(id); el.textContent=msg; el.classList.add("visible");
    el.previousElementSibling.classList.add("campo-error");
  }
  function limpiarError(id) {
    var el=document.getElementById(id); el.textContent=""; el.classList.remove("visible");
    el.previousElementSibling.classList.remove("campo-error");
  }
  function editarSerie(cod, nom, gen, img, res) {
    document.getElementById("es_codigo").value  = cod;
    document.getElementById("es_nombre").value  = nom;
    document.getElementById("es_imagen").value  = img;
    document.getElementById("es_resumen").value = res;
    var sel = document.getElementById("es_genero");
    for (var i=0; i<sel.options.length; i++) { if (sel.options[i].text===gen) sel.selectedIndex=i; }
    document.getElementById("modalEditarSerie").classList.add("visible");
  }
  function eliminarSerie(cod, nom) {
    document.getElementById("els_codigo").value = cod;
    document.getElementById("msg_elim_serie").textContent = "¿Eliminar la serie \"" + nom + "\"?";
    document.getElementById("modalEliminarSerie").classList.add("visible");
  }
  function validarEditarSerie() {
    var ok=true;
    limpiarError("ees_nombre"); limpiarError("ees_resumen");
    if (!document.getElementById("es_nombre").value.trim()) { mostrarError("ees_nombre","Obligatorio."); ok=false; }
    if (!document.getElementById("es_resumen").value.trim()) { mostrarError("ees_resumen","Obligatorio."); ok=false; }
    return ok;
  }
  function editarTemp(cod, nom, codSerie) {
    document.getElementById("et_codigo").value = cod;
    document.getElementById("et_nombre").value = nom;
    var sel = document.getElementById("et_serie");
    for (var i=0; i<sel.options.length; i++) { if (sel.options[i].value===codSerie) sel.selectedIndex=i; }
    document.getElementById("modalEditarTemp").classList.add("visible");
  }
  function eliminarTemp(cod, nom) {
    document.getElementById("elt_codigo").value = cod;
    document.getElementById("msg_elim_temp").textContent = "¿Eliminar la temporada \"" + nom + "\"?";
    document.getElementById("modalEliminarTemp").classList.add("visible");
  }
  function validarEditarTemp() {
    limpiarError("eet_nombre");
    if (!document.getElementById("et_nombre").value.trim()) { mostrarError("eet_nombre","Obligatorio."); return false; }
    return true;
  }
  function editarEp(cod, nom, dur, res, codTemp) {
    document.getElementById("ee_codigo").value   = cod;
    document.getElementById("ee_nombre").value   = nom;
    document.getElementById("ee_duracion").value = dur;
    document.getElementById("ee_resumen").value  = res;
    var sel = document.getElementById("ee_temp");
    for (var i=0; i<sel.options.length; i++) { if (sel.options[i].value===codTemp) sel.selectedIndex=i; }
    document.getElementById("modalEditarEp").classList.add("visible");
  }
  function eliminarEp(cod, nom) {
    document.getElementById("ele_codigo").value = cod;
    document.getElementById("msg_elim_ep").textContent = "¿Eliminar el episodio \"" + nom + "\"?";
    document.getElementById("modalEliminarEp").classList.add("visible");
  }
  function validarEditarEp() {
    var ok=true;
    limpiarError("eee_nombre"); limpiarError("eee_duracion");
    if (!document.getElementById("ee_nombre").value.trim()) { mostrarError("eee_nombre","Obligatorio."); ok=false; }
    if (!document.getElementById("ee_duracion").value) { mostrarError("eee_duracion","Obligatorio."); ok=false; }
    return ok;
  }
</script>

<footer>
  <div class="footer-interno">
    <div><div><b>TV Maze</b></div><div>© 2026 TV Maze</div></div>
    <div>
      <div><a href="politicas.jsp">Políticas de privacidad</a> · <a href="terminos.jsp">Términos y condiciones</a></div>
      <div style="margin-top:6px">Redes: <a href="https://www.facebook.com/tvmaze">Facebook</a> · <a href="https://www.instagram.com/tvmazecom/">Instagram</a> · <a href="https://www.reddit.com/r/tvmaze/">Reddit</a></div>
    </div>
  </div>
</footer>
</body>
</html>
