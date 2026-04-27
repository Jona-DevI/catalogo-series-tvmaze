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
    response.setHeader("Content-Disposition", "attachment; filename=\"reporte_series.pdf\"");

    try {
        Document doc = new Document();
        PdfWriter.getInstance(doc, response.getOutputStream());
        doc.open();

        doc.addTitle("Reporte de Series - TV Maze");
        doc.addAuthor("TV Maze Admin");

        Font fTitulo    = new Font(Font.HELVETICA, 18, Font.BOLD);
        Font fSubtitulo = new Font(Font.HELVETICA, 11, Font.NORMAL);
        Font fHeader    = new Font(Font.HELVETICA, 11, Font.BOLD);
        Font fCelda     = new Font(Font.HELVETICA, 10, Font.NORMAL);
        Font fSeccion   = new Font(Font.HELVETICA, 13, Font.BOLD);

        Paragraph titulo = new Paragraph("TV Maze - Reporte de Series", fTitulo);
        titulo.setAlignment(Element.ALIGN_CENTER);
        doc.add(titulo);

        Paragraph fecha = new Paragraph("Generado el: " + new Date().toString(), fSubtitulo);
        fecha.setAlignment(Element.ALIGN_CENTER);
        doc.add(fecha);
        doc.add(new Paragraph("\n"));

        Dba db = new Dba(application.getRealPath("") + "/tvmaze.mdb");
        db.conectar();
        doc.add(new Paragraph("Series registradas", fSeccion));
        doc.add(new Paragraph("\n"));

        PdfPTable tablaSeries = new PdfPTable(4);
        tablaSeries.setWidthPercentage(100);
        tablaSeries.setWidths(new float[]{1f, 2.5f, 2f, 4f});

        String[] hSeries = {"Codigo", "Nombre", "Genero", "Resumen"};
        for (String h : hSeries) {
            PdfPCell cell = new PdfPCell();
            cell.setBackgroundColor(new java.awt.Color(30, 30, 30));
            cell.setPadding(6);
            cell.setPhrase(new Phrase(h, new Font(Font.HELVETICA, 11, Font.BOLD, java.awt.Color.WHITE)));
            tablaSeries.addCell(cell);
        }

        db.query.execute("SELECT codigo, nombre, genero, resumen FROM Series ORDER BY codigo");
        ResultSet rsSeries = db.query.getResultSet();
        boolean par = false;
        while (rsSeries.next()) {
            java.awt.Color bg = par ? new java.awt.Color(240, 240, 240) : java.awt.Color.WHITE;
            String[] vals = {
                rsSeries.getString(1),
                rsSeries.getString(2),
                rsSeries.getString(3),
                rsSeries.getString(4)
            };
            for (String v : vals) {
                PdfPCell cell = new PdfPCell(new Phrase(v != null ? v : "", fCelda));
                cell.setBackgroundColor(bg);
                cell.setPadding(5);
                tablaSeries.addCell(cell);
            }
            par = !par;
        }
        doc.add(tablaSeries);
        doc.add(new Paragraph("\n"));
        doc.add(new Paragraph("Temporadas registradas", fSeccion));
        doc.add(new Paragraph("\n"));

        PdfPTable tablaTemp = new PdfPTable(3);
        tablaTemp.setWidthPercentage(100);
        tablaTemp.setWidths(new float[]{1f, 3f, 3f});

        String[] hTemp = {"Codigo", "Nombre temporada", "Serie"};
        for (String h : hTemp) {
            PdfPCell cell = new PdfPCell();
            cell.setBackgroundColor(new java.awt.Color(30, 30, 30));
            cell.setPadding(6);
            cell.setPhrase(new Phrase(h, new Font(Font.HELVETICA, 11, Font.BOLD, java.awt.Color.WHITE)));
            tablaTemp.addCell(cell);
        }

        db.query.execute("SELECT t.codigo, t.nombre, s.nombre FROM Temporadas t INNER JOIN Series s ON t.codigo_serie = s.codigo ORDER BY s.nombre, t.codigo");
        ResultSet rsTemp = db.query.getResultSet();
        par = false;
        while (rsTemp.next()) {
            java.awt.Color bg = par ? new java.awt.Color(240, 240, 240) : java.awt.Color.WHITE;
            for (int i = 1; i <= 3; i++) {
                PdfPCell cell = new PdfPCell(new Phrase(rsTemp.getString(i) != null ? rsTemp.getString(i) : "", fCelda));
                cell.setBackgroundColor(bg);
                cell.setPadding(5);
                tablaTemp.addCell(cell);
            }
            par = !par;
        }
        doc.add(tablaTemp);

        db.desconectar();
        doc.close();

    } catch (DocumentException de) {
        throw new IOException(de.getMessage());
    }
%>
