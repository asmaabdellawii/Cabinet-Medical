<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Médecins - Cabinet Médical</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<jsp:include page="/pages/shared/navbar.jsp"/>
<div class="container">

    <div class="page-header">
        <h1>🩺 Gestion des Médecins</h1>
        <a href="${pageContext.request.contextPath}/medecins/formulaire" class="btn btn-primary">➕ Ajouter un médecin</a>
    </div>

    <form class="search-bar" action="${pageContext.request.contextPath}/medecins/rechercher" method="get">
        <input type="text" name="specialite" placeholder="Rechercher par spécialité…" value="${query}">
        <button type="submit" class="btn btn-primary">🔍 Rechercher</button>
        <a href="${pageContext.request.contextPath}/medecins/liste" class="btn btn-secondary">↺ Réinitialiser</a>
    </form>

    <div class="table-wrapper">
        <table>
            <thead>
                <tr><th>#</th><th>Nom complet</th><th>Spécialité</th><th>Email</th><th>Actions</th></tr>
            </thead>
            <tbody>
            <c:choose>
                <c:when test="${empty medecins}">
                    <tr><td colspan="5" class="empty-state">
                        <div class="empty-icon">🩺</div>
                        <p>Aucun médecin trouvé.</p>
                    </td></tr>
                </c:when>
                <c:otherwise>
                    <c:forEach var="m" items="${medecins}">
                    <tr>
                        <td>${m.id}</td>
                        <td><strong>Dr. ${m.prenom} ${m.nom}</strong></td>
                        <td><span class="badge badge-planifie">${m.specialite}</span></td>
                        <td>${m.email}</td>
                        <td>
                            <a href="${pageContext.request.contextPath}/medecins/patients?id=${m.id}" class="btn btn-primary btn-sm">👥 Patients</a>
                            <a href="${pageContext.request.contextPath}/medecins/modifier?id=${m.id}" class="btn btn-warning btn-sm">✏️ Modifier</a>
                            <a href="${pageContext.request.contextPath}/medecins/supprimer?id=${m.id}"
                               class="btn btn-danger btn-sm"
                               onclick="return confirm('Supprimer ce médecin ?')">🗑️ Supprimer</a>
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
