package com.Accio;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

@WebServlet("/SearchNew")
public class SearchNew extends HttpServlet {
    private static final String[] DEFAULT_TITLES = {
            "Search Engine Accio Home",
            "Java Servlet Tutorial",
            "Database Connection Setup",
            "History Page"
    };

    private static final String[] DEFAULT_LINKS = {
            "http://localhost:8080/SearchEngineAccio/",
            "https://www.example.com/java-servlet",
            "https://www.example.com/database-connection",
            "https://www.example.com/history-page"
    };

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String keyword = request.getParameter("keyword");
        if (keyword == null) {
            keyword = "";
        }
        keyword = keyword.trim();

        ArrayList<SearchResult> results = new ArrayList<>();

        try {
            Connection connection = DatabaseConnection.getConnection();
            if (connection != null) {
                try (PreparedStatement insertStatement = connection.prepareStatement(
                        "INSERT INTO history (keyword, searchLink) VALUES (?, ?)")) {
                    insertStatement.setString(1, keyword);
                    insertStatement.setString(2, "http://localhost:8080/SearchEngineAccio/Search?keyword=" + keyword);
                    insertStatement.executeUpdate();
                } catch (SQLException ignored) {
                    System.out.println("History insert skipped: " + ignored.getMessage());
                }

                try (PreparedStatement queryStatement = connection.prepareStatement(
                        "SELECT pageTitle, pageLink FROM pages WHERE LOWER(pageTitle) LIKE ? OR LOWER(pageData) LIKE ? ORDER BY pageTitle LIMIT 30")) {
                    String pattern = "%" + keyword.toLowerCase() + "%";
                    queryStatement.setString(1, pattern);
                    queryStatement.setString(2, pattern);
                    try (ResultSet resultSet = queryStatement.executeQuery()) {
                        while (resultSet.next()) {
                            SearchResult searchResult = new SearchResult();
                            searchResult.setPageTitle(resultSet.getString("pageTitle"));
                            searchResult.setPageLink(resultSet.getString("pageLink"));
                            results.add(searchResult);
                        }
                    }
                } catch (SQLException ignored) {
                    System.out.println("Database search query skipped: " + ignored.getMessage());
                }
            }
        } catch (Exception exception) {
            System.out.println("Search request failed: " + exception.getMessage());
        }

        if (results.isEmpty()) {
            results.addAll(getFallbackResults(keyword));
        }

        request.setAttribute("results", results);
        request.getRequestDispatcher("/search.jsp").forward(request, response);
    }

    private ArrayList<SearchResult> getFallbackResults(String keyword) {
        ArrayList<SearchResult> fallbackResults = new ArrayList<>();
        String normalizedKeyword = (keyword == null ? "" : keyword).toLowerCase();

        for (int i = 0; i < DEFAULT_TITLES.length; i++) {
            String title = DEFAULT_TITLES[i];
            String link = DEFAULT_LINKS[i];
            if (normalizedKeyword.isEmpty() || title.toLowerCase().contains(normalizedKeyword) || link.toLowerCase().contains(normalizedKeyword)) {
                SearchResult searchResult = new SearchResult();
                searchResult.setPageTitle(title);
                searchResult.setPageLink(link);
                fallbackResults.add(searchResult);
            }
        }

        if (fallbackResults.isEmpty()) {
            SearchResult searchResult = new SearchResult();
            searchResult.setPageTitle("No results found for \"" + keyword + "\"");
            searchResult.setPageLink("http://localhost:8080/SearchEngineAccio/");
            fallbackResults.add(searchResult);
        }

        return fallbackResults;
    }
}
