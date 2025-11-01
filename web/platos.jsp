<%@ page import="java.sql.*, java.util.*" %>
<%@ page import="modelo.Conexion" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta http-equiv="X-UA-Compatible" content="IE=edge">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Platos - Restaurante Acurio's</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/css/bootstrap.min.css" rel="stylesheet"
              integrity="sha384-4Q6Gf2aSP4eDXB8Miphtr37CMZZQ5oXLH2yaXMJ2w8e2ZtHTl7GptT4jmndRuHDT" crossorigin="anonymous">
        <style>
            .footer {
                background-color: #333;
                color: white;
                padding: 20px;
                text-align: center;
                margin-top: 50px;
            }
        </style>
    </head>
    <body>
        <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
            <div class="container-fluid">
                <a class="navbar-brand" href="#">Restaurante Acurio's</a>
                <div class="collapse navbar-collapse">
                    <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                        <li class="nav-item"><a class="nav-link" href="index.jsp">Inicio</a></li>
                        <li class="nav-item"><a class="nav-link active" href="platos.jsp">Platos</a></li>
                        <li class="nav-item"><a class="nav-link" href="carrito.jsp">Carrito</a></li>
                            <%
                                String usuarioSesion = (String) session.getAttribute("usuario");
                                String rolSesion = (String) session.getAttribute("rol");
                            %>
                            <% if (usuarioSesion != null && "cliente".equals(rolSesion)) { %>
                        <li class="nav-item"><a class="nav-link" href="clienteDashboard.jsp">Zona Cliente</a></li>
                        <li class="nav-item"><a class="nav-link" href="logout.jsp">Cerrar Sesi�n</a></li>
                            <% } else { %>
                        <li class="nav-item"><a class="nav-link" href="login.jsp">Login</a></li>
                            <% } %>
                    </ul>
                </div>
            </div>
        </nav>

        <div class="container mt-4">
            <%
                String mensaje = request.getParameter("mensaje");
                if ("agregado".equals(mensaje)) {
            %>
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                Producto agregado al carrito con éxito.
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
            <%
                }
            %>
            <h2>Platos disponibles</h2>
            <div class="row">
                <%
                    Connection con = null;
                    try {
                        Conexion conexion = new Conexion();
                        con = conexion.getConnection();
                        PreparedStatement ps = con.prepareStatement("SELECT * FROM platos");
                        ResultSet rs = ps.executeQuery();
                        int count = 0;
                        while (rs.next()) {
                            if (count == 3) {
                                out.println("</div><div class='row mt-4'>");
                                count = 0;
                            }
                %>
                <div class="col-md-4 mb-3">
                    <div class="card" style="width: 18rem;">
                        <img src="images/<%= rs.getString("imagen")%>" class="card-img-top" alt="Plato" style="height:200px; object-fit:cover;">
                        <div class="card-body">
                            <h5 class="card-title"><%= rs.getString("nombre")%></h5>
                            <p class="card-text">S/ <%= rs.getDouble("precio")%></p>
                            <form action="agregarCarrito.jsp" method="post" target="_self">
                                <div class="mb-2">
                                    <label for="cantidad_<%= rs.getInt("IdPlato")%>">Cantidad:</label>
                                    <input type="number" name="cantidad" id="cantidad_<%= rs.getInt("IdPlato")%>" value="1" min="1" class="form-control" required>
                                </div>
                                <input type="hidden" name="idPlato" value="<%= rs.getInt("IdPlato")%>">
                                <button type="submit" class="btn btn-primary">Agregar al carrito</button>
                            </form>
                        </div>
                    </div>
                </div>
                <%
                            count++;
                        }
                        rs.close();
                        ps.close();
                    } catch (SQLException e) {
                        out.println("<div class='alert alert-danger'>Error en la base de datos: " + e.getMessage() + "</div>");
                    } finally {
                        if (con != null) {
                            try {
                                con.close();
                            } catch (SQLException e) {
                                out.println("<div class='alert alert-danger'>Error al cerrar la conexi�n: " + e.getMessage() + "</div>");
                            }
                        }
                    }
                %>
            </div>

            <div class="mt-3">
                <a href="carrito.jsp" class="btn btn-success">Ir al carrito de compras</a>
            </div>

        </div>
        <div class="footer">
            <p>&copy; 2025 Restaurante Acurio's. Todos los derechos reservados.</p>
            <p>Dirección: Calle Ficticia 123, Lima, Perú | Teléfono: 123-456-789</p>
        </div>


        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>


        <script>
            document.addEventListener('DOMContentLoaded', function () {
                setTimeout(function () {
                    const alert = document.querySelector('.alert');
                    if (alert) {
                        const alertInstance = bootstrap.Alert.getOrCreateInstance(alert);
                        alertInstance.close();
                    }
                }, 3000);
            });
        </script>

    </body>
</html>
