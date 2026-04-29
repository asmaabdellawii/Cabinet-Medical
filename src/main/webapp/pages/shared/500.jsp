<%@ page contentType="text/html;charset=UTF-8" language="java" isErrorPage="true" %>
<!DOCTYPE html>
<html lang="fr">
<head><meta charset="UTF-8"><title>Erreur serveur</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css"></head>
<body>
<jsp:include page="/pages/shared/navbar.jsp"/>
<div class="container">
    <div class="empty-state" style="margin-top:4rem;">
        <div class="empty-icon">⚠️</div>
        <h2>500 – Erreur interne du serveur</h2>
        <p>Une erreur inattendue s'est produite.</p>
        <% if (exception != null) { %>
            <p style="color:red;font-size:.9rem;">Détail : <%= exception.getMessage() %></p>
        <% } %>
        <a href="${pageContext.request.contextPath}/" class="btn btn-primary" style="margin-top:1rem;">🏠 Accueil</a>
    </div>
</div>
</body></html>
