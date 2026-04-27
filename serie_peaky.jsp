<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    if (session.getAttribute("s_rol") == null || !session.getAttribute("s_rol").equals("admin")) {
        request.getRequestDispatcher("login.jsp").forward(request, response);
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>TV Maze Series Admin</title>
        <link rel="stylesheet" href="estilos.css">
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
            <h1 class="titulo">Manejo de series y temporadas (Admin)</h1>
            <div>
                <a class="btn" href="crear-series.jsp">Crear serie</a>
                <a class="btn" href="crear-temporadas.jsp">Crear temporadas</a>
                <a class="btn" href="crear-episodios.jsp">Crear episodios</a>
                <a class="btn" href="series-administrar.jsp">Editar series</a>
            </div>
            <br>
            <div>
                <a class="btn btn-gris" href="reporteUsuarios.jsp" target="_blank">&#128196; Reporte usuarios PDF</a>
                &nbsp;
                <a class="btn btn-gris" href="reporteSeries.jsp" target="_blank">&#128196; Reporte series PDF</a>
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