<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="web.model.ObjectsListes" %>
<%@ page import="web.model.User" %>

<style>
    .titre-section {
        font-size: 1.1rem;
        font-style: italic;
        font-weight: bold;
        color: #111;
        margin-bottom: 24px;
    }

    .table-wrapper {
        display: flex;
        justify-content: center;
    }

    .table-users {
        border-collapse: collapse;
        min-width: 600px;
        background-color: #ffffff;
        border-radius: 6px;
        overflow: hidden;
        box-shadow: 0 2px 6px rgba(0,0,0,0.15);
        font-size: 0.95rem;
    }

    .table-users thead th {
        background: linear-gradient(to bottom, #c5d86d, #a8bf4a);
        color: #1a1a1a;
        font-weight: bold;
        padding: 12px 16px;
        text-align: center;
        border: 1px solid #97ac3e;
    }

    .table-users tbody td {
        padding: 10px 16px;
        text-align: center;
        border: 1px solid #cfcfcf;
        color: #222;
    }

    .table-users tbody tr:nth-child(even) {
        background-color: #f3f5e6;
    }

    .table-users tbody tr:hover {
        background-color: #e6efc2;
    }

    .btn-modifier,
    .btn-supprimer {
        display: inline-block;
        padding: 5px 14px;
        font-size: 0.85rem;
        font-weight: bold;
        text-decoration: none;
        border-radius: 4px;
        cursor: pointer;
        border: 1px solid #555;
    }

    .btn-modifier {
        background: linear-gradient(180deg, #9ec5ff 0%, #5a8de0 100%);
        color: #0b1e3a;
        margin-right: 6px;
    }

    .btn-modifier:hover {
        background: linear-gradient(180deg, #8ab8fb 0%, #4a7dd0 100%);
    }

    .btn-supprimer {
        background: linear-gradient(180deg, #ff6b6b 0%, #d62828 100%);
        color: #ffffff;
    }

    .btn-supprimer:hover {
        background: linear-gradient(180deg, #ff5252 0%, #b71c1c 100%);
    }

    .message-vide {
        text-align: center;
        font-style: italic;
        color: #555;
        margin-top: 20px;
    }
</style>

<h3 class="titre-section">Liste des utilisateurs</h3>

<div class="table-wrapper">
    <table class="table-users">
        <thead>
            <tr>
                <th>Nom</th>
                <th>Prénom</th>
                <th>Grade</th>
                <th>Email</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
        <%
            if (ObjectsListes.userList == null || ObjectsListes.userList.isEmpty()) {
        %>
            <tr>
                <td colspan="5" class="message-vide">Aucun utilisateur enregistré pour le moment.</td>
            </tr>
        <%
            } else {
                for (User u : ObjectsListes.userList) {
        %>
            <tr>
                <td><%= u.getNom() %></td>
                <td><%= u.getPrenom() %></td>
                <td><%= u.getGrade() %></td>
                <td><%= u.getEmail() %></td>
                <td>
                    <a class="btn-modifier"
                       href="${pageContext.request.contextPath}/controllerUser?action=edit&email=<%= u.getEmail() %>">Modifier</a>
                    <a class="btn-supprimer"
                       href="${pageContext.request.contextPath}/controllerUser?action=delete&email=<%= u.getEmail() %>"
                       onclick="return confirm('Supprimer cet utilisateur ?');">Supprimer</a>
                </td>
            </tr>
        <%
                }
            }
        %>
        </tbody>
    </table>
</div>