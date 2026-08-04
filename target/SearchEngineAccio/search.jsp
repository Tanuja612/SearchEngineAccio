<%@ page language="java" contentType="text/html;charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Accio Search Results - Updated UI</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Poppins', sans-serif; }
        body { min-height: 100vh; background: linear-gradient(rgba(15, 23, 42, 0.65), rgba(15, 23, 42, 0.75)), url('https://images.unsplash.com/photo-1497366754035-f200968a6e72?auto=format&fit=crop&w=1600&q=80'); background-size: cover; background-position: center; color: #f8fafc; }
        .page-shell { min-height: 100vh; display: flex; flex-direction: column; padding: 24px 24px 40px; }
        .top-bar { width: min(1200px, 100%); margin: 0 auto 40px; display: flex; justify-content: space-between; align-items: center; }
        .brand { color: #ffffff; font-size: 1.4rem; font-weight: 700; letter-spacing: 0.08em; text-decoration: none; }
        .top-nav { display: flex; gap: 12px; align-items: center; }
        .top-nav a { text-decoration: none; color: #ffffff; background: rgba(255, 255, 255, 0.16); padding: 10px 16px; border-radius: 999px; transition: 0.2s ease; }
        .top-nav a:hover { background: rgba(255, 255, 255, 0.26); }
        .results-page { gap: 16px; }
        .results-panel { width: min(1000px, 100%); margin: 0 auto; background: rgba(255, 255, 255, 0.95); color: #111827; padding: 24px; border-radius: 20px; box-shadow: 0 18px 40px rgba(0, 0, 0, 0.2); }
        .results-header { margin: 20px 0 16px; }
        .results-meta { display: flex; justify-content: space-between; align-items: center; gap: 12px; }
        .results-header h2 { font-size: 1.3rem; margin-bottom: 4px; }
        .result-count { color: #2563eb; font-size: 0.95rem; font-weight: 600; }
        .result-tabs { display: flex; gap: 10px; margin: 10px 0 8px; }
        .result-tabs a { text-decoration: none; color: #4b5563; padding: 8px 12px; border-radius: 999px; font-size: 0.92rem; transition: 0.2s ease; }
        .result-tabs a:hover, .result-tabs a.active { background: #dbeafe; color: #1d4ed8; }
        .search-tools { display: flex; align-items: center; gap: 8px; margin: 6px 0 8px; color: #6b7280; font-size: 0.92rem; }
        .search-tools a { text-decoration: none; color: #4b5563; }
        .results-header p { color: #6b7280; }
        .faq-section, .related-section { margin: 18px 0 12px; padding: 16px; border: 1px solid #e5e7eb; border-radius: 14px; background: #f9fafb; }
        .faq-section h3, .related-section h3 { margin-bottom: 10px; font-size: 1rem; color: #111827; }
        .faq-section ul { padding-left: 18px; color: #374151; }
        .faq-section li + li { margin-top: 8px; }
        .related-section .suggestion-chips { display: flex; flex-wrap: wrap; gap: 10px; justify-content: flex-start; }
        .suggestion-chips a { text-decoration: none; padding: 8px 12px; border-radius: 999px; background: rgba(37, 99, 235, 0.1); color: #1d4ed8; transition: 0.2s ease; }
        .suggestion-chips a:hover { background: rgba(37, 99, 235, 0.18); }
        .result-list { list-style: none; display: flex; flex-direction: column; gap: 12px; }
        .result-card { border: 1px solid #e5e7eb; border-radius: 14px; padding: 14px 16px; background: #ffffff; box-shadow: 0 6px 16px rgba(15, 23, 42, 0.05); transition: transform 0.2s ease, box-shadow 0.2s ease; }
        .result-card:hover { transform: translateY(-3px); box-shadow: 0 12px 28px rgba(15, 23, 42, 0.12); }
        .result-title { color: #1d4ed8; font-size: 1.02rem; font-weight: 600; text-decoration: none; }
        .result-title:hover { text-decoration: underline; }
        .result-url { margin-top: 4px; color: #0f766e; font-size: 0.92rem; }
        .empty-state { padding: 20px 0; color: #6b7280; }
        .footer { text-align: center; margin-top: 20px; color: rgba(255, 255, 255, 0.82); font-size: 0.9rem; }
        .search-form.compact { width: 100%; }
        .search-box { display: flex; align-items: center; gap: 10px; background: #ffffff; border: 1px solid rgba(255, 255, 255, 0.9); border-radius: 999px; padding: 12px 16px; box-shadow: 0 12px 30px rgba(0, 0, 0, 0.16); }
        .search-icon { font-size: 1rem; color: #666666; }
        .search-box input { flex: 1; border: none; outline: none; font-size: 1rem; background: transparent; color: #111827; }
        .search-box button { border: none; background: #4285F4; color: #ffffff; padding: 10px 18px; border-radius: 999px; cursor: pointer; font-size: 0.95rem; transition: 0.2s ease; }
        .voice-button { background: #f3f4f6; color: #111827; padding: 10px 12px; margin-left: 2px; }
        .voice-button:hover { background: #e5e7eb; }
        .search-box button:hover { background: #1669F2; }
    </style>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/styles.css?v=2">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
</head>
<body>
    <div class="page-shell results-page">
        <header class="top-bar">
            <a class="brand" href="${pageContext.request.contextPath}/">Accio</a>
            <nav class="top-nav">
                <a href="History">Search History</a>
                <a href="https://www.google.com" target="_blank" rel="noopener noreferrer">Google</a>
            </nav>
        </header>

        <main class="results-panel">
            <form class="search-form compact" action="Search" method="get">
                <div class="search-box">
                    <span class="search-icon">🔎</span>
                    <input type="text" name="keyword" value="<%= request.getParameter("keyword") == null ? "" : request.getParameter("keyword") %>" placeholder="Search again" autocomplete="off" required>
                    <button class="voice-button" type="button" aria-label="Voice search">🎙️</button>
                    <button type="submit">Search</button>
                </div>
            </form>

            <%
                java.util.List<com.Accio.SearchResult> results = (java.util.List<com.Accio.SearchResult>) request.getAttribute("results");
                if (results == null) {
                    results = java.util.Collections.emptyList();
                }
            %>

            <div class="results-header">
                <div class="results-meta">
                    <h2>Search Results</h2>
                    <span class="result-count"><%= results.size() %> results</span>
                </div>
                <div class="result-tabs">
                    <a class="active" href="#">All</a>
                    <a href="#">Images</a>
                    <a href="#">News</a>
                </div>
                <div class="search-tools">
                    <span>Search tools</span>
                    <a href="#">▼</a>
                </div>
                <p>Showing useful matches for your query.</p>
            </div>

            <section class="faq-section">
                <h3>People also ask</h3>
                <ul>
                    <li>How do I build a Java servlet-based search app?</li>
                    <li>What is the role of MySQL in this project?</li>
                    <li>How can I view previous searches in the history page?</li>
                </ul>
            </section>

            <section class="related-section">
                <h3>Related searches</h3>
                <div class="suggestion-chips">
                    <a href="Search?keyword=servlet">Servlet</a>
                    <a href="Search?keyword=mysql">MySQL</a>
                    <a href="Search?keyword=history">History</a>
                    <a href="Search?keyword=java">Java</a>
                </div>
            </section>

            <% if (results.isEmpty()) { %>
                <div class="empty-state">
                    <p>No matches found right now. Try another keyword or visit the history page.</p>
                </div>
            <% } else { %>
                <ul class="result-list">
                    <% for (com.Accio.SearchResult result : results) { %>
                        <li class="result-card">
                            <a class="result-title" href="<%= result.getPageLink() %>" target="_blank" rel="noopener noreferrer">
                                <%= result.getPageTitle() %>
                            </a>
                            <p class="result-url"><%= result.getPageLink() %></p>
                        </li>
                    <% } %>
                </ul>
            <% } %>
        </main>

        <footer class="footer">Search Engine Accio © 2026</footer>
    </div>
</body>
</html>