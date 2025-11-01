<%@ page import="java.sql.*, java.util.*" %>
<%@ page session="true" %>
<%@ page import="modelo.Conexion" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>


<%
    String email = request.getParameter("email");
    String contrasena = request.getParameter("password");

    String url = "jdbc:mysql://localhost:3306/restaurante";
    String usuarioDB = "root";
    String contrasenaDB = "Joaquin@3003";

    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");

        conn = DriverManager.getConnection(url, usuarioDB, contrasenaDB);

        String query = "SELECT * FROM usuarios WHERE correo = ? AND contrasena = ?";
        ps = conn.prepareStatement(query);
        ps.setString(1, email);
        ps.setString(2, contrasena);

        rs = ps.executeQuery();

        if (rs.next()) {
            session.setAttribute("usuario", email);
            session.setAttribute("idUsuario", rs.getInt("idUsuario"));
            session.setAttribute("rol", rs.getString("rol"));

            String rol = rs.getString("rol");
            if ("cliente".equals(rol)) {
                response.sendRedirect("index.jsp");
            } else if ("empleado".equals(rol)) {
                response.sendRedirect("empleadoDashboard.jsp");
            } else if ("administrador".equals(rol)) {
                response.sendRedirect("adminDashboard.jsp");
            }
        } else {
            out.println("<script>alert('Correo o contrase�a incorrectos.'); window.location='login.jsp';</script>");
        }
    } catch (SQLException e) {
        e.printStackTrace();
        out.println("<script>alert('Hubo un error de SQL: " + e.getMessage() + "'); window.location='login.jsp';</script>");
    } catch (ClassNotFoundException e) {
        e.printStackTrace();
        out.println("<script>alert('No se encontr� el controlador de la base de datos: " + e.getMessage() + "'); window.location='login.jsp';</script>");
    } finally {
        try {
            if (rs != null) rs.close();
            if (ps != null) ps.close();
            if (conn != null) conn.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
%>
