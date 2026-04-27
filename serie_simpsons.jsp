<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>TV Maze Fallout</title>
        <link rel="stylesheet" href="estilos.css">
    </head>
    <body>
        <header>
            <div class="barra">
                <a class="logo" href="home.jsp"><img src="img/logo.png" alt="TV Maze"></a>
                <form class="header-busqueda" action="" method="get">
                    <input type="text" name="q" placeholder="Buscar series">
                    <button type="submit">Buscar</button>
                </form>
                <nav>
                    <a href="home.jsp">Inicio</a>
                    <a href="login.jsp">Iniciar sesión</a>
                    <a href="register.jsp">Crear cuenta</a>
                    <a href="favoritos.jsp">Favoritos</a>
                    <a href="usuarios.jsp">Usuarios</a>
                    <a href="series.jsp">Series</a>

                </nav>
            </div>
        </header>
        <main class="contenedor">

            <h1 class="titulo">Perfil de la serie</h1>

            <div class="perfil">
                <div class="cover"><img src="img/fallout.png" alt="Fallout"></div>
                <div class="info">
                    <h2 style="margin:0 0 6px;">Fallout</h2>
                    <div 
                        class="etiqueta"><b>Género:</b> Ciencia ficción / Acción
                    </div>
                    <p class="etiqueta" style="margin-top:10px;"><b>Resumen:</b> Una historia postapocalíptica basada en un mundo devastado</p>

                    <div style="margin-top:12px;">
                        <button class="btn btn-fav" id="btnFav" onclick="toggleFav()">☆ Guardar favorito</button>
                        <a class="btn btn-gris" href="index.jsp">Volver</a>
                    </div>
                </div>
            </div>

            <div class="bloque perfil-series">
                <h2>Temporadas y episodios</h2>
                <b>Temporada 1</b>
                <ul class='lista'>
                    <li>E1 - El refugio (00:50)</li>
                    <li>E2 - La salida (00:47)</li>
                </ul>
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
        <script>
            var fav = false;
            function toggleFav() {
                fav = !fav;
                var btn = document.getElementById("btnFav");
                if (fav) {
                    btn.textContent = "★ En favoritos";
                    btn.classList.add("activo");
                } else {
                    btn.textContent = "☆ Guardar favorito";
                    btn.classList.remove("activo");
                }
            }
        </script>
    </body>
</html>
