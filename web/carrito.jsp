<%@ page import="java.util.*" %>
<%@ page session="true" %>
<%@ page import="modelo.Conexion" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>


<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta http-equiv="X-UA-Compatible" content="IE=edge">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Carrito de Compras - Restaurante Acurio's</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/css/bootstrap.min.css" rel="stylesheet"
              integrity="sha384-4Q6Gf2aSP4eDXB8Miphtr37CMZZQ5oXLH2yaXMJ2w8e2ZtHTl7GptT4jmndRuHDT" crossorigin="anonymous">
        <style>
            html, body {
                height: 100%;
                margin: 0;
            }

            .wrapper {
                display: flex;
                flex-direction: column;
                height: 100%;
            }

            .content {
                flex: 1;
            }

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
        <div class="wrapper">
            <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
                <div class="container-fluid">
                    <a class="navbar-brand" href="#">Restaurante Acurio's</a>
                    <div class="collapse navbar-collapse">
                        <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                            <li class="nav-item"><a class="nav-link" href="index.jsp">Inicio</a></li>
                            <li class="nav-item"><a class="nav-link" href="platos.jsp">Platos</a></li>
                            <li class="nav-item"><a class="nav-link active" href="carrito.jsp">Carrito</a></li>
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

            <div class="container mt-4 content">
                <h2>Resumen de Compra</h2>
                <%
                    ArrayList<Map<String, Object>> carrito = (ArrayList<Map<String, Object>>) session.getAttribute("carrito");

                    if (carrito != null && !carrito.isEmpty()) {
                        double total = 0;
                %>
                <table class="table">
                    <thead>
                        <tr>
                            <th>Nombre</th>
                            <th>Cantidad</th>
                            <th>Precio Unitario</th>
                            <th>Total</th>
                            <th>Acción</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            for (int i = 0; i < carrito.size(); i++) {
                                Map<String, Object> item = carrito.get(i);
                                String nombre = (String) item.get("nombre");
                                int cantidad = (int) item.get("cantidad");
                                double precio = (double) item.get("precio");
                                double subtotal = precio * cantidad;
                                total += subtotal;
                        %>
                        <tr>
                            <td><%= nombre%></td>
                            <td><%= cantidad%></td>
                            <td>S/ <%= precio%></td>
                            <td>S/ <%= subtotal%></td>
                            <td>
                                <form action="eliminarCarrito.jsp" method="post" style="display:inline;">
                                    <input type="hidden" name="index" value="<%= i%>" />
                                    <button type="submit" class="btn btn-danger btn-sm">Eliminar</button>
                                </form>
                            </td>
                        </tr>
                        <%
                            }
                        %>
                    </tbody>
                </table>
                <h3>Total: S/ <%= total%></h3>
                <div class="mb-3">
                    <form action="procesarPedido.jsp" method="post">
                        <button type="submit" class="btn btn-primary">Proceder a Pagar</button>
                    </form>
                </div>

                <%
                } else {
                %>
                <div class="alert alert-warning">No hay productos en el carrito.</div>
                <%
                    }
                %>
                <a href="platos.jsp" class="btn btn-secondary">Volver a los Platos</a>
            </div>

            <div class="footer">
                <p>&copy; 2025 Restaurante Acurio's. Todos los derechos reservados.</p>
                <p>Dirección: Calle Ficticia 123, Lima, Perú | Teléfono: 123-456-789</p>
            </div>
        </div>
    </body>
</html>
