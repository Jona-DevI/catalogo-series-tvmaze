<%@page import="java.sql.ResultSet"%>
<%@page import="database.Dba"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    if (session.getAttribute("s_rol") == null || !session.getAttribute("s_rol").equals("admin")) {
        request.getRequestDispatcher("login.jsp").forward(request, response);
        return;
    }

    String accion = request.getParameter("accion");

    try {
        Dba db = new Dba(application.getRealPath("") + "/tvmaze.mdb");
        db.conectar();

        if ("crear".equals(accion)) {
            String nombre   = request.getParameter("nombre");
            String apellido = request.getParameter("apellido");
            String correo   = request.getParameter("correo");
            String password = request.getParameter("password");
            String rol      = request.getParameter("rol");
            int codigo = 1;
            db.query.execute("SELECT MAX(codigo) FROM Usuarios");
            ResultSet rs = db.query.getResultSet();
            if (rs.next()) codigo = rs.getInt(1) + 1;

            db.query.executeUpdate("INSERT INTO Usuarios (codigo, nombre, apellido, correo, password, rol) VALUES ("
                + codigo + ", '"
                + nombre.replace("'","''") + "', '"
                + apellido.replace("'","''") + "', '"
                + correo.replace("'","''") + "', '"
                + password.replace("'","''") + "', '"
                + rol + "')");
            db.commit();
            db.desconectar();
            response.sendRedirect("usuarios.jsp?ok=creado");

        } else if ("editar".equals(accion)) {
            String codigo   = request.getParameter("codigo");
            String nombre   = request.getParameter("nombre");
            String apellido = request.getParameter("apellido");
            String correo   = request.getParameter("correo");
            String password = request.getParameter("password");

            String sql;
            if (password != null && !password.trim().isEmpty()) {
                sql = "UPDATE Usuarios SET nombre='" + nombre + "', apellido='" + apellido
                    + "', correo='" + correo + "', password='" + password
                    + "' WHERE codigo=" + codigo;
            } else {
                sql = "UPDATE Usuarios SET nombre='" + nombre + "', apellido='" + apellido
                    + "', correo='" + correo + "' WHERE codigo=" + codigo;
            }
            db.query.executeUpdate(sql);
            db.commit();
            db.desconectar();
            response.sendRedirect("usuarios.jsp?ok=actualizado");

        } else if ("eliminar".equals(accion)) {
            String codigo = request.getParameter("codigo");
            db.query.executeUpdate("DELETE FROM Favoritos WHERE codigo_usuario=" + codigo);
            db.commit();
            db.query.executeUpdate("DELETE FROM Usuarios WHERE codigo=" + codigo);
            db.commit();
            db.desconectar();
            response.sendRedirect("usuarios.jsp?ok=eliminado");
        }

    } catch (Exception e) {
        e.printStackTrace();
        response.sendRedirect("usuarios.jsp?error=error");
    }
%>
