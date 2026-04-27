<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String error = request.getParameter("error");
    String ok    = request.getParameter("ok");
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>TV Maze - Restablecer contraseña</title>
  <link rel="stylesheet" href="estilos.css">
  <style>
    .campo-error { border: 1px solid red !important; }
    .msg-error { color: red; font-size: 0.85em; margin-top: 3px; display: none; }
    .msg-error.visible { display: block; }
  </style>
</head>
<body>
  <header>
    <div class="barra">
      <a class="logo" href="index.jsp"><img src="img/logo.png" alt="TV Maze"></a>
      <form class="header-busqueda" action="" method="get">
        <input type="text" name="q" placeholder="Buscar series">
        <button type="submit">Buscar</button>
      </form>
      <nav>
        <a href="login.jsp">Iniciar sesion</a>
        <a href="register.jsp">Crear cuenta</a>
      </nav>
    </div>
  </header>

  <main class="contenedor">
    <h1 class="titulo">Restablecer contraseña</h1>
    <br>

    <% if ("no_existe".equals(error)) { %>
      <p style="color:red; font-weight:bold;">&#9888; Ese correo no está registrado en la plataforma.</p>
    <% } %>
    <% if ("fallo".equals(error)) { %>
      <p style="color:red; font-weight:bold;">&#9888; Ocurrió un error al enviar el correo. Intenta de nuevo.</p>
    <% } %>
    <% if ("ok".equals(ok)) { %>
      <p style="color:green; font-weight:bold;">&#10003; Se envió una nueva contraseña a tu correo.</p>
    <% } %>

    <form action="procesarReset.jsp" method="post" onsubmit="return validarReset()">
      <div>
        Correo registrado
        <br>
        <input class="log-inp" type="email" name="correo" id="rst_correo"
               placeholder="usuario@correo.com"
               value="<%= request.getParameter("correo") != null ? request.getParameter("correo") : "" %>">
        <span class="msg-error" id="err_correo"></span>
        <br><br>
        <div class="center">
          <button class="btn" type="submit">Enviar nueva contraseña</button>
          <br><br>
          <a href="login.jsp">Volver al login</a>
        </div>
      </div>
    </form>
  </main>

  <script>
    function mostrarError(id, msg) {
      var el = document.getElementById(id);
      el.textContent = msg;
      el.classList.add("visible");
      var input = el.previousElementSibling;
      if (input) input.classList.add("campo-error");
    }
    function limpiarError(id) {
      var el = document.getElementById(id);
      el.textContent = "";
      el.classList.remove("visible");
      var input = el.previousElementSibling;
      if (input) input.classList.remove("campo-error");
    }
    document.getElementById("rst_correo").addEventListener("input", function() { limpiarError("err_correo"); });

    function validarReset() {
      var correo = document.getElementById("rst_correo").value.trim();
      limpiarError("err_correo");
      if (correo === "") {
        mostrarError("err_correo", "El correo es obligatorio."); return false;
      }
      if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(correo)) {
        mostrarError("err_correo", "Ingresa un correo válido."); return false;
      }
      return true;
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
