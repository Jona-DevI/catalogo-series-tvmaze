<%@page import="java.sql.ResultSet"%>
<%@page import="database.Dba"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String correo = request.getParameter("tf_correo");
    String password = request.getParameter("tf_password");

    Dba db = new Dba(application.getRealPath("") + "/tvmaze.mdb");
    db.conectar();
    db.query.execute("SELECT codigo, nombre, rol FROM Usuarios WHERE correo='" + correo + "' AND password='" + password + "'");
    ResultSet rs = db.query.getResultSet();

    if (rs.next()) {
        session.setAttribute("s_codigo", rs.getString("codigo"));
        session.setAttribute("s_nombre", rs.getString("nombre"));
        session.setAttribute("s_rol", rs.getString("rol"));
        db.desconectar();

        if (rs.getString("rol").equals("admin")) {
            request.getRequestDispatcher("series.jsp").forward(request, response);
        } else {
            request.getRequestDispatcher("home.jsp").forward(request, response);
        }
    } else {
        db.desconectar();
        request.getRequestDispatcher("login.jsp?error=1").forward(request, response);
    }
%>
