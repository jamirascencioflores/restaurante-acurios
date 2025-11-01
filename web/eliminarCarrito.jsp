<%@ page import="java.util.*" %>
<%@ page session="true" %>

<%
    ArrayList<Map<String, Object>> carrito = (ArrayList<Map<String, Object>>) session.getAttribute("carrito");

    if (carrito != null && !carrito.isEmpty()) {
        int index = Integer.parseInt(request.getParameter("index"));

        if (index >= 0 && index < carrito.size()) {
            carrito.remove(index);
            session.setAttribute("carrito", carrito);
        }
    }
    response.sendRedirect("carrito.jsp");
%>
