<%@page import="com.lowagie.text.pdf.PdfPCell"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="database.Dba"%>
<%@page import="com.lowagie.text.pdf.PdfWriter"%>
<%@page import="com.lowagie.text.pdf.PdfPTable"%>
<%@page import="com.lowagie.text.*"%>
<%@page import="java.io.IOException"%>
<%@page import="java.util.Date"%>
<%@page contentType="application/pdf" pageEncoding="UTF-8"%>
<%
    if (session.getAttribute("s_rol") == null || !session.getAttribute("s_rol").equals("admin")) {
        response.sendRedirect("login.jsp");
        return;
    }

    response.setContentType("application/pdf");
    response.setHeader("Content-Disposition", "attachment; filename=\"reporte_usuarios.pdf\"");

    try {
        Document doc = new Document();
        PdfWriter.getInstance(doc, response.getOutputStream());
        doc.open();

        doc.addTitle("Reporte de Usuarios - TV Maze");
        doc.addAuthor("TV Maze Admin");
        Font fTitulo = new Font(Font.HELVETICA, 18, Font.BOLD);
        Font fSubtitulo = new Font(Font.HELVETICA, 11, Font.NORMAL);
        Font fHeader = new Font(Font.HELVETICA, 11, Font.BOLD);
        Font fCelda = new Font(Font.HELVETICA, 10, Font.NORMAL);

        Paragraph titulo = new Paragraph("TV Maze - Reporte de Usuarios", fTitulo);
        titulo.setAlignment(Element.ALIGN_CENTER);
        doc.add(titulo);

        Paragraph fecha = new Paragraph("Generado el: " + new Date().toString(), fSubtitulo);
        fecha.setAlignment(Element.ALIGN_CENTER);
        doc.add(fecha);
        doc.add(new Paragraph("\n"));
        PdfPTable tabla = new PdfPTable(5);
        tabla.setWidthPercentage(100);
        tabla.setWidths(new float[]{1f, 2f, 2f, 3f, 1.5f});
        String[] headers = {"Codigo", "Nombre", "Apellido", "Correo", "Rol"};
        for (String h : headers) {
            PdfPCell cell = new PdfPCell(new Phrase(h, fHeader));
            cell.setBackgroundColor(new java.awt.Color(30, 30, 30));
            cell.setPadding(6);
            Paragraph p = new Paragraph(h, new Font(Font.HELVETICA, 11, Font.BOLD, java.awt.Color.WHITE));
            cell.setPhrase(p);
            tabla.addCell(cell);
        }
        Dba db = new Dba(application.getRealPath("") + "/tvmaze.mdb");
        db.conectar();
        db.query.execute("SELECT codigo, nombre, apellido, correo, rol FROM Usuarios ORDER BY codigo");
        ResultSet rs = db.query.getResultSet();
        boolean par = false;
        while (rs.next()) {
            java.awt.Color bg = par ? new java.awt.Color(240, 240, 240) : java.awt.Color.WHITE;
            String[] vals = {rs.getString(1), rs.getString(2), rs.getString(3), rs.getString(4), rs.getString(5)};
            for (String v : vals) {
                PdfPCell cell = new PdfPCell(new Phrase(v != null ? v : "", fCelda));
                cell.setBackgroundColor(bg);
                cell.setPadding(5);
                tabla.addCell(cell);
            }
            par = !par;
        }
        db.desconectar();

        doc.add(tabla);
        doc.close();

    } catch (DocumentException de) {
        throw new IOException(de.getMessage());
    }
%>
