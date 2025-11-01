<%@ page import="java.sql.*" %>

<%
    int idUsuario = Integer.parseInt(request.getParameter("idUsuario"));

    String url = "jdbc:mysql://localhost:3306/restaurante";
    String usuarioDB = "root";
    String contrasenaDB = "Joaquin@3003";

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection conn = DriverManager.getConnection(url, usuarioDB, contrasenaDB);
        PreparedStatement ps = conn.prepareStatement("DELETE FROM Reservas WHERE IdUsuario = ?");
        ps.setInt(1, idUsuario);
        ps.executeUpdate();

        ps.close();
        conn.close();

        response.sendRedirect("clienteDashboard.jsp");

    } catch (Exception e) {
        out.println("<div class='alert alert-danger'>Error al cancelar la reserva.</div>");
        e.printStackTrace();
    }
%>
