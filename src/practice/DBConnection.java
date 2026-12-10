package practice;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    private static final String url = "jdbc:mysql://localhost:3306/hospital_db";
    private static final String username = ("DB_USERNAME");
    private static final String password = ("DB_PASSWORD");

    public static Connection getConnection() throws SQLException {

        Connection con = DriverManager.getConnection(url, username, password);

        return con;
    }
}
