<%@ page session="true" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%
    String rol = (String) session.getAttribute("rol");
    if (rol == null || !rol.equals("empleado")) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta http-equiv="X-UA-Compatible" content="IE=edge">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Empleado - Restaurante Acurio's</title>
        <!-- Incluir Bootstrap -->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/css/bootstrap.min.css" rel="stylesheet">
    </head>
    <body>
        <div class="container mt-5">
            <h1 class="mb-4">Bienvenido, <%= session.getAttribute("usuario")%>!</h1>

            <div class="alert alert-info" role="alert">
                �Bienvenido al �rea de empleados de Acurio's Restaurant!
            </div>

            <div class="mb-3">
                <a href="platos.jsp" class="btn btn-primary">Gestionar Platillos</a>
            </div>

            <div>
                <a href="logout.jsp" class="btn btn-danger">Cerrar sesi�n</a>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>
