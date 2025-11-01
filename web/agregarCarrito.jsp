<%@ page import="java.sql.*, java.util.*" %>
<%@ page import="modelo.Conexion" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>


<%@ page session="true" %>

<%
    int idPlato = Integer.parseInt(request.getParameter("idPlato"));
    int cantidad = Integer.parseInt(request.getParameter("cantidad"));
    try {
        idPlato = Integer.parseInt(request.getParameter("idPlato"));
        cantidad = Integer.parseInt(request.getParameter("cantidad"));
    } catch (NumberFormatException e) {
        out.println("<div class='alert alert-danger'>Error: Par�metros inv�lidos.</div>");
        return; 
    }

    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    try {
        Conexion conexion = new Conexion();
        con = conexion.getConnection();

        ps = con.prepareStatement("SELECT * FROM platos WHERE IdPlato = ?");
        ps.setInt(1, idPlato);
        rs = ps.executeQuery();

        if (rs.next()) {
            String nombre = rs.getString("nombre");
            double precio = rs.getDouble("precio");

            ArrayList<Map<String, Object>> carrito = (ArrayList<Map<String, Object>>) session.getAttribute("carrito");
            if (carrito == null) {
                carrito = new ArrayList<>();
                session.setAttribute("carrito", carrito);
            }

            boolean encontrado = false;
            for (Map<String, Object> item : carrito) {
                if (item.get("idPlato").equals(idPlato)) {
                    // Si ya est�, solo incrementamos la cantidad
                    item.put("cantidad", (int) item.get("cantidad") + cantidad);
                    encontrado = true;
                    break;
                }
            }

            if (!encontrado) {
                Map<String, Object> plato = new HashMap<>();
                plato.put("idPlato", idPlato);
                plato.put("nombre", nombre);
                plato.put("precio", precio);
                plato.put("cantidad", cantidad);
                carrito.add(plato);
            }
        }

        response.sendRedirect("platos.jsp?mensaje=agregado");
    } catch (SQLException e) {
        out.println("<div class='alert alert-danger'>Error en la base de datos: " + e.getMessage() + "</div>");
    } finally {
        if (rs != null) try {
            rs.close();
        } catch (SQLException e) {
        }
        if (ps != null) try {
            ps.close();
        } catch (SQLException e) {
        }
        if (con != null) try {
            con.close();
        } catch (SQLException e) {
        }
    }
%>
