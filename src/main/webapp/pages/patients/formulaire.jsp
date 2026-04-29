<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>${empty patient ? 'Ajouter' : 'Modifier'} Patient - Cabinet Médical</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<jsp:include page="/pages/shared/navbar.jsp"/>
<div class="container">

    <div class="page-header">
        <h1>${empty patient ? '➕ Ajouter un patient' : '✏️ Modifier le patient'}</h1>
        <a href="${pageContext.request.contextPath}/patients/liste" class="btn btn-secondary">← Retour</a>
    </div>

    <div class="form-card">
        <c:set var="action" value="${empty patient ? '/patients/ajouter' : '/patients/modifier'}"/>
        <form action="${pageContext.request.contextPath}${action}" method="post">
            <c:if test="${not empty patient}">
                <input type="hidden" name="id" value="${patient.id}">
            </c:if>

            <div class="form-row">
                <div class="form-group">
                    <label for="nom">Nom *</label>
                    <input type="text" id="nom" name="nom" required value="${patient.nom}" placeholder="Ex: Dupont">
                </div>
                <div class="form-group">
                    <label for="prenom">Prénom *</label>
                    <input type="text" id="prenom" name="prenom" required value="${patient.prenom}" placeholder="Ex: Jean">
                </div>
            </div>

            <div class="form-group">
                <label for="email">Email *</label>
                <input type="email" id="email" name="email" required value="${patient.email}" placeholder="jean.dupont@email.com">
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label for="telephone">Téléphone</label>
                    <input type="tel" id="telephone" name="telephone" value="${patient.telephone}" placeholder="0612345678">
                </div>
                <div class="form-group">
                    <label for="dateNaissance">Date de naissance</label>
                    <input type="date" id="dateNaissance" name="dateNaissance" value="${patient.dateNaissance}">
                </div>
            </div>

            <div class="form-actions">
                <button type="submit" class="btn btn-primary">
                    ${empty patient ? '➕ Ajouter' : '💾 Enregistrer'}
                </button>
                <a href="${pageContext.request.contextPath}/patients/liste" class="btn btn-secondary">Annuler</a>
            </div>
        </form>
    </div>
</div>
<jsp:include page="/pages/shared/footer.jsp"/>
</body>
</html>
