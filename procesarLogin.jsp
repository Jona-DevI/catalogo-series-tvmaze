<%@page import="java.sql.ResultSet"%>
<%@page import="database.Dba"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    if (session.getAttribute("s_rol") == null || !session.getAttribute("s_rol").equals("admin")) {
        request.getRequestDispatcher("login.jsp").forward(request, response);
        return;
    }

    String codigoStr = request.getParameter("codigo");
    String nombre    = request.getParameter("nombre");
    String genero    = request.getParameter("genero");
    String imagen    = request.getParameter("imagen");
    String resumen   = request.getParameter("resumen");
    String qs = "codigo=" + java.net.URLEncoder.encode(codigoStr != null ? codigoStr : "", "UTF-8")
              + "&nombre=" + java.net.URLEncoder.encode(nombre != null ? nombre : "", "UTF-8")
              + "&genero=" + java.net.URLEncoder.encode(genero != null ? genero : "", "UTF-8")
              + "&imagen=" + java.net.URLEncoder.encode(imagen != null ? imagen : "", "UTF-8")
              + "&resumen=" + java.net.URLEncoder.encode(resumen != null ? resumen : "", "UTF-8");
    if (codigoStr == null || codigoStr.trim().isEmpty()) {
        response.sendRedirect("crear-series.jsp?" + qs + "&error=codigo_vacio"); return;
    }
    int codigo;
    try { codigo = Integer.parseInt(codigoStr.trim()); }
    catch (NumberFormatException ex) {
        response.sendRedirect("crear-series.jsp?" + qs + "&error=codigo_vacio"); return;
    }
    if (nombre == null || nombre.trim().isEmpty()) {
        response.sendRedirect("crear-series.jsp?" + qs + "&error=nombre_vacio"); return;
    }
    if (genero == null || genero.trim().isEmpty()) {
        response.sendRedirect("crear-series.jsp?" + qs + "&error=genero_vacio"); return;
    }
    if (resumen == null || resumen.trim().isEmpty()) {
        response.sendRedirect("crear-series.jsp?" + qs + "&error=resumen_vacio"); return;
    }

    Dba db = new Dba(application.getRealPath("") + "/tvmaze.mdb");
    db.conectar();
    db.query.execute("SELECT codigo FROM Series WHERE codigo=" + codigo);
    ResultSet rs = db.query.getResultSet();
    if (rs.next()) {
        db.desconectar();
        response.sendRedirect("crear-series.jsp?" + qs + "&error=codigo_existe"); return;
    }

    String sql = "INSERT INTO Series (codigo, nombre, resumen, imagen, genero) VALUES ("
            + codigo + ", '" + nombre.replace("'","''") + "', '"
            + resumen.replace("'","''") + "', '"
            + (imagen != null ? imagen.replace("'","''") : "") + "', '"
            + genero.replace("'","''") + "')";
    db.query.executeUpdate(sql);
    db.commit();
    db.desconectar();
    response.sendRedirect("series.jsp");
%>
