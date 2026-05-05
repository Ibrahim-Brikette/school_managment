<%--
  Created by IntelliJ IDEA.
  User: ibrah
  Date: 4/9/2026
  Time: 5:20 PM
  To change this template use File | Settings | File Templates.
--%>
<%--<%@ page contentType="text/html;charset=UTF-8" %>--%>
<%--<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>--%>
<%--<!DOCTYPE html>--%>
<%--<html>--%>
<%--<head>--%>
<%--    <meta charset="UTF-8">--%>
<%--    <title>Liste des étudiants</title>--%>
<%--</head>--%>
<%--<body>--%>
<%--<h2>Liste des étudiants</h2>--%>
<%--<table border="1">--%>
<%--    <tr>--%>
<%--        <th>CIN</th>--%>
<%--        <th>Nom</th>--%>
<%--        <th>Prénom</th>--%>
<%--        <th>Classe</th>--%>
<%--    </tr>--%>
<%--    <c:forEach var="e" items="${etudiants}">--%>
<%--        <tr>--%>
<%--            <td>${e.cin}</td>--%>
<%--            <td>${e.nom}</td>--%>
<%--            <td>${e.prenom}</td>--%>
<%--            <td>${e.classe}</td>--%>
<%--        </tr>--%>
<%--    </c:forEach>--%>
<%--</table>--%>
<%--</body>--%>
<%--</html>--%>


<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestion des Étudiants</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link href="https://fonts.googleapis.com/css2?family=Sora:wght@300;400;500;600;700&family=JetBrains+Mono:wght@400;500&display=swap"
          rel="stylesheet">
    <style>
        /* ── RESET & ROOT ─────────────────────────────────────── */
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
            --danger: #ef4444;
            --text: #e2e8f0;
            --muted: #6b7fa0;
            --font: 'Sora', sans-serif;
            --mono: 'JetBrains Mono', monospace;
            --r: 10px;
        }

        body {
            font-family: var(--font);
            background: var(--bg);
            color: var(--text);
            min-height: 100vh;
            background-image: radial-gradient(ellipse 70% 45% at 15% -5%, rgba(59, 130, 246, .13) 0%, transparent 60%),
            radial-gradient(ellipse 55% 40% at 85% 105%, rgba(99, 102, 241, .10) 0%, transparent 60%);
        }

        /* ── LAYOUT ───────────────────────────────────────────── */
        .page {
            max-width: 1060px;
            margin: 0 auto;
            padding: 2.5rem 1.25rem 5rem;
        }

        /* ── HEADER ───────────────────────────────────────────── */
        .hd {
            display: flex;
            align-items: center;
            gap: 1rem;
            margin-bottom: 2.5rem;
        }

        .hd-icon {
            width: 46px;
            height: 46px;
            border-radius: 12px;
            flex-shrink: 0;
            background: linear-gradient(135deg, var(--accent), var(--accent2));
            display: grid;
            place-items: center;
            font-size: 1.5rem;
        }

        .hd h1 {
            font-size: 1.55rem;
            font-weight: 700;
            letter-spacing: -.03em;
        }

        .hd p {
            font-size: .78rem;
            color: var(--muted);
            margin-top: 3px;
        }

        /* ── CARD ─────────────────────────────────────────────── */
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

        /* ── FORM ELEMENTS ────────────────────────────────────── */
        .fg {
            display: flex;
            flex-direction: column;
            gap: .3rem;
        }

        .fg label {
            font-size: .76rem;
            font-weight: 500;
            color: var(--muted);
        }

        input[type="text"] {
            background: var(--surface2);
            border: 1px solid var(--border);
            color: var(--text);
            font-family: var(--font);
            font-size: .855rem;
            padding: .58rem .85rem;
            border-radius: 8px;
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

        input[readonly] {
            opacity: .55;
            cursor: not-allowed;
        }

        /* ── GRIDS ────────────────────────────────────────────── */
        .grid4 {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: .75rem;
        }

        .grid2 {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: .75rem;
        }

        @media (max-width: 700px) {
            .grid4 {
                grid-template-columns: 1fr 1fr;
            }

            .grid2 {
                grid-template-columns: 1fr;
            }
        }

        @media (max-width: 420px) {
            .grid4 {
                grid-template-columns: 1fr;
            }
        }

        /* ── BUTTONS ──────────────────────────────────────────── */
        .btn {
            display: inline-flex;
            align-items: center;
            gap: .38rem;
            font-family: var(--font);
            font-size: .82rem;
            font-weight: 600;
            padding: .56rem 1.1rem;
            border: 1px solid transparent;
            border-radius: 8px;
            cursor: pointer;
            transition: all .16s ease;
            white-space: nowrap;
            text-decoration: none;
        }

        .btn-primary {
            background: linear-gradient(135deg, var(--accent) 0%, var(--accent2) 100%);
            color: #fff;
            border-color: transparent;
        }

        .btn-primary:hover {
            filter: brightness(1.12);
            transform: translateY(-1px);
        }

        .btn-edit {
            background: rgba(16, 185, 129, .1);
            color: #6ee7b7;
            border-color: rgba(16, 185, 129, .25);
        }

        .btn-edit:hover {
            background: rgba(16, 185, 129, .2);
        }

        .btn-del {
            background: rgba(239, 68, 68, .1);
            color: #fca5a5;
            border-color: rgba(239, 68, 68, .22);
        }

        .btn-del:hover {
            background: rgba(239, 68, 68, .2);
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

        .btn-sm {
            padding: .34rem .7rem;
            font-size: .76rem;
        }

        /* ── FORM-ROW (add form) ──────────────────────────────── */
        .add-row {
            display: flex;
            align-items: flex-end;
            gap: .75rem;
            flex-wrap: wrap;
        }

        .add-row .grid4 {
            flex: 1;
            min-width: 0;
        }

        /* ── SEARCH ROW ───────────────────────────────────────── */
        .search-row {
            display: flex;
            align-items: flex-end;
            gap: .75rem;
            flex-wrap: wrap;
        }

        .search-row .fg {
            flex: 1;
            min-width: 160px;
        }

        .sep {
            font-size: .72rem;
            color: var(--muted);
            padding-bottom: .6rem;
        }

        /* ── ALERTS ───────────────────────────────────────────── */
        .alert {
            display: flex;
            align-items: center;
            gap: .65rem;
            padding: .8rem 1.1rem;
            border-radius: var(--r);
            font-size: .855rem;
            border: 1px solid;
            margin-bottom: 1.1rem;
            animation: fadeDown .3s ease;
        }

        .alert-ok {
            background: rgba(16, 185, 129, .08);
            border-color: rgba(16, 185, 129, .28);
            color: #6ee7b7;
        }

        .alert-err {
            background: rgba(239, 68, 68, .08);
            border-color: rgba(239, 68, 68, .28);
            color: #fca5a5;
        }

        @keyframes fadeDown {
            from {
                opacity: 0;
                transform: translateY(-6px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* ── TABLE ────────────────────────────────────────────── */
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

        .badge-cin {
            font-family: var(--mono);
            font-size: .76rem;
            background: var(--surface2);
            border: 1px solid var(--border);
            color: var(--accent);
            padding: .18rem .5rem;
            border-radius: 5px;
            display: inline-block;
        }

        .badge-cls {
            font-size: .73rem;
            font-weight: 600;
            background: rgba(99, 102, 241, .12);
            color: #a5b4fc;
            border: 1px solid rgba(99, 102, 241, .22);
            padding: .18rem .55rem;
            border-radius: 20px;
            display: inline-block;
        }

        .actions {
            display: flex;
            gap: .45rem;
            justify-content: flex-end;
        }

        .counter {
            font-family: var(--mono);
            font-size: .7rem;
            background: rgba(59, 130, 246, .13);
            color: var(--accent);
            border: 1px solid rgba(59, 130, 246, .22);
            padding: .12rem .5rem;
            border-radius: 20px;
            margin-left: .5rem;
            vertical-align: middle;
        }

        /* ── EMPTY ────────────────────────────────────────────── */
        .empty {
            text-align: center;
            padding: 3rem 1rem;
            color: var(--muted);
        }

        .empty .ico {
            font-size: 2.2rem;
            margin-bottom: .6rem;
        }

        /* ── MODAL ────────────────────────────────────────────── */
        .overlay {
            display: none;
            position: fixed;
            inset: 0;
            background: rgba(0, 0, 0, .65);
            backdrop-filter: blur(5px);
            z-index: 200;
            align-items: center;
            justify-content: center;
        }

        .overlay.on {
            display: flex;
        }

        .modal {
            background: var(--surface);
            border: 1px solid var(--border);
            border-radius: 16px;
            padding: 1.8rem;
            width: min(460px, 92vw);
            animation: popIn .22s ease;
        }

        @keyframes popIn {
            from {
                opacity: 0;
                transform: scale(.93);
            }
            to {
                opacity: 1;
                transform: scale(1);
            }
        }

        .modal-hd {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 1.4rem;
        }

        .modal-hd h3 {
            font-size: 1rem;
            font-weight: 600;
        }

        .modal-x {
            background: none;
            border: none;
            color: var(--muted);
            cursor: pointer;
            font-size: 1.15rem;
            border-radius: 6px;
            padding: .18rem .35rem;
            transition: color .14s;
        }

        .modal-x:hover {
            color: var(--text);
        }

        .modal-ft {
            display: flex;
            justify-content: flex-end;
            gap: .65rem;
            margin-top: 1.4rem;
        }

        /* confirm modal */
        #dlgDel .modal {
            max-width: 340px;
            text-align: center;
        }

        #dlgDel .modal-ft {
            justify-content: center;
        }

        #dlgDel p {
            color: var(--muted);
            font-size: .88rem;
            margin: .4rem 0 1.3rem;
        }
    </style>
</head>
<body>
<div class="page">

    <!-- HEADER -->
    <div class="hd">
        <div class="hd-icon">🎓</div>
        <div>
            <h1>Gestion des Étudiants</h1>
            <p>Administration académique</p>
        </div>
    </div>

    <!-- ALERTS -->
    <c:if test="${not empty param.success}">
        <div class="alert alert-ok">✅ <span>${param.success}</span></div>
    </c:if>
    <c:if test="${not empty param.error}">
        <div class="alert alert-err">⚠️ <span>${param.error}</span></div>
    </c:if>

    <!-- ── AJOUTER ──────────────────────────────────────────── -->
    <div class="card">
        <div class="card-label">➕ Ajouter un étudiant</div>
        <form action="ajouterEtudiant" method="post">
            <div class="add-row">
                <div class="grid4">
                    <div class="fg">
                        <label>CIN</label>
                        <input type="text" name="cin" placeholder="12345678"
                               value="${not empty param.openAjout ? param.cin : ''}" required>
                    </div>
                    <div class="fg">
                        <label>Nom</label>
                        <input type="text" name="nom" placeholder="Nom"
                               value="${not empty param.openAjout ? param.nom : ''}" required>
                    </div>
                    <div class="fg">
                        <label>Prénom</label>
                        <input type="text" name="prenom" placeholder="Prénom"
                               value="${not empty param.openAjout ? param.prenom : ''}" required>
                    </div>
                    <div class="fg">
                        <label>Classe</label>
                        <input type="text" name="classe" placeholder="L3-INFO"
                               value="${not empty param.openAjout ? param.classe : ''}" required>
                    </div>
                </div>
                <button type="submit" class="btn btn-primary">✚ Ajouter</button>
            </div>
        </form>
    </div>

    <!-- ── RECHERCHE ────────────────────────────────────────── -->
    <div class="card">
        <div class="card-label">🔍 Rechercher</div>
        <form action="rechercheEtudiant" method="get">
            <div class="search-row">
                <div class="fg">
                    <label>Par nom</label>
                    <input type="text" name="nom" placeholder="Recherche par nom…"
                           value="${searchNom}">
                </div>
                <div class="sep">ou</div>
                <div class="fg">
                    <label>Par classe</label>
                    <input type="text" name="classe" placeholder="Recherche par classe…"
                           value="${searchClasse}">
                </div>
                <button type="submit" class="btn btn-primary">Rechercher</button>
                <a href="listeEtudiants" class="btn btn-ghost">Réinitialiser</a>
            </div>
        </form>
    </div>

    <!-- ── LISTE ────────────────────────────────────────────── -->
    <div class="card">
        <div class="card-label">
            📋 Liste des étudiants
            <span class="counter">${fn:length(etudiants)}</span>
        </div>
        <div class="tbl-wrap">
            <c:choose>
                <c:when test="${empty etudiants}">
                    <div class="empty">
                        <div class="ico">🎒</div>
                        Aucun étudiant trouvé.
                    </div>
                </c:when>
                <c:otherwise>
                    <table>
                        <thead>
                        <tr>
                            <th>CIN</th>
                            <th>Nom</th>
                            <th>Prénom</th>
                            <th>Classe</th>
                            <th style="text-align:right">Actions</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:forEach var="e" items="${etudiants}">
                            <tr>
                                <td><span class="badge-cin">${e.cin}</span></td>
                                <td>${e.nom}</td>
                                <td>${e.prenom}</td>
                                <td><span class="badge-cls">${e.classe}</span></td>
                                <td>
                                    <div class="actions">
                                        <button class="btn btn-edit btn-sm"
                                                onclick="openEdit('${e.cin}','${e.nom}','${e.prenom}','${e.classe}')">
                                            ✏️ Modifier
                                        </button>
                                        <button class="btn btn-del btn-sm"
                                                onclick="openDel('${e.cin}','${e.nom} ${e.prenom}')">
                                            🗑 Supprimer
                                        </button>
                                    </div>
                                </td>
                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
                </c:otherwise>
            </c:choose>
        </div>
    </div>

</div><!-- /page -->

<!-- ── MODAL MODIFICATION ───────────────────────────────── -->
<div class="overlay" id="dlgEdit">
    <div class="modal">
        <div class="modal-hd">
            <h3>✏️ Modifier l'étudiant</h3>
            <button class="modal-x" onclick="close2('dlgEdit')">✕</button>
        </div>
        <form action="modifierEtudiant" method="post">
            <div class="fg" style="margin-bottom:.75rem">
                <label>CIN (non modifiable)</label>
                <input type="text" id="e-cin" name="cin" readonly>
            </div>
            <div class="grid2" style="margin-bottom:.75rem">
                <div class="fg">
                    <label>Nom</label>
                    <input type="text" id="e-nom" name="nom" required placeholder="Nom">
                </div>
                <div class="fg">
                    <label>Prénom</label>
                    <input type="text" id="e-prenom" name="prenom" required placeholder="Prénom">
                </div>
            </div>
            <div class="fg">
                <label>Classe</label>
                <input type="text" id="e-classe" name="classe" required placeholder="Classe">
            </div>
            <div class="modal-ft">
                <button type="button" class="btn btn-ghost" onclick="close2('dlgEdit')">Annuler</button>
                <button type="submit" class="btn btn-primary">💾 Enregistrer</button>
            </div>
        </form>
    </div>
</div>

<!-- ── MODAL SUPPRESSION ─────────────────────────────────── -->
<div class="overlay" id="dlgDel">
    <div class="modal">
        <div class="modal-hd">
            <h3>⚠️ Confirmer la suppression</h3>
            <button class="modal-x" onclick="close2('dlgDel')">✕</button>
        </div>
        <p id="del-msg">Voulez-vous vraiment supprimer cet étudiant ?</p>
        <form action="supprimerEtudiant" method="get">
            <input type="hidden" id="d-cin" name="cin">
            <div class="modal-ft">
                <button type="button" class="btn btn-ghost" onclick="close2('dlgDel')">Annuler</button>
                <button type="submit" class="btn btn-del">🗑 Supprimer</button>
            </div>
        </form>
    </div>
</div>

<script>
    function openEdit(cin, nom, prenom, classe) {
        document.getElementById('e-cin').value = cin;
        document.getElementById('e-nom').value = nom;
        document.getElementById('e-prenom').value = prenom;
        document.getElementById('e-classe').value = classe;
        document.getElementById('dlgEdit').classList.add('on');
    }

    function openDel(cin, fullName) {
        document.getElementById('d-cin').value = cin;
        document.getElementById('del-msg').textContent =
            'Supprimer "' + fullName + '" (CIN : ' + cin + ') ?';
        document.getElementById('dlgDel').classList.add('on');
    }

    function close2(id) {
        document.getElementById(id).classList.remove('on');
    }

    // Fermer en cliquant hors du modal
    document.querySelectorAll('.overlay').forEach(function (o) {
        o.addEventListener('click', function (e) {
            if (e.target === o) o.classList.remove('on');
        });
    });
    // Disparition automatique des alertes après 4s
    setTimeout(function () {
        document.querySelectorAll('.alert').forEach(function (a) {
            a.style.transition = 'opacity .4s';
            a.style.opacity = '0';
            setTimeout(function () {
                a.remove();
            }, 400);
        });
    }, 4000);
</script>
</body>
</html>
