<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Cabinet Médical — Accueil</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<jsp:include page="/pages/shared/navbar.jsp"/>

<div class="hero">
    <div class="hero-icon">
        <svg width="28" height="28" viewBox="0 0 24 24" fill="none">
            <path d="M12 22C12 22 4 14 4 9a8 8 0 0116 0c0 5-8 13-8 13z"
                  stroke="#F5F0E8" stroke-width="1.5" fill="none"/>
            <path d="M10 9h4M12 7v4" stroke="#F5F0E8" stroke-width="1.5" stroke-linecap="round"/>
        </svg>
    </div>
    <h1>Cabinet Médical</h1>
    <p>Système de gestion intégré — JEE · EJB · JPA · RMI</p>
</div>

<div class="container">
    <div class="cards-grid">
        <a href="${pageContext.request.contextPath}/patients/liste" class="card card-green">
            <div class="card-icon">
                <svg width="36" height="36" viewBox="0 0 24 24" fill="none">
                    <circle cx="12" cy="8" r="4" stroke="#1B4332" stroke-width="1.4"/>
                    <path d="M4 20c0-4 3.6-7 8-7s8 3 8 7" stroke="#1B4332" stroke-width="1.4" stroke-linecap="round"/>
                </svg>
            </div>
            <h2>Patients</h2>
            <p>Gérer les dossiers patients</p>
        </a>
        <a href="${pageContext.request.contextPath}/medecins/liste" class="card card-teal">
            <div class="card-icon">
                <svg width="36" height="36" viewBox="0 0 24 24" fill="none">
                    <path d="M12 2v5M9.5 4.5h5" stroke="#40916C" stroke-width="1.4" stroke-linecap="round"/>
                    <rect x="4" y="7" width="16" height="14" rx="2" stroke="#40916C" stroke-width="1.4"/>
                    <path d="M9 12h6M9 15h4" stroke="#40916C" stroke-width="1.4" stroke-linecap="round"/>
                </svg>
            </div>
            <h2>Médecins</h2>
            <p>Gérer le corps médical</p>
        </a>
        <a href="${pageContext.request.contextPath}/rendezvous/jour" class="card card-orange">
            <div class="card-icon">
                <svg width="36" height="36" viewBox="0 0 24 24" fill="none">
                    <rect x="3" y="4" width="18" height="17" rx="2" stroke="#854F0B" stroke-width="1.4"/>
                    <path d="M3 9h18M8 2v4M16 2v4" stroke="#854F0B" stroke-width="1.4" stroke-linecap="round"/>
                    <path d="M7 13h4v4H7z" stroke="#854F0B" stroke-width="1.2"/>
                </svg>
            </div>
            <h2>RDV du jour</h2>
            <p>Agenda quotidien</p>
        </a>
        <a href="${pageContext.request.contextPath}/rendezvous/nouveau" class="card card-purple">
            <div class="card-icon">
                <svg width="36" height="36" viewBox="0 0 24 24" fill="none">
                    <circle cx="12" cy="12" r="9" stroke="#534AB7" stroke-width="1.4"/>
                    <path d="M12 8v8M8 12h8" stroke="#534AB7" stroke-width="1.4" stroke-linecap="round"/>
                </svg>
            </div>
            <h2>Nouveau RDV</h2>
            <p>Créer un rendez-vous</p>
        </a>
    </div>
</div>

<jsp:include page="/pages/shared/footer.jsp"/>
</body>
</html>
