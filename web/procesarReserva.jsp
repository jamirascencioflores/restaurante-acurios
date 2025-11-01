<%@ page import="java.sql.*, java.text.SimpleDateFormat" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%
    String usuario = (String) session.getAttribute("usuario");
    int idUsuario = (session.getAttribute("idUsuario") != null) ? (int) session.getAttribute("idUsuario") : -1;

    if (usuario == null || idUsuario == -1) {
        response.sendRedirect("login.jsp");
        return;
    }

    String fechaReserva = request.getParameter("fechaReserva");
    String cantidadPersonas = request.getParameter("cantidadPersonas");
    String comentario = request.getParameter("comentario");

    String url = "jdbc:mysql://localhost:3306/restaurante";
    String usuarioDB = "root";
    String contrasenaDB = "Joaquin@3003";

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection conn = DriverManager.getConnection(url, usuarioDB, contrasenaDB);
        PreparedStatement ps = conn.prepareStatement("INSERT INTO Reservas (IdUsuario, FechaReserva, CantidadPersonas, Comentario) VALUES (?, ?, ?, ?)");
        ps.setInt(1, idUsuario);
        ps.setString(2, fechaReserva);
        ps.setInt(3, Integer.parseInt(cantidadPersonas));
        ps.setString(4, comentario);
        ps.executeUpdate();
        ps.close();
        conn.close();

        out.println("<script>alert('�Reserva realizada con �xito!'); window.location='clienteDashboard.jsp';</script>");
    } catch (Exception e) {
        // Mostrar un mensaje amigable al usuario en caso de error
        out.println("<script>alert('Ha ocurrido un error al realizar la reserva. Por favor, int�ntelo m�s tarde.'); window.location='clienteDashboard.jsp';</script>");
    }
%>
