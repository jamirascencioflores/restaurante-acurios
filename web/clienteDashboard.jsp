<%@ page session="true" %>
<%@ page import="java.sql.*, java.util.*" %>
<%@ page import="modelo.Conexion" %>

<%
    String usuario = (String) session.getAttribute("usuario");
    String rol = (String) session.getAttribute("rol");
    int idUsuario = (session.getAttribute("idUsuario") != null) ? (int) session.getAttribute("idUsuario") : -1;

    if (usuario == null || !"cliente".equals(rol)) {
        response.sendRedirect("login.jsp");
        return;
    }

    String url = "jdbc:mysql://localhost:3306/restaurante";
    String usuarioDB = "root";
    String contrasenaDB = "Joaquin@3003";
%>

<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Zona Cliente - Restaurante Acurio's</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/css/bootstrap.min.css" rel="stylesheet">
    </head>
    <body class="bg-light">
        <div class="container mt-5">
            <h2>Bienvenido, <%= usuario%></h2>
            <hr>

            <!-- Pedidos del cliente -->
            <h4>Tus Pedidos</h4>
            <table class="table table-bordered table-striped mt-3">
                <thead>
                    <tr>
                        <th>ID Pedido</th>
                        <th>Fecha</th>
                        <th>Estado</th>
                        <th>Acciones</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        try {
                            Class.forName("com.mysql.cj.jdbc.Driver");
                            Connection conn = DriverManager.getConnection(url, usuarioDB, contrasenaDB);
                            PreparedStatement ps = conn.prepareStatement("SELECT IdPedido, Fecha, Estado FROM Pedidos WHERE IdUsuario = ?");
                            ps.setInt(1, idUsuario);
                            ResultSet rs = ps.executeQuery();

                            while (rs.next()) {
                    %>
                    <tr>
                        <td><%= rs.getInt("IdPedido")%></td>
                        <td><%= rs.getTimestamp("Fecha")%></td>
                        <td><%= rs.getString("Estado")%></td>
                        <td>
                            <!-- Formulario para eliminar pedido -->
                            <form action="eliminarPedido.jsp" method="post" class="d-inline">
                                <input type="hidden" name="idPedido" value="<%= rs.getInt("IdPedido") %>">
                                <button type="submit" class="btn btn-danger" onclick="return confirm('¿Estás seguro de que deseas eliminar este pedido?');">Eliminar</button>
                            </form>
                        </td>
                    </tr>
                    <%
                            }

                            rs.close();
                            ps.close();
                            conn.close();
                        } catch (SQLException sqlEx) {
                            out.println("<tr><td colspan='4'>Error al cargar los pedidos. Por favor, intente nuevamente más tarde.</td></tr>");
                        } catch (Exception e) {
                            out.println("<tr><td colspan='4'>Ha ocurrido un error inesperado. Por favor, contacte al soporte.</td></tr>");
                        }
                    %>
                </tbody>
            </table>

            <!-- Reserva del cliente -->
            <h4 class="mt-5">Tu Reserva</h4>
            <%
                boolean tieneReserva = false;

                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    Connection conn = DriverManager.getConnection(url, usuarioDB, contrasenaDB);
                    PreparedStatement psReserva = conn.prepareStatement("SELECT * FROM Reservas WHERE IdUsuario = ?");
                    psReserva.setInt(1, idUsuario);
                    ResultSet rsReserva = psReserva.executeQuery();

                    if (rsReserva.next()) {
                        tieneReserva = true;
            %>
            <div class="alert alert-info">
                <strong>Ya tienes una reserva registrada:</strong><br>
                <b>Fecha y hora:</b> <%= rsReserva.getTimestamp("FechaReserva")%><br>
                <b>Cantidad de personas:</b> <%= rsReserva.getInt("CantidadPersonas")%><br>
                <b>Comentario:</b> <%= rsReserva.getString("Comentario")%><br>
                <form method="post" action="cancelarReserva.jsp" class="mt-3" onsubmit="return confirm('¿Deseas cancelar tu reserva?');">
                    <input type="hidden" name="idUsuario" value="<%= idUsuario%>">
                    <button type="submit" class="btn btn-danger">Cancelar Reserva</button>
                </form>
            </div>
            <%
                    }

                    rsReserva.close();
                    psReserva.close();
                    conn.close();
                } catch (Exception e) {
                    out.println("<div class='alert alert-danger'>Error al consultar la reserva. Intenta nuevamente.</div>");
                }

                if (!tieneReserva) {
            %>
            <form method="post" action="procesarReserva.jsp" class="mt-3">
                <div class="mb-3">
                    <label for="fecha" class="form-label">Fecha y hora</label>
                    <input type="datetime-local" class="form-control" id="fecha" name="fechaReserva" required>
                </div>
                <div class="mb-3">
                    <label for="personas" class="form-label">Cantidad de Personas</label>
                    <input type="number" class="form-control" id="personas" name="cantidadPersonas" min="1" required>
                </div>
                <div class="mb-3">
                    <label for="comentario" class="form-label">Comentario</label>
                    <textarea class="form-control" id="comentario" name="comentario" rows="3"></textarea>
                </div>
                <button type="submit" class="btn btn-success">Reservar</button>
            </form>
            <%
                }
            %>
            <hr>
            <a href="index.jsp" class="btn btn-primary mt-3">Volver al Inicio</a>
        </div>
    </body>
</html>
