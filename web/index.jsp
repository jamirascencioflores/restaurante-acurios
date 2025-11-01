<%@page import="modelo.Conexion"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*, javax.sql.*" %>
<%@page session="true" %>
<%
    String rol = (String) session.getAttribute("rol");
    Integer userId = (Integer) session.getAttribute("userId");
%>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Inicio - Restaurante Acurio's</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/css/bootstrap.min.css" rel="stylesheet">
        <style>
            .hero-section {
                background-image: url('images/restaurante.jpg');
                background-size: cover;
                background-position: center;
                height: 500px;
                display: flex;
                justify-content: center;
                align-items: center;
                color: white;
                text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.5);
                font-size: 2.5rem;
            }
            .hero-section h1 {
                font-weight: bold;
            }
            .btn-primary-custom {
                background-color: #ff6347;
                border: none;
            }
            .btn-primary-custom:hover {
                background-color: #ff4500;
            }
            .card-custom {
                box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            }
            .footer {
                background-color: #333;
                color: white;
                padding: 20px;
                text-align: center;
                margin-top: 50px;
            }
            .container-platos {
                margin-bottom: 50px;
            }
            .card-img-top {
                height: 214px;
                object-fit: cover;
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
                        <li class="nav-item"><a class="nav-link" href="platos.jsp">Platos</a></li>
                        <li class="nav-item"><a class="nav-link" href="carrito.jsp">Carrito</a></li>
                            <%
                                String usuarioSesion = (String) session.getAttribute("usuario");
                                String rolSesion = (String) session.getAttribute("rol");
                            %>
                            <% if (usuarioSesion != null && "cliente".equals(rolSesion)) { %>
                        <li class="nav-item"><a class="nav-link" href="clienteDashboard.jsp">Zona Cliente</a></li>
                        <li class="nav-item"><a class="nav-link" href="logout.jsp">Cerrar Sesión</a></li>
                            <% } else { %>
                        <li class="nav-item"><a class="nav-link" href="login.jsp">Login</a></li>
                            <% }%>
                    </ul>
                </div>
            </div>
        </nav>

        <div class="hero-section">
            <h1>Bienvenido a la carta virtual de Acurio's</h1>
        </div>

        <div class="container mt-4 text-center">
            <p class="lead">Descubre nuestros deliciosos platos hechos con amor y pasión por la gastronomía peruana.</p>
        </div>

        <div class="container mt-5 container-platos">
            <h2 class="text-center">Platos Recomendados</h2>
            <div class="row">
                <!-- Card 1 -->
                <div class="col-md-4">
                    <div class="card card-custom">
                        <img src="images/ceviche.jpg" class="card-img-top" alt="Plato 1">
                        <div class="card-body">
                            <h5 class="card-title">Ceviche</h5>
                            <p class="card-text">Disfruta de un ceviche fresco, preparado con los mejores ingredientes.</p>
                            <a href="platos.jsp" class="btn btn-primary-custom">Ver más</a>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card card-custom">
                        <img src="images/lomo.jpg" class="card-img-top" alt="Plato 2">
                        <div class="card-body">
                            <h5 class="card-title">Lomo Saltado</h5>
                            <p class="card-text">Una mezcla deliciosa de carne, papas fritas y arroz, al estilo peruano.</p>
                            <a href="platos.jsp" class="btn btn-primary-custom">Ver más</a>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card card-custom">
                        <img src="images/aji.jpg" class="card-img-top" alt="Plato 3">
                        <div class="card-body">
                            <h5 class="card-title">Aji de Gallina</h5>
                            <p class="card-text">Un plato tradicional de la comida peruana, lleno de sabor.</p>
                            <a href="platos.jsp" class="btn btn-primary-custom">Ver más</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="footer">
            <p>&copy; 2025 Restaurante Acurio's. Todos los derechos reservados.</p>
            <p>Dirección: Calle Ficticia 123, Lima, Perú | Teléfono: 123-456-789</p>
        </div>
    </body>
</html>
