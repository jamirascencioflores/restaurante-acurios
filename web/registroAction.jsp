<%@ page import="java.sql.*, java.util.*" %>
<%@ page session="true" %>
<%@ page import="modelo.Conexion" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>


<%
    String usuario = request.getParameter("usuario");
    String email = request.getParameter("email");
    String contrasena = request.getParameter("password");

    if (usuario == null || usuario.trim().isEmpty()) {
        out.println("<script>alert('El nombre de usuario es obligatorio.'); window.location='registro.jsp';</script>");
        return;
    }
    if (email == null || email.trim().isEmpty()) {
        out.println("<script>alert('El correo es obligatorio.'); window.location='registro.jsp';</script>");
        return;
    }
    if (contrasena == null || contrasena.trim().isEmpty()) {
        out.println("<script>alert('La contrase�a es obligatoria.'); window.location='registro.jsp';</script>");
        return;
    }

    String url = "jdbc:mysql://localhost:3306/restaurante";
    String usuarioDB = "root";
    String contrasenaDB = "Joaquin@3003";

    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(url, usuarioDB, contrasenaDB);

        String queryCheckEmail = "SELECT * FROM usuarios WHERE correo = ?";
        ps = conn.prepareStatement(queryCheckEmail);
        ps.setString(1, email);
        rs = ps.executeQuery();

        if (rs.next()) {
            out.println("<script>alert('Este correo ya est� registrado.'); window.location='registro.jsp';</script>");
        } else {
            String queryInsert = "INSERT INTO usuarios (Correo ,Contrasena, Nombre, Rol) VALUES (?, ?, ?, ?)";
            ps = conn.prepareStatement(queryInsert);
            ps.setString(1, email);
            ps.setString(2, contrasena);
            ps.setString(3, usuario); 
            ps.setString(4, "cliente");
            
            int result = ps.executeUpdate();
            if (result > 0) {
                out.println("<script>alert('Usuario registrado exitosamente.'); window.location='login.jsp';</script>");
            } else {
                out.println("<script>alert('Hubo un error al registrar al usuario.'); window.location='registro.jsp';</script>");
            }
        }
    } catch (SQLException | ClassNotFoundException e) {
        out.println("Error: " + e.getMessage());
    } finally {
        try {
            if (rs != null) {
                rs.close();
            }
            if (ps != null) {
                ps.close();
            }
            if (conn != null) {
                conn.close();
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
%>
