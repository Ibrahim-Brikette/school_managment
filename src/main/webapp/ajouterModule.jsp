<%--&lt;%&ndash;--%>
<%--  Created by IntelliJ IDEA.--%>
<%--  User: ibrah--%>
<%--  Date: 4/9/2026--%>
<%--  Time: 5:19 PM--%>
<%--  To change this template use File | Settings | File Templates.--%>
<%--&ndash;%&gt;--%>
<%--<%@ page contentType="text/html;charset=UTF-8" %>--%>
<%--<!DOCTYPE html>--%>
<%--<html>--%>
<%--<head>--%>
<%--    <meta charset="UTF-8">--%>
<%--    <title>Ajouter un module</title>--%>
<%--</head>--%>
<%--<body>--%>
<%--<h2>Ajouter un module</h2>--%>
<%--<form action="ajouterModule" method="post">--%>
<%--    Code : <input type="text" name="code" required><br><br>--%>
<%--    Libellé : <input type="text" name="libelle" required><br><br>--%>
<%--    Coefficient : <input type="number" name="coefficient" required><br><br>--%>
<%--    <button type="submit">Ajouter</button>--%>
<%--</form>--%>
<%--<br>--%>
<%--<a href="listeModules">Voir la liste des modules</a>--%>
<%--</body>--%>
<%--</html>--%>

<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ajouter un module</title>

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
            max-width: 620px;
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
            background: linear-gradient(135deg, var(--accent), var(--accent2));
            display: grid;
            place-items: center;
            font-size: 1.4rem;
        }

        .hd h1 {
            font-size: 1.45rem;
            font-weight: 700;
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
            padding: 1.5rem;
            margin-bottom: 1.25rem;
        }

        .card-label {
            font-size: .68rem;
            font-weight: 700;
            letter-spacing: .13em;
            text-transform: uppercase;
            color: var(--muted);
            margin-bottom: 1.2rem;
        }

        .form-group {
            margin-bottom: 1rem;
        }

        label {
            display: block;
            font-size: .75rem;
            color: var(--muted);
            margin-bottom: .3rem;
        }

        input {
            width: 100%;
            padding: .65rem .7rem;
            border-radius: 8px;
            border: 1px solid var(--border);
            background: var(--surface2);
            color: var(--text);
            font-family: var(--font);
            font-size: .85rem;
        }

        input:focus {
            outline: none;
            border-color: var(--accent);
        }

        .btn {
            display: inline-flex;
            align-items: center;
            gap: .4rem;
            font-size: .82rem;
            font-weight: 600;
            padding: .6rem 1.2rem;
            border-radius: 9px;
            cursor: pointer;
            border: none;
            text-decoration: none;
        }

        .btn-primary {
            background: linear-gradient(135deg, var(--accent), var(--accent2));
            color: #fff;
        }

        .btn-primary:hover {
            filter: brightness(1.12);
            transform: translateY(-1px);
        }

        .link {
            display: inline-block;
            margin-top: 1rem;
            font-size: .8rem;
            color: var(--muted);
            text-decoration: none;
        }

        .link:hover {
            color: var(--text);
        }

    </style>
</head>
<body>

<div class="page">

    <div class="hd">
        <div class="hd-icon">➕</div>
        <div>
            <h1>Ajouter un module</h1>
            <p>Création d’un nouveau module académique</p>
        </div>
    </div>

    <div class="card">
        <div class="card-label">📄 Formulaire</div>

        <form action="ajouterModule" method="post">

            <div class="form-group">
                <label>Code</label>
                <input type="text" name="code" required>
            </div>

            <div class="form-group">
                <label>Libellé</label>
                <input type="text" name="libelle" required>
            </div>

            <div class="form-group">
                <label>Coefficient</label>
                <input type="number" name="coefficient" required>
            </div>

            <button type="submit" class="btn btn-primary">✔ Ajouter</button>
        </form>
    </div>

    <a href="listeModules" class="link">← Retour à la liste des modules</a>

</div>

</body>
</html>