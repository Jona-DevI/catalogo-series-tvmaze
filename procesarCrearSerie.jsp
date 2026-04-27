<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>TV Maze Políticas</title>
        <link rel="stylesheet" href="estilos.css">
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
            <h1 class='titulo'>Politicas de Privacidad</h1>
            <div class='bloque'><p class='etiqueta' style='margin:0;'>
                    Texto de ejemplo</p>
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
