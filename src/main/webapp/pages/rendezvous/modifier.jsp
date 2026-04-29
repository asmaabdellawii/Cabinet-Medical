<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Modifier Rendez-vous - Cabinet Médical</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<jsp:include page="/pages/shared/navbar.jsp"/>
<div class="container">
    <div class="page-header">
        <h1>✏️ Modifier l'horaire du rendez-vous</h1>
        <a href="${pageContext.request.contextPath}/rendezvous/liste" class="btn btn-secondary">← Retour</a>
    </div>

    <div class="form-card">
        <div class="alert alert-warning">
            <strong>Patient :</strong> ${rdv.patient.prenom} ${rdv.patient.nom} &nbsp;|&nbsp;
            <strong>Médecin :</strong> Dr. ${rdv.medecin.prenom} ${rdv.medecin.nom} &nbsp;|&nbsp;
            <strong>Actuel :</strong> ${rdv.dateRendezVous}
        </div>

        <form action="${pageContext.request.contextPath}/rendezvous/modifier" method="post">
            <input type="hidden" name="id" value="${rdv.id}">

            <div class="form-group">
                <label for="dateRendezVous">Nouvelle date et heure *</label>
                <input type="datetime-local" id="dateRendezVous" name="dateRendezVous" required>
            </div>

            <div class="form-actions">
                <button type="submit" class="btn btn-warning">💾 Enregistrer le nouvel horaire</button>
                <a href="${pageContext.request.contextPath}/rendezvous/liste" class="btn btn-secondary">Annuler</a>
            </div>
        </form>

        <p style="margin-top:1rem;font-size:.88rem;color:#718096;">
            📡 Une notification RMI sera envoyée automatiquement au patient.
        </p>
    </div>
</div>
<jsp:include page="/pages/shared/footer.jsp"/>
</body>
</html>
