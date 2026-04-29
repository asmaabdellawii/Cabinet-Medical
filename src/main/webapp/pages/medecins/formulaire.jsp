<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>${empty medecin ? 'Ajouter' : 'Modifier'} Médecin - Cabinet Médical</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<jsp:include page="/pages/shared/navbar.jsp"/>
<div class="container">

    <div class="page-header">
        <h1>${empty medecin ? '➕ Ajouter un médecin' : '✏️ Modifier le médecin'}</h1>
        <a href="${pageContext.request.contextPath}/medecins/liste" class="btn btn-secondary">← Retour</a>
    </div>

    <div class="form-card">
        <c:set var="action" value="${empty medecin ? '/medecins/ajouter' : '/medecins/modifier'}"/>
        <form action="${pageContext.request.contextPath}${action}" method="post">
            <c:if test="${not empty medecin}">
                <input type="hidden" name="id" value="${medecin.id}">
            </c:if>

            <div class="form-row">
                <div class="form-group">
                    <label for="nom">Nom *</label>
                    <input type="text" id="nom" name="nom" required value="${medecin.nom}" placeholder="Ex: Martin">
                </div>
                <div class="form-group">
                    <label for="prenom">Prénom *</label>
                    <input type="text" id="prenom" name="prenom" required value="${medecin.prenom}" placeholder="Ex: Sophie">
                </div>
            </div>

            <div class="form-group">
                <label for="specialite">Spécialité *</label>
                <select id="specialite" name="specialite" required>
                    <option value="">-- Choisir une spécialité --</option>
                    <c:set var="specs" value="Généraliste,Cardiologue,Dermatologue,Gynécologue,Neurologue,Ophtalmologue,Orthopédiste,ORL,Pédiatre,Pneumologue,Psychiatre,Radiologue,Rhumatologue,Urologue"/>
                    <c:forTokens items="${specs}" delims="," var="s">
                        <option value="${s}" ${medecin.specialite == s ? 'selected' : ''}>${s}</option>
                    </c:forTokens>
                </select>
            </div>

            <div class="form-group">
                <label for="email">Email *</label>
                <input type="email" id="email" name="email" required value="${medecin.email}" placeholder="dr.martin@cabinet.fr">
            </div>

            <div class="form-actions">
                <button type="submit" class="btn btn-primary">
                    ${empty medecin ? '➕ Ajouter' : '💾 Enregistrer'}
                </button>
                <a href="${pageContext.request.contextPath}/medecins/liste" class="btn btn-secondary">Annuler</a>
            </div>
        </form>
    </div>
</div>
<jsp:include page="/pages/shared/footer.jsp"/>
</body>
</html>
