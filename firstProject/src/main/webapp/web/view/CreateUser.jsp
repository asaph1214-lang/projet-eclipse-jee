<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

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

    .grille-form {
        display: grid;
        grid-template-columns: repeat(2, 1fr);
        gap: 16px 28px;
    }

    .champ {
        display: flex;
        flex-direction: column;
        gap: 4px;
    }

    .champ label {
        font-weight: bold;
        font-size: 0.95rem;
        color: #111;
    }

    .champ input {
        width: 240px;
        max-width: 100%;
        height: 32px;
        padding: 0 8px;
        font-size: 0.95rem;
        border: 1px solid #6b7280;
        border-radius: 2px;
        background-color: #ffffff;
    }

    .champ input:focus {
        outline: none;
        border-color: #2563eb;
    }

    .actions-form {
        margin-top: 20px;
        text-align: right;
    }

    .btn-create {
        padding: 8px 40px;
        font-size: 0.95rem;
        font-weight: 500;
        color: #111;
        background: linear-gradient(180deg, #d8e6f8 0%, #8eb8ee 100%);
        border: 1px solid #6b7280;
        border-radius: 5px;
        cursor: pointer;
    }

    .btn-create:hover {
        background: linear-gradient(180deg, #c9def7 0%, #78a9ea 100%);
    }

    .btn-create:active {
        background: linear-gradient(180deg, #8eb8ee 0%, #c9def7 100%);
    }

    .message-erreur {
        color: #b91c1c;
        font-size: 0.95rem;
        margin-top: 12px;
        text-align: center;
        font-weight: bold;
    }
</style>

<h3 class="titre-section">Création d'un utilisateur</h3>

<form class="carte-formulaire" method="post"
      action="${pageContext.request.contextPath}/controllerUser">

    <div class="grille-form">

        <div class="champ">
            <label for="nom">Nom</label>
            <input id="nom" type="text" name="nom" required />
        </div>

        <div class="champ">
            <label for="email">Email</label>
            <input id="email" type="email" name="email" required />
        </div>

        <div class="champ">
            <label for="prenom">Prénom</label>
            <input id="prenom" type="text" name="prenom" required />
        </div>

        <div class="champ">
            <label for="motPasse">Mot de passe</label>
            <input id="motPasse" type="password" name="motPasse" required />
        </div>

        <div class="champ">
            <label for="grade">Grade</label>
            <input id="grade" type="text" name="grade" required />
        </div>

        <div class="champ">
            <label for="rmotPasse">Répéter MP</label>
            <input id="rmotPasse" type="password" name="rmotPasse" required />
        </div>

    </div>

    <div class="actions-form">
        <button type="submit" name="btnCreate" class="btn-create">Create</button>
    </div>

    <%
        String errorMsg = (String) session.getAttribute("errorMsg");
        if (errorMsg != null && !errorMsg.isEmpty()) {
    %>
        <p class="message-erreur"><%= errorMsg %></p>
    <%
        }
    %>
</form>