<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Patients du médecin - Cabinet Médical</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<jsp:include page="/pages/shared/navbar.jsp"/>
<div class="container">
    <div class="page-header">
        <h1>👥 Patients de Dr. ${medecin.prenom} ${medecin.nom}
            <small style="font-size:.7em;color:#718096;">(${medecin.specialite})</small>
        </h1>
        <a href="${pageContext.request.contextPath}/medecins/liste" class="btn btn-secondary">← Retour</a>
    </div>

    <div class="table-wrapper">
        <table>
            <thead>
                <tr><th>#</th><th>Nom complet</th><th>Email</th><th>Téléphone</th></tr>
            </thead>
            <tbody>
            <c:choose>
                <c:when test="${empty patients}">
                    <tr><td colspan="4" class="empty-state">
                        <div class="empty-icon">👥</div>
                        <p>Aucun patient associé à ce médecin.</p>
                    </td></tr>
                </c:when>
                <c:otherwise>
                    <c:forEach var="p" items="${patients}">
                    <tr>
                        <td>${p.id}</td>
                        <td>${p.prenom} ${p.nom}</td>
                        <td>${p.email}</td>
                        <td>${p.telephone}</td>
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
