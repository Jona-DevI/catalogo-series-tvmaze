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
    String codigoSerieStr = request.getParameter("codigo_serie");

    String qs = "codigo=" + java.net.URLEncoder.encode(codigoStr != null ? codigoStr : "", "UTF-8")
              + "&nombre=" + java.net.URLEncoder.encode(nombre != null ? nombre : "", "UTF-8")
              + "&codigo_serie=" + java.net.URLEncoder.encode(codigoSerieStr != null ? codigoSerieStr : "", "UTF-8");

    if (codigoSerieStr == null || codigoSerieStr.trim().isEmpty()) {
        response.sendRedirect("crear-temporadas.jsp?" + qs + "&error=serie_vacia"); return;
    }
    if (codigoStr == null || codigoStr.trim().isEmpty()) {
        response.sendRedirect("crear-temporadas.jsp?" + qs + "&error=codigo_vacio"); return;
    }
    int codigo;
    try { codigo = Integer.parseInt(codigoStr.trim()); }
    catch (NumberFormatException ex) {
        response.sendRedirect("crear-temporadas.jsp?" + qs + "&error=codigo_vacio"); return;
    }
    if (nombre == null || nombre.trim().isEmpty()) {
        response.sendRedirect("crear-temporadas.jsp?" + qs + "&error=nombre_vacio"); return;
    }

    int codigoSerie = Integer.parseInt(codigoSerieStr.trim());

    Dba db = new Dba(application.getRealPath("") + "/tvmaze.mdb");
    db.conectar();
    db.query.execute("SELECT codigo FROM Temporadas WHERE codigo=" + codigo);
    ResultSet rs = db.query.getResultSet();
    if (rs.next()) {
        db.desconectar();
        response.sendRedirect("crear-temporadas.jsp?" + qs + "&error=codigo_existe"); return;
    }

    String sql = "INSERT INTO Temporadas (codigo, nombre, codigo_serie) VALUES ("
            + codigo + ", '" + nombre.replace("'","''") + "', " + codigoSerie + ")";
    db.query.executeUpdate(sql);
    db.commit();
    db.desconectar();
    response.sendRedirect("series.jsp");
%>
