<%@page import="java.sql.ResultSet"%>
<%@page import="database.Dba"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    if (session.getAttribute("s_codigo") == null) {
        request.getRequestDispatcher("login.jsp").forward(request, response);
        return;
    }
    String codigoUsuario = session.getAttribute("s_codigo").toString();
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>TV Maze Favoritos</title>
<link rel="stylesheet" href="estilos.css">
</head>
<body>
<header>
  <div class="barra">
    <a class="logo" href="home.jsp"><img src="img/logo.png" alt="TV Maze"></a>
    <form class="header-busqueda" action="home.jsp" method="get">
      <input type="text" name="q" placeholder="Buscar series">
      <button type="submit">Buscar</button>
    </form>
    <nav>
                    <a href="home.jsp">Inicio</a>
                    <a href="favoritos.jsp">Favoritos</a>
                    <% if ("admin".equals(session.getAttribute("s_rol"))) { %>
                    <a href="series.jsp">Panel admin</a>
                    <% } %>
                    <a href="cerrarSesion.jsp">Cerrar sesion</a>
                </nav>
  </div>
</header>

<main class="contenedor">
  <h1 class="titulo">Mis series favoritas</h1>
  <div class="bloque">
    <div class="catalogo">
      <%
          Dba db = new Dba(application.getRealPath("") + "/tvmaze.mdb");
          db.conectar();
          db.query.execute("SELECT s.codigo, s.nombre, s.imagen FROM Series s "
              + "INNER JOIN Favoritos f ON s.codigo = f.codigo_serie "
              + "WHERE f.codigo_usuario = " + codigoUsuario);
          ResultSet rs = db.query.getResultSet();
          boolean hayFavoritos = false;
          while (rs.next()) {
              hayFavoritos = true;
              String cod = rs.getString("codigo");
              String nom = rs.getString("nombre");
              String img = rs.getString("imagen");
              if (img == null || img.trim().isEmpty()) img = "img/logo.png";
              out.println("<a class='serie' href='serie.jsp?codigo=" + cod + "'>");
              out.println("<img src='" + img + "' alt='" + nom + "'>");
              out.println("<p>" + nom + "</p></a>");
          }
          db.desconectar();
          if (!hayFavoritos) {
              out.println("<p>No tienes series en favoritos todavía.</p>");
          }
      %>
    </div>
  </div>
</main>

<footer>
  <div class="footer-interno">
    <div>
      <div><b>TV Maze</b></div>
      <div>© 2026 TV Maze</div>
    </div>
    <div>
      <div>
        <a href="politicas.jsp">Políticas de privacidad</a> ·
        <a href="terminos.jsp">Términos y condiciones</a>
      </div>
      <div style="margin-top:6px">
        Redes:
        <a href="https://www.facebook.com/tvmaze">Facebook</a> ·
        <a href="https://www.instagram.com/tvmazecom/">Instagram</a> ·
        <a href="https://www.reddit.com/r/tvmaze/">Reddit</a>
      </div>
    </div>
  </div>
</footer>
</body>
</html>
