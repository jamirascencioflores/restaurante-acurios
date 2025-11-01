# 🍽️ Sistema Web - Restaurante Acurio’s

Aplicación web desarrollada en **Java EE** con **JSP**, **Servlets** y **MySQL**, desplegada en **Apache Tomcat**.  
Permite la gestión de platos, pedidos y clientes mediante una interfaz moderna y dinámica.

---

## 🧩 Características principales
- Página principal con carta de platos.
- Módulo de pedidos y carrito de compras.
- Login y panel de cliente.
- Conexión a base de datos MySQL.
- Diseño responsivo con **Bootstrap 5**.

---

## ⚙️ Tecnologías utilizadas
| Categoría | Tecnologías |
|------------|--------------|
| Lenguaje | Java 17 |
| Framework Web | JSP / Servlets |
| Servidor | Apache Tomcat 10.1 |
| Base de Datos | MySQL |
| Frontend | HTML5, CSS3, Bootstrap 5 |
| IDE | IntelliJ IDEA Ultimate |
| Control de versiones | Git & GitHub |

---

## 🚀 Cómo ejecutar el proyecto
1. Clonar el repositorio:
   ```bash
   git clone https://github.com/jamirascencioflores/restaurante-acurios.git

2. Abrir el proyecto en IntelliJ IDEA o NetBeans.
3. Configurar la conexión a MySQL en ``` src/java/modelo/Conexion.java:```
   ```bash
   private static final String URL = "jdbc:mysql://localhost:3306/restaurante";
   private static final String USER = "root";
   private static final String PASSWORD = "tu_contraseña";
   ```
4. Configurar Apache Tomcat (versión 10.1 o superior) y desplegar el proyecto.
5. Iniciar el servidor y acceder a:
   ```bash
    http://localhost:8080/
   ```
## 🧠 Estructura del proyecto
    ```
    web/
    ├── images/
    ├── META-INF/
    │   └── context.xml
    ├── index.jsp
    ├── platos.jsp
    ├── carrito.jsp
    ├── login.jsp
    ├── clienteDashboard.jsp
    └── ...
    src/
    └── modelo/
    └── Conexion.java
    ```
---
## 🖼️ Capturas de pantalla

### 🏠 Página principal
   ![Inicio del sistema](screenshots/inicio.png)

---

### 📋 Carta de platos
   ![Carta_de_platos](screenshots/platos.png)

---
### 🧾 Pedido realizado
   ![Lista de_Pedido](screenshots/pedido.png)

---
### 👤 Iniciar sesión
   ![Login_de_Usuario](screenshots/login.png)

---
## 👨‍💻 Autor

**Jamir Ascencio Flores**  
📍 Lima, Perú

📧 [jamirascencio@gmail.com](mailto:jamirascencio@gmail.com)  
💼 [LinkedIn](https://www.linkedin.com/in/jamir-ascencio)  
🐙 [GitHub](https://github.com/jamirascencioflores)

---