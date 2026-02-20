<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Exercice JSTL - Affichage</title>
</head>
<body>
    <%-- Déclarer une variable JSP --%>
    <%
        String nom = "Safaa";
        request.setAttribute("nom", nom); // On met la variable dans l'objet request
    %>

    <h1>Bonjour !</h1>
    <p>Votre nom est : <c:out value="${nom}" /></p>
</body>
</html>