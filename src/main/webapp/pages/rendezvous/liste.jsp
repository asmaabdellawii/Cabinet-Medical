<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>${titre} - Cabinet Médical</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<jsp:include page="/pages/shared/navbar.jsp"/>
<div class="container">

    <div class="page-header">
        <h1>📋 ${titre}</h1>
        <div style="display:flex;gap:.5rem;">
            <a href="${pageContext.request.contextPath}/rendezvous/jour" class="btn btn-primary">📅 Aujourd'hui</a>
            <a href="${pageContext.request.contextPath}/rendezvous/passes" class="btn btn-secondary">⏪ Passés</a>
            <a href="${pageContext.request.contextPath}/rendezvous/liste" class="btn btn-secondary">📋 Tous</a>
            <a href="${pageContext.request.contextPath}/rendezvous/nouveau" class="btn btn-success">➕ Nouveau</a>
        </div>
    </div>

    <div class="table-wrapper">
        <table>
            <thead>
                <tr>
                    <th>#</th><th>Patient</th><th>Médecin</th><th>Date & Heure</th><th>Motif</th><th>Statut</th><th>Actions</th>
                </tr>
            </thead>
            <tbody>
            <c:choose>
                <c:when test="${empty rendezvous}">
                    <tr><td colspan="7" class="empty-state">
                        <div class="empty-icon">📅</div>
                        <p>Aucun rendez-vous trouvé.</p>
                    </td></tr>
                </c:when>
                <c:otherwise>
                    <c:forEach var="r" items="${rendezvous}">
                    <tr>
                        <td>${r.id}</td>
                        <td>${r.patient.prenom} ${r.patient.nom}</td>
                        <td>Dr. ${r.medecin.prenom} ${r.medecin.nom}<br>
                            <small style="color:#718096;">${r.medecin.specialite}</small></td>
                        <td>${r.dateRendezVous}</td>
                        <td>${r.motif}</td>
                        <td>
                            <span class="badge badge-${r.statut.name().toLowerCase()}">${r.statut}</span>
                        </td>
                        <td>
                            <c:if test="${r.statut.name() == 'PLANIFIE'}">
                                <a href="${pageContext.request.contextPath}/rendezvous/modifier?id=${r.id}" class="btn btn-warning btn-sm">✏️</a>
                                <a href="${pageContext.request.contextPath}/rendezvous/annuler?id=${r.id}"
                                   class="btn btn-danger btn-sm"
                                   onclick="return confirm('Annuler ce rendez-vous ?')">✖</a>
                                <a href="${pageContext.request.contextPath}/rendezvous/terminer?id=${r.id}"
                                   class="btn btn-success btn-sm"
                                   onclick="return confirm('Marquer comme terminé ?')">✔</a>
                            </c:if>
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
