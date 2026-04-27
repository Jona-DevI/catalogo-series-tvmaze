<%@page import="java.sql.ResultSet"%>
<%@page import="database.Dba"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    request.setCharacterEncoding("UTF-8");
    response.setCharacterEncoding("UTF-8");
    if (session.getAttribute("s_codigo") == null) {
        request.getRequestDispatcher("login.jsp").forward(request, response);
        return;
    }
    String codigoSerie = request.getParameter("codigo");
    if (codigoSerie == null || codigoSerie.equals("")) {
        request.getRequestDispatcher("home.jsp").forward(request, response);
        return;
    }
    String codigoUsuario = session.getAttribute("s_codigo").toString();
    Dba db1 = new Dba(application.getRealPath("") + "/tvmaze.mdb");
    db1.conectar();
    db1.query.execute("SELECT nombre, resumen, imagen, genero FROM Series WHERE codigo=" + codigoSerie);
    ResultSet rsSerie = db1.query.getResultSet();
    String nombre = "";
    String resumen = "";
    String imagen = "img/logo.png";
    String genero = "";
    if (rsSerie.next()) {
        nombre  = rsSerie.getString("nombre") != null ? new String(rsSerie.getString("nombre").getBytes("ISO-8859-1"), "UTF-8") : "";
        resumen = rsSerie.getString("resumen") != null ? new String(rsSerie.getString("resumen").getBytes("ISO-8859-1"), "UTF-8") : "";
        imagen  = rsSerie.getString("imagen") != null ? rsSerie.getString("imagen") : "";
        genero  = rsSerie.getString("genero") != null ? new String(rsSerie.getString("genero").getBytes("ISO-8859-1"), "UTF-8") : "";
        if (imagen == null || imagen.trim().isEmpty()) imagen = "img/logo.png";
    }
    db1.desconectar();

   
    Dba db2 = new Dba(application.getRealPath("") + "/tvmaze.mdb");
    db2.conectar();
    db2.query.execute("SELECT codigo_serie FROM Favoritos WHERE codigo_usuario=" + codigoUsuario + " AND codigo_serie=" + codigoSerie);
    ResultSet rsFav = db2.query.getResultSet();
    boolean esFavorito = rsFav.next();
    db2.desconectar();

    
    String accionFav = request.getParameter("fav");
    if ("agregar".equals(accionFav) && !esFavorito) {
        Dba dbFav = new Dba(application.getRealPath("") + "/tvmaze.mdb");
        dbFav.conectar();
        dbFav.query.executeUpdate("INSERT INTO Favoritos (codigo_usuario, codigo_serie) VALUES (" + codigoUsuario + ", " + codigoSerie + ")");
        dbFav.commit();
        dbFav.desconectar();
        esFavorito = true;
    } else if ("quitar".equals(accionFav) && esFavorito) {
        Dba dbFav = new Dba(application.getRealPath("") + "/tvmaze.mdb");
        dbFav.conectar();
        dbFav.query.executeUpdate("DELETE FROM Favoritos WHERE codigo_usuario=" + codigoUsuario + " AND codigo_serie=" + codigoSerie);
        dbFav.commit();
        dbFav.desconectar();
        esFavorito = false;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>TV Maze - <%= nombre %></title>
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
  <h1 class="titulo">Perfil de la serie</h1>
  <div class="perfil">
    <div class="cover"><img src="<%= imagen %>" alt="<%= nombre %>"></div>
    <div class="info">
      <h2 style="margin:0 0 6px;"><%= nombre %></h2>
      <div class="etiqueta"><b>Genero:</b> <%= genero %></div>
      <p class="etiqueta" style="margin-top:10px;"><b>Resumen:</b> <%= resumen %></p>
      <div style="margin-top:12px;">
        <% if (esFavorito) { %>
          <a class="btn btn-fav activo" href="serie.jsp?codigo=<%= codigoSerie %>&fav=quitar">&#9733; En favoritos</a>
        <% } else { %>
          <a class="btn btn-fav" href="serie.jsp?codigo=<%= codigoSerie %>&fav=agregar">&#9733; Guardar favorito</a>
        <% } %>
        <a class="btn btn-gris" href="home.jsp">Volver</a>
      </div>
    </div>
  </div>
  <div class="bloque perfil-series">
    <h2>Temporadas y episodios</h2>
    <%
        Dba dbTemp = new Dba(application.getRealPath("") + "/tvmaze.mdb");
        dbTemp.conectar();
        dbTemp.query.execute("SELECT codigo, nombre FROM Temporadas WHERE codigo_serie=" + codigoSerie);
        ResultSet rsTemp = dbTemp.query.getResultSet();
        while (rsTemp.next()) {
            String codTemp = rsTemp.getString("codigo");
            String nomTemp = rsTemp.getString("nombre");
            out.println("<b>" + nomTemp + "</b>");
            out.println("<ul class='lista'>");
            Dba dbEp = new Dba(application.getRealPath("") + "/tvmaze.mdb");
            dbEp.conectar();
            dbEp.query.execute("SELECT nombre, duracion FROM Episodios WHERE codigo_temporada=" + codTemp);
            ResultSet rsEp = dbEp.query.getResultSet();
            int numEp = 1;
            while (rsEp.next()) {
                out.println("<li>E" + numEp + " - " + rsEp.getString("nombre") + " (" + rsEp.getString("duracion") + ")</li>");
                numEp++;
            }
            dbEp.desconectar();
            out.println("</ul>");
        }
        dbTemp.desconectar();
    %>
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
        <a href="politicas.jsp">Politicas de privacidad</a> ·
        <a href="terminos.jsp">Terminos y condiciones</a>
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
