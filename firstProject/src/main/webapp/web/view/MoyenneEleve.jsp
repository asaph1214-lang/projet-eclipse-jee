<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="web.model.ObjectsListes" %>
<%@ page import="web.model.Eleve" %>

<style>
    .titre-section {
        font-size: 1.1rem;
        font-style: italic;
        font-weight: bold;
        color: #111;
        margin-bottom: 24px;
    }

    .carte-formulaire {
        background-color: #e6e6e6;
        border: 2px solid #6b7280;
        border-radius: 30px;
        padding: 24px 28px;
        width: fit-content;
        max-width: 100%;
        margin: 0 auto;
    }

    .champ {
        display: flex;
        flex-direction: column;
        gap: 4px;
        margin-bottom: 14px;
    }

    .champ label {
        font-weight: bold;
        font-size: 0.95rem;
        color: #111;
    }

    .champ input,
    .champ select {
        width: 280px;
        max-width: 100%;
        height: 32px;
        padding: 0 8px;
        font-size: 0.95rem;
        border: 1px solid #6b7280;
        border-radius: 2px;
        background-color: #ffffff;
    }

    .champ input:focus,
    .champ select:focus {
        outline: none;
        border-color: #2563eb;
    }

    .actions-form {
        margin-top: 18px;
        text-align: right;
    }

    .btn-calculer {
        padding: 8px 40px;
        font-size: 0.95rem;
        font-weight: 500;
        color: #111;
        background: linear-gradient(180deg, #d8e6f8 0%, #8eb8ee 100%);
        border: 1px solid #6b7280;
        border-radius: 5px;
        cursor: pointer;
    }

    .btn-calculer:hover {
        background: linear-gradient(180deg, #c9def7 0%, #78a9ea 100%);
    }

    .btn-calculer:active {
        background: linear-gradient(180deg, #8eb8ee 0%, #c9def7 100%);
    }

    .resultat-moyenne {
        margin-top: 18px;
        text-align: center;
        font-size: 1.1rem;
        font-weight: bold;
        color: #1a4d1a;
    }

    .message-erreur {
        color: #b91c1c;
        font-size: 0.95rem;
        margin-top: 12px;
        text-align: center;
        font-weight: bold;
    }
</style>

<h3 class="titre-section">Calcul de la moyenne d'un élève</h3>

<form class="carte-formulaire" method="post"
      action="${pageContext.request.contextPath}/ControllerEleve">

    <div class="champ">
        <label for="eleve">Nom</label>
        <select id="eleve" name="matricule">
            <option value="">Choisir un nom</option>
            <%
                if (ObjectsListes.elevesList != null) {
                    for (Eleve e : ObjectsListes.elevesList) {
            %>
                <option value="<%= e.getMatricule() %>">
                    <%= e.getNom() + " " + e.getPrenom() %>
                </option>
            <%
                    }
                }
            %>
        </select>
    </div>

    <div class="champ">
        <label for="noteJee">Note JEE</label>
        <input id="noteJee" type="number" step="0.01" min="0" max="20"
               name="noteJee" required
               value="<%= session.getAttribute("noteJee") != null ? session.getAttribute("noteJee") : "" %>" />
    </div>

    <div class="champ">
        <label for="noteIdm">Note IDM</label>
        <input id="noteIdm" type="number" step="0.01" min="0" max="20"
               name="noteIdm" required
               value="<%= session.getAttribute("noteIdm") != null ? session.getAttribute("noteIdm") : "" %>" />
    </div>

    <div class="actions-form">
        <button type="submit" name="btnCalcul" class="btn-calculer">Calculer</button>
    </div>

    <%
        Object moy = session.getAttribute("moyenne");
        if (moy != null) {
    %>
        <p class="resultat-moyenne">Moyenne : <%= moy %></p>
    <%
        }
    %>

    <%
        String errorMsg = (String) session.getAttribute("errorMsg");
        if (errorMsg != null && !errorMsg.isEmpty()) {
    %>
        <p class="message-erreur"><%= errorMsg %></p>
    <%
        }
    %>
</form>