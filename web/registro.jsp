<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <title>Registro - Restaurante Acurio's</title>
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/css/bootstrap.min.css" rel="stylesheet"
              integrity="sha384-4Q6Gf2aSP4eDXB8Miphtr37CMZZQ5oXLH2yaXMJ2w8e2ZtHTl7GptT4jmndRuHDT" crossorigin="anonymous">
    </head>
    <body>
        <div class="container mt-5">
            <h1>Registro de Usuario</h1>

            <form action="registroAction.jsp" method="POST">
                <div class="mb-3">
                    <label for="usuario" class="form-label">Nombre de usuario:</label>
                    <input type="text" id="usuario" name="usuario" required class="form-control" placeholder="Ingrese su nombre de usuario">
                </div>

                <div class="mb-3">
                    <label for="email" class="form-label">Correo electr�nico:</label>
                    <input type="email" id="email" name="email" required class="form-control" placeholder="Ingrese su correo electr�nico">
                </div>

                <div class="mb-3">
                    <label for="password" class="form-label">Contrase�a:</label>
                    <input type="password" id="password" name="password" required class="form-control" placeholder="Cree una contrase�a segura">
                </div>

                <button type="submit" class="btn btn-primary">Registrarse</button>
            </form>

            <p class="mt-3">�Ya tienes cuenta? <a href="login.jsp">Inicia sesi�n aqu�</a></p>
            <a href="index.jsp" class="btn btn-secondary mt-2">Volver al Inicio</a>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/js/bootstrap.bundle.min.js"
                integrity="sha384-FV1U+g+tk+0zC9e+p6ixnR6Kw1K1+yQfjVn7PdKoBjGe5Jh5jsoWlV7gI4v5pYXH"
                crossorigin="anonymous"></script>
    </body>
</html>
