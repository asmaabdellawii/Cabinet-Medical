<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<nav class="navbar">
    <a class="navbar-brand" href="${pageContext.request.contextPath}/">
        <div class="brand-logo">
            <svg width="20" height="20" viewBox="0 0 24 24" fill="none">
                <path d="M12 22C12 22 4 14 4 9a8 8 0 0116 0c0 5-8 13-8 13z"
                      stroke="#F5F0E8" stroke-width="1.5" fill="none"/>
                <path d="M10 9h4M12 7v4" stroke="#F5F0E8" stroke-width="1.5" stroke-linecap="round"/>
            </svg>
        </div>
        Cabinet Médical
    </a>
    <div class="nav-links">
        <a href="${pageContext.request.contextPath}/">Accueil</a>
        <a href="${pageContext.request.contextPath}/patients/liste">Patients</a>
        <a href="${pageContext.request.contextPath}/medecins/liste">Médecins</a>
        <a href="${pageContext.request.contextPath}/rendezvous/jour">RDV du jour</a>
        <a href="${pageContext.request.contextPath}/rendezvous/liste">Tous les RDV</a>
        <a href="${pageContext.request.contextPath}/rendezvous/nouveau">Nouveau RDV</a>
    </div>
</nav>

<%-- Messages flash --%>
<div class="container" style="padding-bottom:0; padding-top:.75rem;">
<%
    String successMsg = (String) session.getAttribute("successMsg");
    String errorMsg   = (String) session.getAttribute("errorMsg");
    if (successMsg != null) { session.removeAttribute("successMsg"); %>
    <div class="alert alert-success">✓ <%= successMsg %></div>
<% } %>
<% if (errorMsg != null) { session.removeAttribute("errorMsg"); %>
    <div class="alert alert-danger">✕ <%= errorMsg %></div>
<% } %>
</div>
