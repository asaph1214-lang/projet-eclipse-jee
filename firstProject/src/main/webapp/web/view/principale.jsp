<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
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
	<main>
	    <div class="fenetre-app">
	        
		    <aside class="menu-gauche">
		            <a href="principale.jsp" class="elements-menu actif">Utilisateurs</a>
		            <a href="eleve.jsp" class="elements-menu">Eleves</a>
		            <a href="#" class="elements-menu">Profs</a>
		            <a href="#" class="elements-menu">Classes</a>
		            <a href="#" class="elements-menu">Materieres</a>
		    </aside>
		        
		 
		    <article class="zone-droite">
		    	<div class="barre-actions">
		                <a href="#" class="btn-action">Nouvel utilisateur</a>
		                <a href="#" class="btn-action">Voir la liste</a>
		        </div>
		        <hr class="separateur-noir">
		        <div class="contenu-module">
		       </div>
		  	</article>
		  	
		  	
		  	<div>
		  	</div>
		  	
	    </div>
    </main>
</body>
</html>
