<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Exercice JSTL - Age</title>
</head>
<body>
    <h1>Vérification de l'âge</h1>

    <%-- Formulaire pour saisir l'âge --%>
    <form action="age.jsp" method="get">
        <label for="age">Entrez votre âge :</label>
        <input type="number" id="age" name="age" />
        <input type="submit" value="Envoyer" />
    </form>

    <%-- Récupérer l'âge depuis la requête --%>
    <c:set var="age" value="${param.age}" />

    <%-- Vérifier si l'âge existe --%>
    <c:if test="${not empty age}">
        <c:choose>
            <c:when test="${age >= 18}">
                <p>Vous êtes Majeur.</p>
            </c:when>
            <c:otherwise>
                <p>Vous êtes Mineur.</p>
            </c:otherwise>
        </c:choose>
    </c:if>
</body>
</html>