<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String eNombre   = request.getParameter("nombre")   != null ? request.getParameter("nombre")   : "";
    String eApellido = request.getParameter("apellido") != null ? request.getParameter("apellido") : "";
    String eCorreo   = request.getParameter("correo")   != null ? request.getParameter("correo")   : "";
    String error     = request.getParameter("error")    != null ? request.getParameter("error")    : "";
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>TV Maze Registro</title>
  <link rel="stylesheet" href="estilos.css">
  <style>
    .campo-error { border: 1px solid red !important; }
    .msg-error { color: red; font-size: 13px; margin-top: 3px; display: block; }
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
    <h1 class="titulo">Ingresa tus datos y crea una cuenta</h1>
    <br><br>
    <form id="formReg" action="procesarRegister.jsp" method="post">

      Nombre
      <br>
      <input class="log-inp <%= error.equals("nombre_vacio") || error.equals("nombre_letras") ? "campo-error" : "" %>"
             type="text" name="nombre" id="reg_nombre" value="<%= eNombre %>" placeholder="Ej: María">
      <% if (error.equals("nombre_vacio")) { %>
        <span class="msg-error">El nombre es obligatorio.</span>
      <% } else if (error.equals("nombre_letras")) { %>
        <span class="msg-error">El nombre solo puede contener letras.</span>
      <% } %>
      <br><br><br>

      Apellido
      <br>
      <input class="log-inp <%= error.equals("apellido_vacio") || error.equals("apellido_letras") ? "campo-error" : "" %>"
             type="text" name="apellido" id="reg_apellido" value="<%= eApellido %>" placeholder="Ej: López">
      <% if (error.equals("apellido_vacio")) { %>
        <span class="msg-error">El apellido es obligatorio.</span>
      <% } else if (error.equals("apellido_letras")) { %>
        <span class="msg-error">El apellido solo puede contener letras.</span>
      <% } %>
      <br><br><br>

      Correo
      <br>
      <input class="log-inp <%= error.equals("correo_vacio") || error.equals("correo_invalido") || error.equals("correo_existe") ? "campo-error" : "" %>"
             type="email" name="correo" id="reg_correo" value="<%= eCorreo %>" placeholder="usuario@correo.com">
      <% if (error.equals("correo_vacio")) { %>
        <span class="msg-error">El correo es obligatorio.</span>
      <% } else if (error.equals("correo_invalido")) { %>
        <span class="msg-error">Ingresa un correo válido.</span>
      <% } else if (error.equals("correo_existe")) { %>
        <span class="msg-error">Este correo ya está registrado.</span>
      <% } %>
      <br><br><br>

      Contraseña
      <br>
      <input class="log-inp <%= error.equals("password_corto") ? "campo-error" : "" %>"
             type="password" name="password" id="reg_password" placeholder="Mínimo 8 caracteres">
      <% if (error.equals("password_corto")) { %>
        <span class="msg-error">La contraseña debe tener al menos 8 caracteres.</span>
      <% } %>
      <br><br><br>

      <div class="center">
        <button class="btn" type="submit">Registrar</button>
      </div>
    </form>
  </main>

  <script>
    document.getElementById("formReg").addEventListener("submit", function(e) {
      var nombre   = document.getElementById("reg_nombre").value.trim();
      var apellido = document.getElementById("reg_apellido").value.trim();
      var correo   = document.getElementById("reg_correo").value.trim();
      var password = document.getElementById("reg_password").value;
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

      if (nombre === "") {
        marcar("reg_nombre", "El nombre es obligatorio.");
      } else if (!/^[a-zA-ZáéíóúÁÉÍÓÚñÑ\s]+$/.test(nombre)) {
        marcar("reg_nombre", "El nombre solo puede contener letras.");
      }
      if (apellido === "") {
        marcar("reg_apellido", "El apellido es obligatorio.");
      } else if (!/^[a-zA-ZáéíóúÁÉÍÓÚñÑ\s]+$/.test(apellido)) {
        marcar("reg_apellido", "El apellido solo puede contener letras.");
      }
      if (correo === "") {
        marcar("reg_correo", "El correo es obligatorio.");
      } else if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(correo)) {
        marcar("reg_correo", "Ingresa un correo válido.");
      }
      if (password.length < 8) {
        marcar("reg_password", "La contraseña debe tener al menos 8 caracteres.");
      }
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
