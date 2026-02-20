<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Formulaire Utilisateur</title>
</head>
<body>
    <h1>Formulaire Utilisateur</h1>

    <!-- Instanciation du Bean -->
    <jsp:useBean id="user" class="beans.Utilisateur" scope="session" />

    <!-- Formulaire pour saisir les infos -->
    <form method="post" action="utilisateur.jsp">
        Nom : <input type="text" name="nom" value="${user.nom}" required /><br/>
        Prénom : <input type="text" name="prenom" value="${user.prenom}" required /><br/>
        Age : <input type="number" name="age" value="${user.age}" required /><br/>
        <input type="submit" value="Envoyer" />
    </form>

    <%-- Remplir le Bean avec les valeurs saisies --%>
    <c:if test="${not empty param.nom}">
        <jsp:setProperty name="user" property="nom" value="${param.nom}" />
        <jsp:setProperty name="user" property="prenom" value="${param.prenom}" />
        <jsp:setProperty name="user" property="age" value="${param.age}" />
    </c:if>

    <!-- Affichage des infos du Bean -->
    <h2>Informations saisies :</h2>
    <p>Nom : <c:out value="${user.nom}" /></p>
    <p>Prénom : <c:out value="${user.prenom}" /></p>
    <p>Age : <c:out value="${user.age}" /></p>
</body>
</html>