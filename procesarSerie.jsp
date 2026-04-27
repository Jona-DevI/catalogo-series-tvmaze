<%@page import="java.sql.ResultSet"%>
<%@page import="database.Dba"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String nombre   = request.getParameter("nombre");
    String apellido = request.getParameter("apellido");
    String correo   = request.getParameter("correo");
    String password = request.getParameter("password");
    String qs = "nombre=" + java.net.URLEncoder.encode(nombre != null ? nombre : "", "UTF-8")
              + "&apellido=" + java.net.URLEncoder.encode(apellido != null ? apellido : "", "UTF-8")
              + "&correo=" + java.net.URLEncoder.encode(correo != null ? correo : "", "UTF-8");
    if (nombre == null || nombre.trim().isEmpty()) {
        response.sendRedirect("register.jsp?" + qs + "&error=nombre_vacio"); return;
    }
    if (!nombre.trim().matches("[a-zA-ZáéíóúÁÉÍÓÚñÑ\\s]+")) {
        response.sendRedirect("register.jsp?" + qs + "&error=nombre_letras"); return;
    }
    if (apellido == null || apellido.trim().isEmpty()) {
        response.sendRedirect("register.jsp?" + qs + "&error=apellido_vacio"); return;
    }
    if (!apellido.trim().matches("[a-zA-ZáéíóúÁÉÍÓÚñÑ\\s]+")) {
        response.sendRedirect("register.jsp?" + qs + "&error=apellido_letras"); return;
    }
    if (correo == null || correo.trim().isEmpty()) {
        response.sendRedirect("register.jsp?" + qs + "&error=correo_vacio"); return;
    }
    if (!correo.trim().matches("^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$")) {
        response.sendRedirect("register.jsp?" + qs + "&error=correo_invalido"); return;
    }
    if (password == null || password.length() < 8) {
        response.sendRedirect("register.jsp?" + qs + "&error=password_corto"); return;
    }

    try {
        Dba db = new Dba(application.getRealPath("") + "/tvmaze.mdb");
        db.conectar();
        db.query.execute("SELECT correo FROM Usuarios WHERE correo='" + correo.replace("'","''") + "'");
        ResultSet rsCorreo = db.query.getResultSet();
        if (rsCorreo.next()) {
            db.desconectar();
            response.sendRedirect("register.jsp?" + qs + "&error=correo_existe"); return;
        }
        int codigoNuevo = 1;
        db.query.execute("SELECT MAX(codigo) FROM Usuarios");
        ResultSet rsMax = db.query.getResultSet();
        if (rsMax.next()) codigoNuevo = rsMax.getInt(1) + 1;

        String sql = "INSERT INTO Usuarios (codigo, nombre, apellido, correo, password, rol) VALUES ("
                + codigoNuevo + ", '"
                + nombre.trim().replace("'","''") + "', '"
                + apellido.trim().replace("'","''") + "', '"
                + correo.trim().replace("'","''") + "', '"
                + password.replace("'","''") + "', 'cliente')";
        db.query.executeUpdate(sql);
        db.commit();
        db.desconectar();
        response.sendRedirect("login.jsp?registro=ok");

    } catch(Exception e) {
        e.printStackTrace();
        response.sendRedirect("register.jsp?" + qs + "&error=db_error");
    }
%>
