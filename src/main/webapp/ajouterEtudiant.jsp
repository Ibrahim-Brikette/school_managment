<%--
  Created by IntelliJ IDEA.
  User: ibrah
  Date: 4/9/2026
  Time: 5:19 PM
  To change this template use File | Settings | File Templates.
--%>
<%--<%@ page contentType="text/html;charset=UTF-8" %>--%>
<%--<!DOCTYPE html>--%>
<%--<html>--%>
<%--<head>--%>
<%--    <meta charset="UTF-8">--%>
<%--    <title>Ajouter un étudiant</title>--%>
<%--</head>--%>
<%--<body>--%>
<%--<h2>Ajouter un étudiant</h2>--%>
<%--<form action="ajouterEtudiant" method="post">--%>
<%--    CIN : <input type="text" name="cin" required><br><br>--%>
<%--    Nom : <input type="text" name="nom" required><br><br>--%>
<%--    Prénom : <input type="text" name="prenom" required><br><br>--%>
<%--    Classe : <input type="text" name="classe" required><br><br>--%>
<%--    <button type="submit">Ajouter</button>--%>
<%--</form>--%>
<%--<br>--%>
<%--<a href="listeEtudiants">Voir la liste des étudiants</a>--%>
<%--</body>--%>
<%--</html>--%>

<%--<div class="container">--%>

<%--    <h2>Ajouter un étudiant</h2>--%>

<%--    <form action="ajouterEtudiant" method="post">--%>
<%--        <input type="text" name="cin" placeholder="CIN" required>--%>
<%--        <input type="text" name="nom" placeholder="Nom" required>--%>
<%--        <input type="text" name="prenom" placeholder="Prénom" required>--%>
<%--        <input type="text" name="classe" placeholder="Classe" required>--%>
<%--        <button type="submit">Ajouter</button>--%>
<%--    </form>--%>

<%--    <a href="listeEtudiants">Voir la liste des étudiants</a>--%>

<%--</div>--%>

<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ajouter un étudiant</title>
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
            --success: #10b981;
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
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 2rem 1rem;
            background-image: radial-gradient(ellipse 70% 50% at 15% 0%, rgba(59, 130, 246, .13) 0%, transparent 60%),
            radial-gradient(ellipse 55% 40% at 85% 100%, rgba(99, 102, 241, .10) 0%, transparent 60%);
        }

        /* ── CONTAINER ──────────────────────────────────────── */
        .container {
            width: 100%;
            max-width: 500px;
        }

        /* ── HEADER ─────────────────────────────────────────── */
        .hd {
            display: flex;
            align-items: center;
            gap: .9rem;
            margin-bottom: 1.75rem;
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
            font-size: 1.35rem;
            font-weight: 700;
            letter-spacing: -.03em;
        }

        .hd p {
            font-size: .76rem;
            color: var(--muted);
            margin-top: 3px;
        }

        /* ── CARD ───────────────────────────────────────────── */
        .card {
            background: var(--surface);
            border: 1px solid var(--border);
            border-radius: 16px;
            padding: 2rem;
        }

        /* ── FORM ───────────────────────────────────────────── */
        .form-fields {
            display: flex;
            flex-direction: column;
            gap: 1.1rem;
            margin-bottom: 1.5rem;
        }

        .fg {
            display: flex;
            flex-direction: column;
            gap: .32rem;
        }

        .fg label {
            font-size: .75rem;
            font-weight: 600;
            color: var(--muted);
            letter-spacing: .04em;
            text-transform: uppercase;
        }

        input[type="text"] {
            background: var(--surface2);
            border: 1px solid var(--border);
            color: var(--text);
            font-family: var(--font);
            font-size: .875rem;
            padding: .65rem .9rem;
            border-radius: 9px;
            outline: none;
            transition: border-color .18s, box-shadow .18s;
            width: 100%;
        }

        input[type="text"]:focus {
            border-color: var(--accent);
            box-shadow: 0 0 0 3px rgba(59, 130, 246, .14);
        }

        input[type="text"]::placeholder {
            color: #2d3d55;
        }

        /* ── BUTTONS ────────────────────────────────────────── */
        .btn-row {
            display: flex;
            gap: .75rem;
            align-items: center;
        }

        .btn {
            display: inline-flex;
            align-items: center;
            gap: .4rem;
            font-family: var(--font);
            font-size: .85rem;
            font-weight: 600;
            padding: .65rem 1.3rem;
            border: 1px solid transparent;
            border-radius: 9px;
            cursor: pointer;
            transition: all .16s ease;
            text-decoration: none;
        }

        .btn-primary {
            background: linear-gradient(135deg, var(--accent) 0%, var(--accent2) 100%);
            color: #fff;
            flex: 1;
            justify-content: center;
        }

        .btn-primary:hover {
            filter: brightness(1.12);
            transform: translateY(-1px);
        }

        .btn-ghost {
            background: transparent;
            color: var(--muted);
            border-color: var(--border);
        }

        .btn-ghost:hover {
            color: var(--text);
            border-color: var(--accent);
        }

        /* ── LINK ───────────────────────────────────────────── */
        .back-link {
            display: block;
            text-align: center;
            margin-top: 1.25rem;
            font-size: .8rem;
            color: var(--muted);
            text-decoration: none;
            transition: color .15s;
        }

        .back-link:hover {
            color: var(--accent);
        }
    </style>
</head>
<body>
<div class="container">

    <div class="hd">
        <div class="hd-icon">🎓</div>
        <div>
            <h1>Ajouter un étudiant</h1>
            <p>Remplir tous les champs obligatoires</p>
        </div>
    </div>

    <div class="card">
        <form action="ajouterEtudiant" method="post">
            <div class="form-fields">

                <div class="fg">
                    <label for="cin">CIN</label>
                    <input type="text" id="cin" name="cin"
                           placeholder="Ex : 12345678" required>
                </div>

                <div class="fg">
                    <label for="nom">Nom</label>
                    <input type="text" id="nom" name="nom"
                           placeholder="Nom de famille" required>
                </div>

                <div class="fg">
                    <label for="prenom">Prénom</label>
                    <input type="text" id="prenom" name="prenom"
                           placeholder="Prénom" required>
                </div>

                <div class="fg">
                    <label for="classe">Classe</label>
                    <input type="text" id="classe" name="classe"
                           placeholder="Ex : L3-INFO" required>
                </div>

            </div>

            <div class="btn-row">
                <a href="listeEtudiants" class="btn btn-ghost">← Retour</a>
                <button type="submit" class="btn btn-primary">✚ Ajouter</button>
            </div>
        </form>
    </div>

    <a href="listeEtudiants" class="back-link">Voir la liste des étudiants →</a>

</div>
</body>
</html>
