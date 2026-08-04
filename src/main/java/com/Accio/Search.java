package com.Accio;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/Search")
public class Search extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String keyword = request.getParameter("keyword");

        if (keyword == null) {
            keyword = "";
        }

        System.out.println(keyword);

        try {
            Connection connection = DatabaseConnection.getConnection();

          if (connection == null) {
              throw new RuntimeException("Database connection is NULL.");
         }    
            // Insert keyword into history table
            PreparedStatement preparedStatement = connection.prepareStatement(
                    "INSERT INTO history VALUES(?, ?)");

            preparedStatement.setString(1, keyword);
            preparedStatement.setString(2,
                    "http://localhost:8080/SearchEngineAccio/Search?keyword=" + keyword);

            preparedStatement.executeUpdate();

            // Search pages
            String query = "SELECT pageTitle, pageLink, "
                    + "(LENGTH(LOWER(pageData)) - LENGTH(REPLACE(LOWER(pageData), LOWER(?), ''))) / LENGTH(?) "
                    + "AS countoccurence "
                    + "FROM pages "
                    + "ORDER BY countoccurence DESC "
                    + "LIMIT 30";

            PreparedStatement searchStatement = connection.prepareStatement(query);
            searchStatement.setString(1, keyword);
            searchStatement.setString(2, keyword);

            ResultSet resultSet = searchStatement.executeQuery();

            ArrayList<SearchResult> results = new ArrayList<>();

            while (resultSet.next()) {
                SearchResult searchResult = new SearchResult();
                searchResult.setPageTitle(resultSet.getString("pageTitle"));
                searchResult.setPageLink(resultSet.getString("pageLink"));
                results.add(searchResult);
            }

            resultSet.close();
            searchStatement.close();
            preparedStatement.close();
            connection.close();

            request.setAttribute("results", results);
            request.getRequestDispatcher("/search.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}