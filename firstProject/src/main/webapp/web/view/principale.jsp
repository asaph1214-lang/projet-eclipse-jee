<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
	String menuHori = (String) session.getAttribute("menuHoriItem");
	if (menuHori == null) menuHori = "MenuUser.jsp";
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Principale — Établissement</title>
    <style type="text/css">
	    	
	body {
	    background-color: #b5b5b5;
	    padding: 12px;
	    margin: 0;
	}
	
	.fenetre-app {
	    display: flex;
	    height: 600px;
	    background-color: #c8c8c8;
	    border: 2px solid #555555;
	}
	
	
	.menu-gauche {
	    width: 210px;
	    background-color: #d6d6d6;
	    border-right: 2px solid #888888;
	    display: flex;
	    flex-direction: column;
	}
	
	.elements-menu {
	    display: block;
	    padding: 18px 12px;
	    text-align: center;
	    text-decoration: none;
	    color: #111111;
	    font-weight: bold;
	    font-size: 15px;
	    border-bottom: 1px solid #7a7a7a;
	    background: linear-gradient(to bottom, #a9c68b, #6b9a52);
	}
	
	.elements-menu.actif{
		background: linear-gradient(to bottom, #9ab6dc, #5f82b5);
	}
	
	.zone-droite {
	    flex: 1;
	    padding: 18px 28px;
	    background-color: #bcbcbc;
	}
	
	.barre-actions {
	    display: flex;
	    justify-content: center;
	    gap: 90px;
	    margin-bottom: 16px;
	}
	
	.btn-action {
	    display: inline-block;
	    min-width: 190px;
	    padding: 10px 22px;
	    text-align: center;
	    text-decoration: none;
	    color: #111111;
	    font-weight: bold;
	    font-size: 15px;
	    background: #9eb2cc;
	    border: 1px solid #4a5b73;
	    border-radius: 6px;
	}
	
	
	
	.separateur-noir {
	    border: none;
	    height: 4px;
	    background-color: #000000;
	    margin-bottom: 24px;
	}

    </style>
</head>
<body>
    <div class="fenetre-app">
        
        <aside class="menu-gauche">
            <a href="${pageContext.request.contextPath}/ControllerPrincipal?param=user" class="elements-menu  <%= menuHori.equals("MenuUser.jsp") ? "actif" : "" %>">Utilisateurs</a>
            <a href="${pageContext.request.contextPath}/ControllerPrincipal?param=eleve" class="elements-menu  <%= menuHori.equals("MenuEleve.jsp") ? "actif" : "" %>">Eleves</a>
            <a href="${pageContext.request.contextPath}/ControllerPrincipal?param=prof" class="elements-menu <%= menuHori.equals("MenuProfs.jsp") ? "actif" : "" %>">Profs</a>
            <a href="${pageContext.request.contextPath}/ControllerPrincipal?param=classe" class="elements-menu <%= menuHori.equals("MenuClasses.jsp") ? "actif" : "" %>">Classes</a>
            <a href="${pageContext.request.contextPath}/ControllerPrincipal?param=matiere" class="elements-menu <%= menuHori.equals("MenuMatieres.jsp") ? "actif" : "" %>">Materieres</a>
        </aside>
 
        <main class="zone-droite">
            <header id="menu-horizontal">
                <jsp:include page="${sessionScope.menuHoriItem}" />
            </header>
            <hr class="separateur-noir">
            <section id="contenu">
                <%
                    String content = (String) session.getAttribute("contentItem");
                    if (content != null && !content.isEmpty()) {
                %>
                    <jsp:include page="<%= content %>" />
                <%
                    }
                %>
            </section>
  		</main>
    </div>
</body>
</html>