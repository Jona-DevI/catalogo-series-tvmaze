<%@page import="javax.mail.Transport"%>
<%@page import="javax.mail.internet.InternetAddress"%>
<%@page import="javax.mail.internet.MimeMessage"%>
<%@page import="javax.mail.Message"%>
<%@page import="java.util.Properties"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="database.Dba"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String correo = request.getParameter("correo");

    if (correo == null || correo.trim().equals("")) {
        response.sendRedirect("reset.jsp?error=fallo");
        return;
    }

    Dba db = new Dba(application.getRealPath("") + "/tvmaze.mdb");
    db.conectar();
    db.query.execute("SELECT codigo FROM Usuarios WHERE correo='" + correo + "' AND rol='cliente'");
    ResultSet rs = db.query.getResultSet();

    if (!rs.next()) {
        db.desconectar();
        response.sendRedirect("reset.jsp?error=no_existe&correo=" + java.net.URLEncoder.encode(correo, "UTF-8"));
        return;
    }

    String codigoUsuario = rs.getString("codigo");
    String chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789";
    StringBuilder nuevaPassword = new StringBuilder();
    java.util.Random random = new java.util.Random();
    for (int i = 0; i < 8; i++) {
        nuevaPassword.append(chars.charAt(random.nextInt(chars.length())));
    }
    String passwordGenerada = nuevaPassword.toString();
    db.query.executeUpdate("UPDATE Usuarios SET password='" + passwordGenerada + "' WHERE codigo=" + codigoUsuario);
    db.commit();
    db.desconectar();
    try {
        String remitente = "jonathan.hm450@gmail.com";
        String clave     = "eytsgraxntjebhoy";

        Properties props = new Properties();
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.port", "587");
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");
        props.put("mail.smtp.user", remitente);

        javax.mail.Session s = javax.mail.Session.getDefaultInstance(props);
        MimeMessage mensaje = new MimeMessage(s);

        mensaje.addRecipient(Message.RecipientType.TO, new InternetAddress(correo));
        mensaje.setSubject("TV Maze - Tu nueva contraseña");
        mensaje.setFrom(new InternetAddress(remitente));
        mensaje.setContent(
            "<h2>TV Maze</h2>" +
            "<p>Recibimos una solicitud para restablecer tu contraseña.</p>" +
            "<p>Tu nueva contraseña es: <b>" + passwordGenerada + "</b></p>" +
            "<p>Te recomendamos cambiarla después de iniciar sesión.</p>" +
            "<br><p>El equipo de TV Maze</p>",
            "text/html; charset=UTF-8"
        );

        Transport transport = s.getTransport("smtp");
        transport.connect("smtp.gmail.com", remitente, clave);
        transport.sendMessage(mensaje, mensaje.getAllRecipients());
        transport.close();

        response.sendRedirect("reset.jsp?ok=ok");

    } catch (Exception e) {
        e.printStackTrace();
        response.sendRedirect("reset.jsp?error=fallo&correo=" + java.net.URLEncoder.encode(correo, "UTF-8"));
    }
%>
