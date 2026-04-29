<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Patients - Cabinet Médical</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<jsp:include page="/pages/shared/navbar.jsp"/>
<div class="container">

    <div class="page-header">
        <h1>👤 Gestion des Patients</h1>
        <a href="${pageContext.request.contextPath}/patients/formulaire" class="btn btn-primary">➕ Ajouter un patient</a>
    </div>

    <!-- Barre de recherche -->
    <form class="search-bar" action="${pageContext.request.contextPath}/patients/rechercher" method="get">
        <input type="text" name="q" placeholder="Rechercher par nom ou email…" value="${query}">
        <button type="submit" class="btn btn-primary">🔍 Rechercher</button>
        <a href="${pageContext.request.contextPath}/patients/liste" class="btn btn-secondary">↺ Réinitialiser</a>
    </form>

    <!-- Tableau -->
    <div class="table-wrapper">
        <table>
            <thead>
                <tr>
                    <th>#</th><th>Nom complet</th><th>Email</th><th>Téléphone</th><th>Date naissance</th><th>Actions</th>
                </tr>
            </thead>
            <tbody>
            <c:choose>
                <c:when test="${empty patients}">
                    <tr><td colspan="6" class="empty-state">
                        <div class="empty-icon">👤</div>
                        <p>Aucun patient trouvé.</p>
                    </td></tr>
                </c:when>
                <c:otherwise>
                    <c:forEach var="p" items="${patients}">
                    <tr>
                        <td>${p.id}</td>
                        <td><strong>${p.prenom} ${p.nom}</strong></td>
                        <td>${p.email}</td>
                        <td>${p.telephone}</td>
                        <td>${p.dateNaissance}</td>
                        <td>
                            <a href="${pageContext.request.contextPath}/patients/modifier?id=${p.id}" class="btn btn-warning btn-sm">✏️ Modifier</a>
                            <a href="${pageContext.request.contextPath}/patients/supprimer?id=${p.id}"
                               class="btn btn-danger btn-sm"
                               onclick="return confirm('Supprimer ce patient ?')">🗑️ Supprimer</a>
                        </td>
                    </tr>
                    </c:forEach>
                </c:otherwise>
            </c:choose>
            </tbody>
        </table>
    </div>
</div>
<jsp:include page="/pages/shared/footer.jsp"/>
</body>
</html>
