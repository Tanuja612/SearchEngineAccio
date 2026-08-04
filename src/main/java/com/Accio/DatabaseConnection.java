package com.Accio;

import java.sql.Connection;
import java.sql.DriverManager;

public class DatabaseConnection {

    private static Connection connection = null;

    public static Connection getConnection() {

        try {

            if (connection != null && !connection.isClosed()) {
                return connection;
            }

            String url = "jdbc:mysql://localhost:3306/searchaccio?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
            String username = "root";
            String password = "Root@123";

            Class.forName("com.mysql.cj.jdbc.Driver");

            connection = DriverManager.getConnection(url, username, password);

            System.out.println("=================================");
            System.out.println("DATABASE CONNECTED SUCCESSFULLY");
            System.out.println("=================================");

            return connection;

        } catch (Exception e) {

            System.out.println("=================================");
            System.out.println("DATABASE CONNECTION FAILED");
            System.out.println("=================================");

            e.printStackTrace();

            return null;
        }
    }
}