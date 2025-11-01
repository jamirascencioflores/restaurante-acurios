<%@ page import="modelo.PedidoDAO" %>
<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>


<%
    // Obtener el ID del pedido desde el par�metro URL
    int idPedido = Integer.parseInt(request.getParameter("idPedido"));

    try {
        // Crear una instancia de PedidoDAO
        PedidoDAO pedidoDAO = new PedidoDAO();
        
        // Eliminar los detalles del pedido primero
        pedidoDAO.eliminarDetallesPedido(idPedido);
        
        // Luego eliminar el pedido
        pedidoDAO.eliminarPedido(idPedido);
        
        // Cerrar la conexi�n
        pedidoDAO.cerrarConexion();

        // Redirigir al dashboard del cliente con un mensaje de �xito
        response.sendRedirect("clienteDashboard.jsp?mensaje=pedidoEliminado");

    } catch (SQLException e) {
        // En caso de error, mostrar el mensaje
        out.println("<p>Error al eliminar el pedido: " + e.getMessage() + "</p>");
    }
%>
