package config;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class Conexion {
    private static Connection con = null;
    private static final String URL = "jdbc:mysql://localhost:3306/biblioteca_untec?useSSL=false&serverTimezone=UTC";
    private static final String USER = "root";
    private static final String PASS = "Antonio123";

    private Conexion() {}

    public static Connection getConexion() {
        try {
            if (con == null || con.isClosed()) {
                Class.forName("com.mysql.cj.jdbc.Driver");
                con = DriverManager.getConnection(URL, USER, PASS);
            }
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return con;
    }
}