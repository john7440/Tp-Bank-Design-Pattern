package database;

import exception.DatabaseConnectionException;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DatabaseConnection {
    private static DatabaseConnection instance;

    private final String url;
    private final String user;
    private final String password;
    private Connection connection;

    private DatabaseConnection() {
        url = requireEnvironmentVariable("TPBANK_DB_URL");
        user = requireEnvironmentVariable("TPBANK_DB_USER");
        password = requireEnvironmentVariable("TPBANK_DB_PASSWORD");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new DatabaseConnectionException("MySQL driver not found", e);
        }

        connection = openConnection();
        System.out.println("Connected");
    }

    /**
     * Returns the connection manager configured from the process environment.
     *
     * @return the shared database connection manager
     */
    public static synchronized DatabaseConnection getInstance() {
        if (instance == null) {
            instance = new DatabaseConnection();
        }
        return instance;
    }

    /**
     * Returns the active connection, reopening it with the same configuration if closed.
     *
     * @return an open database connection
     */
    public Connection getConnection() {
        try {
            if (connection == null || connection.isClosed()) {
                connection = openConnection();
            }
            return connection;
        } catch (SQLException e) {
            throw new DatabaseConnectionException("Connection failed", e);
        }
    }

    /** Closes the connection if it is open. */
    public void closeConnection() {
        try {
            if (connection != null && !connection.isClosed()) {
                connection.close();
            }
        } catch (SQLException e) {
            throw new DatabaseConnectionException("Error closing connection", e);
        }
    }

    private Connection openConnection() {
        try {
            return DriverManager.getConnection(url, user, password);
        } catch (SQLException e) {
            throw new DatabaseConnectionException("Connection failed", e);
        }
    }

    private static String requireEnvironmentVariable(String name) {
        String value = System.getenv(name);
        if (value == null || value.isBlank()) {
            throw new DatabaseConnectionException("Missing or blank environment variable: " + name);
        }
        return value;
    }
}
