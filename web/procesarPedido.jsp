<%@ page import="modelo.PedidoDAO" %>
<%@ page import="java.util.*, java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%
    // Validar sesi�n
    String usuario = (String) session.getAttribute("usuario");
    int idUsuario = (session.getAttribute("idUsuario") != null) ? (int) session.getAttribute("idUsuario") : -1;

    if (usuario == null || idUsuario == -1) {
        response.sendRedirect("login.jsp");
        return;
    }

    // Obtener carrito de la sesi�n (debes tenerlo previamente guardado en session)
    List<Map<String, Object>> carrito = (List<Map<String, Object>>) session.getAttribute("carrito");

    if (carrito != null && !carrito.isEmpty()) {
        try {
            PedidoDAO pedidoDAO = new PedidoDAO();
            
            // Aqu� se usa el m�todo registrarPedidoConDetalles, pas�ndole el carrito como par�metro
            int idPedido = pedidoDAO.registrarPedidoConDetalles(idUsuario, carrito);

            pedidoDAO.cerrarConexion();

            // Limpiar carrito despu�s de registrar
            session.removeAttribute("carrito");

            // Redirigir al dashboard
            response.sendRedirect("clienteDashboard.jsp");
        } catch (Exception e) {
            out.println("<p>Error al registrar el pedido: " + e.getMessage() + "</p>");
        }
    } else {
        out.println("<p>No hay elementos en el carrito.</p>");
    }
%>
