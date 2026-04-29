<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Nouveau Rendez-vous - Cabinet Médical</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<jsp:include page="/pages/shared/navbar.jsp"/>
<div class="container">

    <div class="page-header">
        <h1>➕ Nouveau Rendez-vous</h1>
        <a href="${pageContext.request.contextPath}/rendezvous/liste" class="btn btn-secondary">← Retour</a>
    </div>

    <div class="form-card">
        <form action="${pageContext.request.contextPath}/rendezvous/creer" method="post">

            <div class="form-group">
                <label for="patientId">Patient *</label>
                <select id="patientId" name="patientId" required>
                    <option value="">-- Sélectionner un patient --</option>
                    <c:forEach var="p" items="${patients}">
                        <option value="${p.id}">${p.prenom} ${p.nom} (${p.email})</option>
                    </c:forEach>
                </select>
            </div>

            <div class="form-group">
                <label for="medecinId">Médecin *</label>
                <select id="medecinId" name="medecinId" required>
                    <option value="">-- Sélectionner un médecin --</option>
                    <c:forEach var="m" items="${medecins}">
                        <option value="${m.id}">Dr. ${m.prenom} ${m.nom} — ${m.specialite}</option>
                    </c:forEach>
                </select>
            </div>

            <div class="form-group">
                <label for="dateRendezVous">Date et heure *</label>
                <input type="datetime-local" id="dateRendezVous" name="dateRendezVous" required>
            </div>

            <div class="form-group">
                <label for="motif">Motif de consultation</label>
                <textarea id="motif" name="motif" placeholder="Décrivez brièvement le motif…"></textarea>
            </div>

            <div class="form-actions">
                <button type="submit" class="btn btn-success">✅ Créer le rendez-vous</button>
                <a href="${pageContext.request.contextPath}/rendezvous/liste" class="btn btn-secondary">Annuler</a>
            </div>
        </form>
    </div>

    <div class="alert alert-warning" style="margin-top:1.5rem;">
        💡 <strong>Info :</strong> Une notification RMI sera automatiquement envoyée au patient si celui-ci est connecté à l'application cliente.
    </div>
</div>
<jsp:include page="/pages/shared/footer.jsp"/>
</body>
</html>
