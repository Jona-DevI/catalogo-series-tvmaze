<%@page import="java.sql.ResultSet"%>
<%@page import="database.Dba"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    if (session.getAttribute("s_rol") == null || !session.getAttribute("s_rol").equals("admin")) {
        request.getRequestDispatcher("login.jsp").forward(request, response);
        return;
    }
    String eCodigo    = request.getParameter("codigo")           != null ? request.getParameter("codigo")           : "";
    String eNombre    = request.getParameter("nombre")           != null ? request.getParameter("nombre")           : "";
    String eDuracion  = request.getParameter("duracion")         != null ? request.getParameter("duracion")         : "";
    String eResumen   = request.getParameter("resumen")          != null ? request.getParameter("resumen")          : "";
    String eTemp      = request.getParameter("codigo_temporada") != null ? request.getParameter("codigo_temporada") : "";
    String error      = request.getParameter("error")            != null ? request.getParameter("error")            : "";
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>TV Maze Crear episodios</title>
  <link rel="stylesheet" href="estilos.css">
  <style>
    .campo-error { border: 1px solid red !important; }
    .msg-error { color: red; font-size: 13px; margin-top: 3px; display: block; }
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
    <h1 class="titulo">Crear episodio</h1>
    <div class="bloque">
      <div class="form">
        <form id="formEp" action="procesarCrearEpisodio.jsp" method="post">

          <label>Temporada</label>
          <select name="codigo_temporada" id="sel_temp" class="<%= error.equals("temp_vacia") ? "campo-error" : "" %>">
            <option value="" disabled <%= eTemp.isEmpty() ? "selected" : "" %>>Selecciona una temporada</option>
            <%
                Dba db = new Dba(application.getRealPath("") + "/tvmaze.mdb");
                db.conectar();
                db.query.execute(
                    "SELECT t.codigo, t.nombre, s.nombre FROM Temporadas t " +
                    "INNER JOIN Series s ON t.codigo_serie = s.codigo " +
                    "ORDER BY s.nombre, t.nombre"
                );
                ResultSet rs = db.query.getResultSet();
                while (rs.next()) {
                    String cod = rs.getString(1);
                    String label = rs.getString(3) + " – " + rs.getString(2);
                    out.println("<option value='" + cod + "'" + (eTemp.equals(cod) ? " selected" : "") + ">" + label + "</option>");
                }
                db.desconectar();
            %>
          </select>
          <% if (error.equals("temp_vacia")) { %>
            <span class="msg-error">Debes seleccionar una temporada.</span>
          <% } %>

          <label>Codigo</label>
          <input type="number" name="codigo" id="cod_ep"
                 value="<%= eCodigo %>" placeholder="Ej: 10" min="1"
                 class="<%= error.equals("codigo_existe") || error.equals("codigo_vacio") ? "campo-error" : "" %>">
          <% if (error.equals("codigo_existe")) { %>
            <span class="msg-error">Este código ya está en uso.</span>
          <% } else if (error.equals("codigo_vacio")) { %>
            <span class="msg-error">El código es obligatorio y debe ser un número.</span>
          <% } %>

          <label>Nombre del episodio</label>
          <input type="text" name="nombre" id="nom_ep"
                 value="<%= eNombre %>" placeholder='Ej: "El comienzo"'
                 class="<%= error.equals("nombre_vacio") ? "campo-error" : "" %>">
          <% if (error.equals("nombre_vacio")) { %>
            <span class="msg-error">El nombre es obligatorio.</span>
          <% } %>

          <label>Duración</label>
          <input type="time" name="duracion" id="dur_ep"
                 value="<%= eDuracion %>"
                 class="<%= error.equals("duracion_vacia") ? "campo-error" : "" %>">
          <% if (error.equals("duracion_vacia")) { %>
            <span class="msg-error">La duración es obligatoria.</span>
          <% } %>

          <label>Resumen (opcional)</label>
          <textarea name="resumen" placeholder="Descripción breve del episodio..."><%= eResumen %></textarea>

          <br>
          <a class="btn btn-gris" href="series.jsp">Volver</a>
          <button class="btn" type="submit">Crear episodio</button>
        </form>
      </div>
    </div>
  </main>

  <script>
    document.getElementById("formEp").addEventListener("submit", function(e) {
      var temp    = document.getElementById("sel_temp").value;
      var codigo  = document.getElementById("cod_ep").value.trim();
      var nombre  = document.getElementById("nom_ep").value.trim();
      var duracion= document.getElementById("dur_ep").value;
      var ok = true;

      document.querySelectorAll(".msg-error-js").forEach(function(el){ el.remove(); });

      function marcar(id, msg) {
        var el = document.getElementById(id);
        el.classList.add("campo-error");
        var span = document.createElement("span");
        span.className = "msg-error msg-error-js";
        span.textContent = msg;
        el.parentNode.insertBefore(span, el.nextSibling);
        ok = false;
      }

      if (temp === "")    marcar("sel_temp", "Debes seleccionar una temporada.");
      if (codigo === "" || isNaN(codigo) || parseInt(codigo) < 1)
                          marcar("cod_ep",   "El código debe ser un número mayor a 0.");
      if (nombre === "")  marcar("nom_ep",   "El nombre es obligatorio.");
      if (duracion === "") marcar("dur_ep",  "La duración es obligatoria.");
      if (!ok) e.preventDefault();
    });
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
