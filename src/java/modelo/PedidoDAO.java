package modelo;

import java.sql.*;
import java.util.*;

public class PedidoDAO {

    private Connection con;

    public PedidoDAO() throws SQLException {
        Conexion conexion = new Conexion();
        this.con = conexion.getConnection();
        if (this.con == null) {
            throw new SQLException("No se pudo establecer la conexión con la base de datos.");
        }
        // Desactiva el autocommit para manejar transacciones manualmente
        this.con.setAutoCommit(false);
    }

    public int registrarPedidoConDetalles(int idUsuario, List<Map<String, Object>> carrito) throws SQLException {
        int idPedido = 0;

        try {
            // 1. Insertar en la tabla Pedidos
            String pedidoSQL = "INSERT INTO Pedidos (IdUsuario, Estado) VALUES (?, ?)";
            try (PreparedStatement psPedido = con.prepareStatement(pedidoSQL, Statement.RETURN_GENERATED_KEYS)) {
                psPedido.setInt(1, idUsuario);
                psPedido.setString(2, "En proceso");
                psPedido.executeUpdate();

                ResultSet rs = psPedido.getGeneratedKeys();
                if (rs.next()) {
                    idPedido = rs.getInt(1);
                } else {
                    throw new SQLException("No se pudo obtener el ID del pedido.");
                }
            }

            // 2. Insertar detalles del pedido
            String detalleSQL = "INSERT INTO DetallePedido (IdPedido, IdPlato, Cantidad, PrecioUnitario) VALUES (?, ?, ?, ?)";
            try (PreparedStatement psDetalle = con.prepareStatement(detalleSQL)) {
                for (Map<String, Object> item : carrito) {
                    psDetalle.setInt(1, idPedido);
                    psDetalle.setInt(2, (Integer) item.get("idPlato"));
                    psDetalle.setInt(3, (Integer) item.get("cantidad"));
                    psDetalle.setDouble(4, (Double) item.get("precio"));
                    psDetalle.addBatch();
                }
                psDetalle.executeBatch();
            }

            // 3. Confirmar la transacción
            con.commit();
        } catch (SQLException e) {
            // Si algo falla, deshacer la transacción
            if (con != null) {
                con.rollback();
            }
            throw new SQLException("Error al registrar pedido y detalles. Se hizo rollback.", e);
        }

        return idPedido;
    }

    // Metodo para eliminar un pedido
    public void eliminarPedido(int idPedido) throws SQLException {
        try {
            // Eliminar primero los detalles del pedido
            eliminarDetallesPedido(idPedido);

            // Luego eliminar el pedido principal
            String sql = "DELETE FROM Pedidos WHERE IdPedido = ?";
            try (PreparedStatement ps = con.prepareStatement(sql)) {
                ps.setInt(1, idPedido);  // Establecer el valor del parámetro
                ps.executeUpdate();  // Ejecutar la consulta
            }

            // Hacer commit de la transacción sitodo fue exitoso
            con.commit();
        } catch (SQLException e) {
            // Si algo falla, hacer rollback
            if (con != null) {
                con.rollback();
            }
            throw new SQLException("Error al eliminar el pedido y sus detalles. Se hizo rollback.", e);
        }
    }

    public void eliminarDetallesPedido(int idPedido) throws SQLException {
        String sql = "DELETE FROM DetallePedido WHERE IdPedido = ?";
        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idPedido);  // Establecer el valor del parámetro
            ps.executeUpdate();  // Ejecutar la consulta
        }
    }
 
    public void cerrarConexion() {
        try {
            if (con != null && !con.isClosed()) {
                con.close();
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
