<%@page import="java.util.ArrayList"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>TV Maze Inicio</title>
  <link rel="stylesheet" href="estilos.css">
</head>
<body>
  <header>
    <div class="barra">
      <a class="logo" href="index.jsp"><img src="img/logo.png" alt="TV Maze"></a>
      <nav>
        <a href="login.jsp">Iniciar sesion</a>
        <a href="register.jsp">Crear cuenta</a>
      </nav>
    </div>
  </header>

  <main>
    <div class="contenedor center" style="padding-top:40px; padding-bottom:30px;">
      <img src="img/logo.png" alt="TV Maze" style="height:60px; margin-bottom:16px;"><br>
      <h1 class="titulo">Bienvenido a TV Maze</h1>
      <p style="color:#555; margin-bottom:24px;">Tu plataforma de series favoritas. Explora el catálogo, guarda tus favoritos y nunca pierdas el hilo.</p>
      <a href="login.jsp" class="btn">Iniciar sesión</a>
      &nbsp;
      <a href="register.jsp" class="btn btn-gris">Crear cuenta</a>
    </div>

    <div class="contenedor">

      
      <div class="bloque">
        <h2>Series populares</h2>
        <div class="catalogo">
          <a class="serie" href="login.jsp"><img src="img/simpsons.png" alt="The Simpsons"><p>The Simpsons</p></a>
          <a class="serie" href="login.jsp"><img src="img/fallout.png" alt="Fallout"><p>Fallout</p></a>
          <a class="serie" href="login.jsp"><img src="img/theboys.png" alt="The Boys"><p>The Boys</p></a>
          <a class="serie" href="login.jsp"><img src="img/peaky.png" alt="Peaky Blinders"><p>Peaky Blinders</p></a>
        </div>
      </div>

      
      <div class="bloque perfil-series">
        <h2>Beneficios</h2>
        <ul class="lista">
          <%
              try {
                  tvmaze.Server_Service servicio = new tvmaze.Server_Service();
                  tvmaze.Server puerto = servicio.getServerPort();
                  ArrayList<String> beneficios = (ArrayList<String>) puerto.obtenerBeneficios();
                  for (String b : beneficios) {
                      out.println("<li>" + b + "</li>");
                  }
              } catch (Exception e) {
                  out.println("<li>Búsqueda rápida de series</li>");
                  out.println("<li>Catálogo con imagen y nombre</li>");
                  out.println("<li>Favoritos para guardar series</li>");
                  out.println("<li>Perfil con temporadas y episodios</li>");
              }
          %>
        </ul>
      </div>

      
      <div class="bloque perfil-series">
        <h2>Preguntas frecuentes</h2>
        <ul class="lista">
          <li><b>¿Cómo creo una cuenta?</b> Haz clic en "Crear cuenta" e ingresa tus datos.</li>
          <li><b>¿Cómo inicio sesión?</b> Haz clic en "Iniciar sesión" con tu correo y contraseña.</li>
          <li><b>¿Cómo busco series?</b> Usa la barra de búsqueda en el home después de iniciar sesión.</li>
          <li><b>¿Dónde veo mis favoritos?</b> En la sección "Favoritos" del menú principal.</li>
        </ul>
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
          <%
              try {
                  tvmaze.Server_Service servicio2 = new tvmaze.Server_Service();
                  tvmaze.Server puerto2 = servicio2.getServerPort();
                  ArrayList<String> redes = (ArrayList<String>) puerto2.obtenerRedes();
                  for (int i = 0; i < redes.size(); i++) {
                      String[] partes = redes.get(i).split("\\|");
                      out.print("<a href='" + partes[1] + "'>" + partes[0] + "</a>");
                      if (i < redes.size() - 1) out.print(" · ");
                  }
              } catch (Exception e) {
                  out.println("<a href='https://www.facebook.com/tvmaze'>Facebook</a> · ");
                  out.println("<a href='https://www.instagram.com/tvmazecom/'>Instagram</a> · ");
                  out.println("<a href='https://www.reddit.com/r/tvmaze/'>Reddit</a>");
              }
          %>
        </div>
      </div>
    </div>
  </footer>
</body>
</html>
