<%@ page session="true" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%
    String rol = (String) session.getAttribute("rol");
    if (rol == null || !rol.equals("administrador")) {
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
        <title>Administrador - Restaurante Acurio's</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/css/bootstrap.min.css" rel="stylesheet"
              integrity="sha384-4Q6Gf2aSP4eDXB8Miphtr37CMZZQ5oXLH2yaXMJ2w8e2ZtHTl7GptT4jmndRuHDT" crossorigin="anonymous">
    </head>
    <body>
        <div class="container mt-5">
            <h1>Bienvenido, <%= session.getAttribute("usuario")%>!</h1>

            <div class="mb-3">
                <a href="logout.jsp" class="btn btn-primary">Gestionar Usuarios</a>
            </div>

            <div class="mb-3">
                <a href="logout.jsp" class="btn btn-primary">Gestionar Platillos</a>
            </div>

            <div>
                <a href="logout.jsp" class="btn btn-danger">Cerrar sesi�n</a>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/js/bootstrap.bundle.min.js"
                integrity="sha384-FV1U+g+tk+0zC9e+p6ixnR6Kw1K1+yQfjVn7PdKoBjGe5Jh5jsoWlV7gI4v5pYXH"
        crossorigin="anonymous"></script>
    </body>
</html>
