<%--<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>--%>
<%--&lt;%&ndash;--%>
<%--  Created by IntelliJ IDEA.--%>
<%--  User: ibrah--%>
<%--  Date: 4/22/2026--%>
<%--  Time: 5:15 PM--%>
<%--  To change this template use File | Settings | File Templates.--%>
<%--&ndash;%&gt;--%>
<%--<%@ page contentType="text/html;charset=UTF-8" language="java" %>--%>
<%--<html>--%>
<%--<head>--%>
<%--    <title>Title</title>--%>
<%--</head>--%>
<%--<body>--%>
<%--<h2>Inscrire un étudiant</h2>--%>
<%--<c:if test="${not empty erreur}">--%>
<%--    <p style="color:red;">${erreur}</p>--%>
<%--</c:if>--%>
<%--<form action="formInscription" method="post">--%>
<%--    &lt;%&ndash;<form action="inscrireEtudiant" method="post">&ndash;%&gt;--%>
<%--    Étudiant :--%>
<%--    <select name="cin">--%>
<%--        <c:forEach var="e" items="${etudiants}">--%>
<%--            <option value="${e.cin}">${e.cin} - ${e.nom} ${e.prenom}</option>--%>
<%--        </c:forEach>--%>
<%--    </select>--%>
<%--    <br><br>--%>
<%--    Module :--%>
<%--    <select name="idModule">--%>
<%--        <c:forEach var="m" items="${modules}">--%>
<%--            <option value="${m.id}">${m.code} - ${m.libelle}</option>--%>
<%--        </c:forEach>--%>
<%--    </select>--%>
<%--    <br><br>--%>
<%--    <button type="submit">Inscrire</button>--%>
<%--</form>--%>
<%--</body>--%>
<%--</html>--%>

<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Inscrire un étudiant</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link href="https://fonts.googleapis.com/css2?family=Sora:wght@300;400;500;600;700&display=swap" rel="stylesheet">

    <style>
        /* SAME THEME */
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
        }

        body {
            font-family: var(--font);
            background: var(--bg);
            color: var(--text);
            padding: 2rem;
        }

        .page {
            max-width: 600px;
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

        .form-group {
            margin-bottom: 1rem;
        }

        label {
            font-size: .75rem;
            color: var(--muted);
            display: block;
            margin-bottom: .3rem;
        }

        select {
            width: 100%;
            padding: .6rem;
            border-radius: 8px;
            border: 1px solid var(--border);
            background: var(--surface2);
            color: var(--text);
        }

        .btn {
            padding: .6rem 1.2rem;
            border: none;
            border-radius: 9px;
            background: linear-gradient(135deg, var(--accent), var(--accent2));
            color: #fff;
            cursor: pointer;
        }

        .error {
            color: #f87171;
            margin-bottom: 1rem;
        }
    </style>
</head>

<body>

<div class="page">
    <div class="card">
        <h2>📚 Inscrire un étudiant</h2>

        <c:if test="${not empty erreur}">
            <div class="error">${erreur}</div>
        </c:if>

        <form action="formInscriptionEtudiant" method="post">

            <div class="form-group">
                <label>Étudiant</label>
                <select name="cin">
                    <c:forEach var="e" items="${etudiants}">
                        <option value="${e.cin}">
                                ${e.cin} - ${e.nom} ${e.prenom}
                        </option>
                    </c:forEach>
                </select>
            </div>

            <div class="form-group">
                <label>Module</label>
                <select name="idModule">
                    <c:forEach var="m" items="${modules}">
                        <option value="${m.id}">
                                ${m.code} - ${m.libelle}
                        </option>
                    </c:forEach>
                </select>
            </div>

            <button class="btn">✔ Inscrire</button>

        </form>
    </div>
</div>

</body>
</html>