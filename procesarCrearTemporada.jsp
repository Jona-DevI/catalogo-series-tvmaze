<%@page import="java.sql.ResultSet"%>
<%@page import="database.Dba"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    if (session.getAttribute("s_rol") == null || !session.getAttribute("s_rol").equals("admin")) {
        request.getRequestDispatcher("login.jsp").forward(request, response);
        return;
    }

    String codigoStr      = request.getParameter("codigo");
    String nombre         = request.getParameter("nombre");
    String duracion       = request.getParameter("duracion");
    String resumen        = request.getParameter("resumen");
    String codigoTempStr  = request.getParameter("codigo_temporada");

    String qs = "codigo=" + java.net.URLEncoder.encode(codigoStr != null ? codigoStr : "", "UTF-8")
              + "&nombre=" + java.net.URLEncoder.encode(nombre != null ? nombre : "", "UTF-8")
              + "&duracion=" + java.net.URLEncoder.encode(duracion != null ? duracion : "", "UTF-8")
              + "&resumen=" + java.net.URLEncoder.encode(resumen != null ? resumen : "", "UTF-8")
              + "&codigo_temporada=" + java.net.URLEncoder.encode(codigoTempStr != null ? codigoTempStr : "", "UTF-8");

    if (codigoTempStr == null || codigoTempStr.trim().isEmpty()) {
        response.sendRedirect("crear-episodios.jsp?" + qs + "&error=temp_vacia"); return;
    }
    if (codigoStr == null || codigoStr.trim().isEmpty()) {
        response.sendRedirect("crear-episodios.jsp?" + qs + "&error=codigo_vacio"); return;
    }
    int codigo;
    try { codigo = Integer.parseInt(codigoStr.trim()); }
    catch (NumberFormatException ex) {
        response.sendRedirect("crear-episodios.jsp?" + qs + "&error=codigo_vacio"); return;
    }
    if (nombre == null || nombre.trim().isEmpty()) {
        response.sendRedirect("crear-episodios.jsp?" + qs + "&error=nombre_vacio"); return;
    }
    if (duracion == null || duracion.trim().isEmpty()) {
        response.sendRedirect("crear-episodios.jsp?" + qs + "&error=duracion_vacia"); return;
    }

    int codigoTemp = Integer.parseInt(codigoTempStr.trim());

    Dba db = new Dba(application.getRealPath("") + "/tvmaze.mdb");
    db.conectar();
    db.query.execute("SELECT codigo FROM Episodios WHERE codigo=" + codigo);
    ResultSet rs = db.query.getResultSet();
    if (rs.next()) {
        db.desconectar();
        response.sendRedirect("crear-episodios.jsp?" + qs + "&error=codigo_existe"); return;
    }

    String sql = "INSERT INTO Episodios (codigo, nombre, duracion, resumen, codigo_temporada) VALUES ("
            + codigo + ", '" + nombre.replace("'","''") + "', '"
            + duracion + "', '"
            + (resumen != null ? resumen.replace("'","''") : "") + "', "
            + codigoTemp + ")";
    db.query.executeUpdate(sql);
    db.commit();
    db.desconectar();
    response.sendRedirect("series.jsp");
%>
