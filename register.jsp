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

        if ("editar".equals(accion)) {
            String codigo  = request.getParameter("codigo");
            String nombre  = request.getParameter("nombre");
            String genero  = request.getParameter("genero");
            String imagen  = request.getParameter("imagen");
            String resumen = request.getParameter("resumen");
            db.query.executeUpdate("UPDATE Series SET nombre='" + nombre + "', genero='" + genero
                + "', imagen='" + imagen + "', resumen='" + resumen + "' WHERE codigo=" + codigo);
            db.commit();
            db.desconectar();
            response.sendRedirect("series-administrar.jsp?ok=serie_actualizada");

        } else if ("eliminar".equals(accion)) {
            String codigo = request.getParameter("codigo");
            db.query.executeUpdate("DELETE FROM Favoritos WHERE codigo_serie=" + codigo);
            db.commit();
            db.query.execute("SELECT codigo FROM Temporadas WHERE codigo_serie=" + codigo);
            java.sql.ResultSet rsT = db.query.getResultSet();
            java.util.List<String> codTemps = new java.util.ArrayList<String>();
            while (rsT.next()) codTemps.add(rsT.getString(1));
            for (String ct : codTemps) {
                db.query.executeUpdate("DELETE FROM Episodios WHERE codigo_temporada=" + ct);
                db.commit();
            }
            db.query.executeUpdate("DELETE FROM Temporadas WHERE codigo_serie=" + codigo);
            db.commit();
            db.query.executeUpdate("DELETE FROM Series WHERE codigo=" + codigo);
            db.commit();
            db.desconectar();
            response.sendRedirect("series-administrar.jsp?ok=serie_eliminada");

        } else if ("editar_temp".equals(accion)) {
            String codigo     = request.getParameter("codigo");
            String nombre     = request.getParameter("nombre");
            String codigoSerie = request.getParameter("codigo_serie");
            db.query.executeUpdate("UPDATE Temporadas SET nombre='" + nombre
                + "', codigo_serie=" + codigoSerie + " WHERE codigo=" + codigo);
            db.commit();
            db.desconectar();
            response.sendRedirect("series-administrar.jsp?ok=temp_actualizada");

        } else if ("eliminar_temp".equals(accion)) {
            String codigo = request.getParameter("codigo");
            db.query.executeUpdate("DELETE FROM Episodios WHERE codigo_temporada=" + codigo);
            db.commit();
            db.query.executeUpdate("DELETE FROM Temporadas WHERE codigo=" + codigo);
            db.commit();
            db.desconectar();
            response.sendRedirect("series-administrar.jsp?ok=temp_eliminada");

        } else if ("editar_ep".equals(accion)) {
            String codigo    = request.getParameter("codigo");
            String nombre    = request.getParameter("nombre");
            String duracion  = request.getParameter("duracion");
            String resumen   = request.getParameter("resumen");
            String codTemp   = request.getParameter("codigo_temporada");
            db.query.executeUpdate("UPDATE Episodios SET nombre='" + nombre + "', duracion='" + duracion
                + "', resumen='" + resumen + "', codigo_temporada=" + codTemp + " WHERE codigo=" + codigo);
            db.commit();
            db.desconectar();
            response.sendRedirect("series-administrar.jsp?ok=ep_actualizado");

        } else if ("eliminar_ep".equals(accion)) {
            String codigo = request.getParameter("codigo");
            db.query.executeUpdate("DELETE FROM Episodios WHERE codigo=" + codigo);
            db.commit();
            db.desconectar();
            response.sendRedirect("series-administrar.jsp?ok=ep_eliminado");
        }

    } catch (Exception e) {
        e.printStackTrace();
        response.sendRedirect("series-administrar.jsp?error=error");
    }
%>
