<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    if (session.getAttribute("s_rol") == null || !session.getAttribute("s_rol").equals("admin")) {
        request.getRequestDispatcher("login.jsp").forward(request, response);
        return;
    }
    String eCodigo  = request.getParameter("codigo")  != null ? request.getParameter("codigo")  : "";
    String eNombre  = request.getParameter("nombre")  != null ? request.getParameter("nombre")  : "";
    String eGenero  = request.getParameter("genero")  != null ? request.getParameter("genero")  : "";
    String eImagen  = request.getParameter("imagen")  != null ? request.getParameter("imagen")  : "";
    String eResumen = request.getParameter("resumen") != null ? request.getParameter("resumen") : "";
    String error    = request.getParameter("error")   != null ? request.getParameter("error")   : "";
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>TV Maze Crear series</title>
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
    <h1 class="titulo">Crear serie</h1>
    <div class="bloque">
      <div class="form">
        <form id="formSerie" class="form" action="procesarCrearSerie.jsp" method="post">

          <div class="fila">
            <div class="col">
              <label>Codigo</label>
              <input type="number" name="codigo" id="cod_serie"
                     value="<%= eCodigo %>"
                     placeholder="Ej: 5" min="1"
                     class="<%= error.equals("codigo_existe") || error.equals("codigo_vacio") ? "campo-error" : "" %>">
              <% if (error.equals("codigo_existe")) { %>
                <span class="msg-error">Este código ya está en uso.</span>
              <% } else if (error.equals("codigo_vacio")) { %>
                <span class="msg-error">El código es obligatorio y debe ser un número.</span>
              <% } %>
            </div>
            <div class="col">
              <label>Nombre de la serie</label>
              <input type="text" name="nombre" id="nom_serie"
                     value="<%= eNombre %>"
                     placeholder="Ej: Breaking Bad"
                     class="<%= error.equals("nombre_vacio") ? "campo-error" : "" %>">
              <% if (error.equals("nombre_vacio")) { %>
                <span class="msg-error">El nombre es obligatorio.</span>
              <% } %>
            </div>
          </div>

          <label>Género</label>
          <select name="genero" id="gen_serie" class="<%= error.equals("genero_vacio") ? "campo-error" : "" %>">
            <option value="" disabled <%= eGenero.isEmpty() ? "selected" : "" %>>Selecciona un género</option>
            <% String[] generos = {"Acción","Animación","Ciencia ficción","Drama","Crimen","Terror","Thriller","Documental","Otro"};
               for (String g : generos) {
                   out.println("<option value='" + g + "'" + (eGenero.equals(g) ? " selected" : "") + ">" + g + "</option>");
               }
            %>
          </select>
          <% if (error.equals("genero_vacio")) { %>
            <span class="msg-error">Debes seleccionar un género.</span>
          <% } %>

          <label>Imagen (URL o ruta)</label>
          <input type="text" name="imagen" value="<%= eImagen %>" placeholder="img/serie.png o URL externa">

          <label>Resumen</label>
          <textarea name="resumen" id="res_serie"
                    class="<%= error.equals("resumen_vacio") ? "campo-error" : "" %>"
                    placeholder="Describe la serie"><%= eResumen %></textarea>
          <% if (error.equals("resumen_vacio")) { %>
            <span class="msg-error">El resumen es obligatorio.</span>
          <% } %>

          <br>
          <a class="btn btn-gris" href="series.jsp">Volver</a>
          <button class="btn" type="submit">Crear serie</button>
        </form>
        <a class="btn btn-gris" href="crear-temporadas.jsp">+ Agregar temporada</a>
      </div>
    </div>
  </main>

  <script>
    document.getElementById("formSerie").addEventListener("submit", function(e) {
      var codigo  = document.getElementById("cod_serie").value.trim();
      var nombre  = document.getElementById("nom_serie").value.trim();
      var genero  = document.getElementById("gen_serie").value;
      var resumen = document.getElementById("res_serie").value.trim();
      var ok = true;
      document.querySelectorAll(".msg-error-js").forEach(function(el){ el.remove(); });
      document.querySelectorAll(".campo-error-js").forEach(function(el){ el.classList.remove("campo-error-js"); });

      function marcar(id, msg) {
        var el = document.getElementById(id);
        el.classList.add("campo-error");
        var span = document.createElement("span");
        span.className = "msg-error msg-error-js";
        span.textContent = msg;
        el.parentNode.insertBefore(span, el.nextSibling);
        ok = false;
      }

      if (codigo === "" || isNaN(codigo) || parseInt(codigo) < 1)
        marcar("cod_serie", "El código debe ser un número mayor a 0.");
      if (nombre === "")
        marcar("nom_serie", "El nombre es obligatorio.");
      if (genero === "")
        marcar("gen_serie", "Debes seleccionar un género.");
      if (resumen === "")
        marcar("res_serie", "El resumen es obligatorio.");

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
