package com.Accio;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

@WebServlet("/History")
public class History extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ArrayList<HistoryResult> results = new ArrayList<>();
        try {
            Connection connection = DatabaseConnection.getConnection();
            if (connection != null) {
                try (ResultSet resultSet = connection.createStatement().executeQuery("SELECT keyword, searchLink FROM history")) {
                    while (resultSet.next()) {
                        HistoryResult historyResult = new HistoryResult();
                        historyResult.setKeyword(resultSet.getString("keyword"));
                        historyResult.setLink(resultSet.getString("searchLink"));
                        results.add(historyResult);
                    }
                } catch (SQLException ignored) {
                    System.out.println("History query skipped: " + ignored.getMessage());
                }
            }
        } catch (Exception exception) {
            System.out.println("History request failed: " + exception.getMessage());
        }

        request.setAttribute("results", results);
        request.getRequestDispatcher("/history.jsp").forward(request, response);
    }
}
