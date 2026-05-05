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
<%--    <title>Liste des modules</title>--%>
<%--</head>--%>
<%--<body>--%>
<%--<h2>Liste des modules</h2>--%>
<%--<table border="1">--%>
<%--    <tr>--%>
<%--        <th>ID</th>--%>
<%--        <th>Code</th>--%>
<%--        <th>Libellé</th>--%>
<%--        <th>Coefficient</th>--%>
<%--    </tr>--%>
<%--    <c:forEach var="m" items="${modules}">--%>
<%--        <tr>--%>
<%--            <td>${m.id}</td>--%>
<%--            <td>${m.code}</td>--%>
<%--            <td>${m.libelle}</td>--%>
<%--            <td>${m.coefficient}</td>--%>
<%--        </tr>--%>
<%--    </c:forEach>--%>
<%--</table>--%>
<%--<br>--%>
<%--<a href="ajouterModule.jsp">ajouter un module</a>--%>
<%--</body>--%>
<%--</html>--%>


<%--
  Created by IntelliJ IDEA.
  User: ibrah
  Date: 4/9/2026
  Time: 5:19 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Liste des modules</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link href="https://fonts.googleapis.com/css2?family=Sora:wght@300;400;500;600;700&family=JetBrains+Mono:wght@400;500&display=swap"
          rel="stylesheet">
    <style>
        *, *::before, *::after {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        :root {
            --bg: #0b0f1a;
            --surface: #121826;
            --surface2: #182030;
            --border: #1d2d42;
            --accent: #3b82f6;
            --accent2: #6366f1;
            --text: #e2e8f0;
            --muted: #6b7fa0;
            --font: 'Sora', sans-serif;
            --mono: 'JetBrains Mono', monospace;
        }

        body {
            font-family: var(--font);
            background: var(--bg);
            color: var(--text);
            min-height: 100vh;
            padding: 2.5rem 1.25rem 5rem;
            background-image: radial-gradient(ellipse 70% 45% at 15% -5%, rgba(59, 130, 246, .13) 0%, transparent 60%),
            radial-gradient(ellipse 55% 40% at 85% 105%, rgba(99, 102, 241, .10) 0%, transparent 60%);
        }

        .page {
            max-width: 860px;
            margin: 0 auto;
        }

        .hd {
            display: flex;
            align-items: center;
            gap: .9rem;
            margin-bottom: 2rem;
        }

        .hd-icon {
            width: 44px;
            height: 44px;
            border-radius: 12px;
            flex-shrink: 0;
            background: linear-gradient(135deg, var(--accent), var(--accent2));
            display: grid;
            place-items: center;
            font-size: 1.4rem;
        }

        .hd h1 {
            font-size: 1.45rem;
            font-weight: 700;
            letter-spacing: -.03em;
        }

        .hd p {
            font-size: .76rem;
            color: var(--muted);
            margin-top: 3px;
        }

        .card {
            background: var(--surface);
            border: 1px solid var(--border);
            border-radius: 14px;
            padding: 1.4rem 1.5rem;
            margin-bottom: 1.25rem;
        }

        .card-label {
            font-size: .68rem;
            font-weight: 700;
            letter-spacing: .13em;
            text-transform: uppercase;
            color: var(--muted);
            margin-bottom: 1rem;
        }

        .tbl-wrap {
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            font-size: .865rem;
        }

        thead tr {
            background: var(--surface2);
        }

        th {
            padding: .72rem 1rem;
            text-align: left;
            font-size: .67rem;
            font-weight: 700;
            letter-spacing: .12em;
            text-transform: uppercase;
            color: var(--muted);
            border-bottom: 1px solid var(--border);
        }

        td {
            padding: .82rem 1rem;
            border-bottom: 1px solid var(--border);
            vertical-align: middle;
        }

        tbody tr:last-child td {
            border-bottom: none;
        }

        tbody tr {
            transition: background .12s;
        }

        tbody tr:hover {
            background: rgba(59, 130, 246, .035);
        }

        .badge-id {
            font-family: var(--mono);
            font-size: .76rem;
            background: var(--surface2);
            border: 1px solid var(--border);
            color: var(--accent);
            padding: .18rem .5rem;
            border-radius: 5px;
            display: inline-block;
        }

        .badge-code {
            font-family: var(--mono);
            font-size: .76rem;
            background: rgba(99, 102, 241, .12);
            color: #a5b4fc;
            border: 1px solid rgba(99, 102, 241, .22);
            padding: .18rem .55rem;
            border-radius: 5px;
            display: inline-block;
        }

        .coef {
            font-family: var(--mono);
            font-size: .82rem;
            color: #6ee7b7;
        }

        .empty {
            text-align: center;
            padding: 3rem 1rem;
            color: var(--muted);
        }

        .empty .ico {
            font-size: 2.2rem;
            margin-bottom: .6rem;
        }

        .btn {
            display: inline-flex;
            align-items: center;
            gap: .4rem;
            font-family: var(--font);
            font-size: .82rem;
            font-weight: 600;
            padding: .58rem 1.2rem;
            border: 1px solid transparent;
            border-radius: 9px;
            cursor: pointer;
            transition: all .16s ease;
            text-decoration: none;
        }

        .btn-primary {
            background: linear-gradient(135deg, var(--accent) 0%, var(--accent2) 100%);
            color: #fff;
        }

        .btn-primary:hover {
            filter: brightness(1.12);
            transform: translateY(-1px);
        }
    </style>
</head>
<body>
<div class="page">

    <div class="hd">
        <div class="hd-icon">📚</div>
        <div>
            <h1>Liste des modules</h1>
            <p>Gestion des modules académiques</p>
        </div>
    </div>

    <div class="card">
        <div class="card-label">📋 Modules</div>
        <div class="tbl-wrap">
            <c:choose>
                <c:when test="${empty modules}">
                    <div class="empty">
                        <div class="ico">📭</div>
                        Aucun module trouvé.
                    </div>
                </c:when>
                <c:otherwise>
                    <table>
                        <thead>
                        <tr>
                            <th>ID</th>
                            <th>Code</th>
                            <th>Libellé</th>
                            <th>Coefficient</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:forEach var="m" items="${modules}">
                            <tr>
                                <td><span class="badge-id">${m.id}</span></td>
                                <td><span class="badge-code">${m.code}</span></td>
                                <td>${m.libelle}</td>
                                <td><span class="coef">${m.coefficient}</span></td>
                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
                </c:otherwise>
            </c:choose>
        </div>
    </div>

    <a href="ajouterModule.jsp" class="btn btn-primary">✚ Ajouter un module</a>

</div>
</body>
</html>
