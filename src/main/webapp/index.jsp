
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Accio Search - Updated UI</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Poppins', sans-serif; }
        body { min-height: 100vh; background: linear-gradient(rgba(15, 23, 42, 0.65), rgba(15, 23, 42, 0.75)), url('https://images.unsplash.com/photo-1497366754035-f200968a6e72?auto=format&fit=crop&w=1600&q=80'); background-size: cover; background-position: center; color: #f8fafc; }
        .page-shell { min-height: 100vh; display: flex; flex-direction: column; padding: 24px 24px 40px; }
        .top-bar { width: min(1200px, 100%); margin: 0 auto 40px; display: flex; justify-content: space-between; align-items: center; }
        .brand { color: #ffffff; font-size: 1.4rem; font-weight: 700; letter-spacing: 0.08em; text-decoration: none; }
        .top-nav { display: flex; gap: 12px; align-items: center; }
        .top-nav a { text-decoration: none; color: #ffffff; background: rgba(255, 255, 255, 0.16); padding: 10px 16px; border-radius: 999px; transition: 0.2s ease; }
        .top-nav a:hover { background: rgba(255, 255, 255, 0.26); }
        .hero { flex: 1; display: flex; flex-direction: column; justify-content: center; align-items: center; text-align: center; gap: 20px; }
        .logo { font-size: clamp(3rem, 6vw, 5.2rem); font-weight: 700; letter-spacing: 0.12em; margin-bottom: 8px; user-select: none; animation: floatIn 0.8s ease both; }
        .logo span { display: inline-block; transition: transform 0.2s ease; }
        .logo:hover span { transform: translateY(-4px); }
        .blue { color: #4285F4; } .red { color: #EA4335; } .yellow { color: #FBBC05; } .green { color: #34A853; }
        .search-form { width: min(760px, 100%); }
        .search-box { display: flex; align-items: center; gap: 10px; background: #ffffff; border: 1px solid rgba(255, 255, 255, 0.9); border-radius: 999px; padding: 12px 16px; box-shadow: 0 12px 30px rgba(0, 0, 0, 0.16); }
        .search-icon { font-size: 1rem; color: #666666; }
        .search-box input { flex: 1; border: none; outline: none; font-size: 1rem; background: transparent; color: #111827; }
        .search-box button { border: none; background: #4285F4; color: #ffffff; padding: 10px 18px; border-radius: 999px; cursor: pointer; font-size: 0.95rem; transition: 0.2s ease; }
        .voice-button { background: #f3f4f6; color: #111827; padding: 10px 12px; margin-left: 2px; }
        .voice-button:hover { background: #e5e7eb; }
        .search-box button:hover { background: #1669F2; }
        .helper-text { color: rgba(255, 255, 255, 0.86); font-size: 0.95rem; }
        .suggestion-chips { display: flex; flex-wrap: wrap; justify-content: center; gap: 10px; margin-top: 4px; }
        .suggestion-chips a { text-decoration: none; padding: 8px 12px; border-radius: 999px; background: rgba(255, 255, 255, 0.16); color: #ffffff; transition: 0.2s ease; }
        .suggestion-chips a:hover { background: rgba(255, 255, 255, 0.28); }
        .footer { text-align: center; margin-top: 20px; color: rgba(255, 255, 255, 0.82); font-size: 0.9rem; }
        @keyframes floatIn { from { opacity: 0; transform: translateY(10px); } to { opacity: 1; transform: translateY(0); } }
    </style>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/styles.css?v=2">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
</head>
<body>
    <div class="page-shell">
        <header class="top-bar">
            <a class="brand" href="${pageContext.request.contextPath}/">Accio</a>
            <nav class="top-nav">
                <a href="History">Search History</a>
                <a href="https://www.google.com" target="_blank" rel="noopener noreferrer">Google</a>
            </nav>
        </header>

        <main class="hero">
            <div class="logo">
                <span class="blue">G</span>
                <span class="red">o</span>
                <span class="yellow">o</span>
                <span class="blue">g</span>
                <span class="green">l</span>
                <span class="red">e</span>
            </div>

            <form class="search-form" action="Search" method="get">
                <div class="search-box">
                    <span class="search-icon">🔎</span>
                    <input type="text" name="keyword" placeholder="Search programming tutorials, Java, MySQL..." autocomplete="off" required>
                    <button class="voice-button" type="button" aria-label="Voice search">🎙️</button>
                    <button type="submit">Search</button>
                </div>
            </form>

            <div class="helper-text">
                <div class="suggestion-chips">
                    <a href="Search?keyword=servlet">Servlet</a>
                    <a href="Search?keyword=mysql">MySQL</a>
                    <a href="Search?keyword=history">History</a>
                    <a href="Search?keyword=java">Java</a>
                </div>
            </div>
        </main>

        <footer class="footer">Search Engine Accio © 2026</footer>
    </div>
</body>
</html>