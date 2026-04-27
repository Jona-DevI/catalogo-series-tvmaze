<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>TV Maze Login</title>
  <link rel="stylesheet" href="estilos.css">
  <style>
    .campo-error { border: 1px solid red !important; }
    .msg-error { color: red; font-size: 13px; margin-top: 3px; display: none; }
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
    <h1 class="titulo">Ingresa tu info para iniciar sesion</h1>
    <br><br>
    <form action="procesarLogin.jsp" method="POST" onsubmit="return validarLogin()">
      <div>
        Email
        <br>
        <input class="log-inp" type="email" name="tf_correo" id="log_correo" placeholder="usuario@correo.com">
        <span class="msg-error" id="err_correo"></span>
        <br><br><br>
        Contrasena
        <br>
        <input class="log-inp" type="password" name="tf_password" id="log_password" placeholder="Minimo 8 caracteres">
        <span class="msg-error" id="err_password"></span>
        <br><br>
        <%
            if (request.getParameter("error") != null) {
                out.println("<p style='color:red;'>Correo o contrasena incorrectos.</p><br>");
            }
            if (request.getParameter("registro") != null && request.getParameter("registro").equals("ok")) {
                out.println("<p style='color:green;'>Cuenta creada correctamente. Ya puedes iniciar sesion.</p><br>");
            }
        %>
        <div class="center">
          <button class="btn" type="submit">Ingresar</button>
          <br><br><br>
          <a href="reset.jsp">¿Olvidaste tu contrasena?</a>
        </div>
      </div>
    </form>
  </main>

  <script>
    function mostrarError(id, msg) {
      var el = document.getElementById(id);
      el.textContent = msg;
      el.classList.add("visible");
      el.previousElementSibling.classList.add("campo-error");
    }
    function limpiarError(id) {
      var el = document.getElementById(id);
      el.textContent = "";
      el.classList.remove("visible");
      el.previousElementSibling.classList.remove("campo-error");
    }

    document.getElementById("log_correo").addEventListener("input", function() { limpiarError("err_correo"); });
    document.getElementById("log_password").addEventListener("input", function() { limpiarError("err_password"); });

    function validarLogin() {
      var ok = true;
      var correo   = document.getElementById("log_correo").value.trim();
      var password = document.getElementById("log_password").value;

      limpiarError("err_correo");
      limpiarError("err_password");

      if (correo === "") {
        mostrarError("err_correo", "El correo es obligatorio."); ok = false;
      } else if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(correo)) {
        mostrarError("err_correo", "Ingresa un correo valido."); ok = false;
      }
      if (password.length < 8) {
        mostrarError("err_password", "La contrasena debe tener al menos 8 caracteres."); ok = false;
      }
      return ok;
    }
  </script>

  <footer>
    <div class="footer-interno">
      <div><div><b>TV Maze</b></div><div>© 2026 TV Maze</div></div>
      <div>
        <div><a href="politicas.jsp">Politicas de privacidad</a> · <a href="terminos.jsp">Terminos y condiciones</a></div>
        <div style="margin-top:6px">Redes: <a href="https://www.facebook.com/tvmaze">Facebook</a> · <a href="https://www.instagram.com/tvmazecom/">Instagram</a> · <a href="https://www.reddit.com/r/tvmaze/">Reddit</a></div>
      </div>
    </div>
  </footer>
</body>
</html>
