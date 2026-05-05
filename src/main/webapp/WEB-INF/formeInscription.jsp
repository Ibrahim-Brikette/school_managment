<%--
  Created by IntelliJ IDEA.
  User: ibrah
  Date: 4/22/2026
  Time: 5:15 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Title</title>
</head>
<body>
<h2>Inscrire un étudiant</h2>
<c:if test="${not empty erreur}">
    <p style="color:red;">${erreur}</p>
</c:if>
<form action="inscrireEtudiant" method="post">
    Étudiant :
    <select name="cin">
        <c:forEach var="e" items="${etudiants}">
            <option value="${e.cin}">${e.cin} - ${e.nom} ${e.prenom}</option>
        </c:forEach>
    </select>
    <br><br>
    Module :
    <select name="idModule">
        <c:forEach var="m" items="${modules}">
            <option value="${m.id}">${m.code} - ${m.libelle}</option>
        </c:forEach>
    </select>
    <br><br>
    <button type="submit">Inscrire</button>
</form>
</body>
</html>
