<%--&lt;%&ndash;--%>
<%--  Created by IntelliJ IDEA.--%>
<%--  User: ibrah--%>
<%--  Date: 4/9/2026--%>
<%--  Time: 5:20 PM--%>
<%--  To change this template use File | Settings | File Templates.--%>
<%--&ndash;%&gt;--%>
<%--<%@ page contentType="text/html;charset=UTF-8" %>--%>
<%--<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>--%>
<%--<!DOCTYPE html>--%>
<%--<html>--%>
<%--<head>--%>
<%--    <meta charset="UTF-8">--%>
<%--    <title>Liste des inscriptions</title>--%>
<%--</head>--%>
<%--<body>--%>
<%--<h2>Liste des inscriptions</h2>--%>
<%--<table border="1">--%>
<%--    <tr>--%>
<%--        <th>ID</th>--%>
<%--        <th>Étudiant</th>--%>
<%--        <th>Module</th>--%>
<%--        <th>Date</th>--%>
<%--        <th>Note</th>--%>
<%--    </tr>--%>
<%--    <c:forEach var="i" items="${inscriptions}">--%>
<%--        <tr>--%>
<%--            <td>${i.id}</td>--%>
<%--            <td>${i.etudiant.nom} ${i.etudiant.prenom}</td>--%>
<%--            <td>${i.module.libelle}</td>--%>
<%--            <td>${i.dateInscription}</td>--%>
<%--            <td>${i.note}</td>--%>
<%--        </tr>--%>
<%--    </c:forEach>--%>
<%--</table>--%>
<%--</body>--%>
<%--</html>--%>


<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Liste des inscriptions</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link href="https://fonts.googleapis.com/css2?family=Sora:wght@300;400;500;600;700&family=JetBrains+Mono:wght@400&display=swap"
          rel="stylesheet">

    <style>
        :root {
            --bg: #0b0f1a;
            --surface: #121826;
            --surface2: #182030;
            --border: #1d2d42;
            --accent: #3b82f6;
            --text: #e2e8f0;
            --muted: #6b7fa0;
            --mono: 'JetBrains Mono', monospace;
            --font: 'Sora', sans-serif;
        }

        body {
            font-family: var(--font);
            background: var(--bg);
            color: var(--text);
            padding: 2rem;
        }

        .page {
            max-width: 900px;
            margin: auto;
        }

        .card {
            background: var(--surface);
            border: 1px solid var(--border);
            border-radius: 14px;
            padding: 1.5rem;
        }

        h2 {
            margin-bottom: 1rem;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th {
            text-align: left;
            font-size: .7rem;
            color: var(--muted);
            padding: .6rem;
            border-bottom: 1px solid var(--border);
        }

        td {
            padding: .7rem;
            border-bottom: 1px solid var(--border);
        }

        tr:hover {
            background: rgba(59, 130, 246, .05);
        }

        .badge {
            font-family: var(--mono);
            font-size: .75rem;
            color: var(--accent);
        }
    </style>
</head>

<body>

<div class="page">
    <div class="card">
        <h2>📋 Liste des inscriptions</h2>

        <table>
            <thead>
            <tr>
                <th>ID</th>
                <th>Étudiant</th>
                <th>Module</th>
                <th>Date</th>
                <th>Note</th>
            </tr>
            </thead>

            <tbody>
            <c:forEach var="i" items="${inscriptions}">
                <tr>
                    <td><span class="badge">${i.id}</span></td>
                    <td>${i.etudiant.nom} ${i.etudiant.prenom}</td>
                    <td>${i.module.libelle}</td>
                    <td>${i.dateInscription}</td>
                    <td>${i.note}</td>
                </tr>
            </c:forEach>
            </tbody>

        </table>

    </div>
</div>

</body>
</html>