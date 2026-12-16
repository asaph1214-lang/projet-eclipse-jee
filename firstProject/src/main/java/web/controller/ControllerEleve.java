package web.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import web.model.ObjectsListes;
import web.model.Eleve;

import java.io.IOException;
import java.util.List;

@WebServlet("/ControllerEleve")
public class ControllerEleve extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        HttpSession session = request.getSession(true);

        if ("list".equals(action) || action == null) {
            List<Eleve> eleves = ObjectsListes.elevesList;
            request.setAttribute("eleves", eleves);
            session.setAttribute("contentItem", "ListeEleves.jsp");
            response.sendRedirect("web/view/principale.jsp");

        } else if ("delete".equals(action)) {
            String matricule = request.getParameter("matricule");
            ObjectsListes.elevesList.removeIf(e -> e.getMatricule().equals(matricule));
            session.setAttribute("contentItem", "ListeEleves.jsp");
            response.sendRedirect("web/view/principale.jsp");

        } else if ("edit".equals(action)) {
            String matricule = request.getParameter("matricule");
            Eleve eleveToEdit = null;
            for (Eleve e : ObjectsListes.elevesList) {
                if (e.getMatricule().equals(matricule)) {
                    eleveToEdit = e;
                    break;
                }
            }
            session.setAttribute("eleveToEdit", eleveToEdit);
            session.setAttribute("contentItem", "UpdateEleve.jsp");
            response.sendRedirect("web/view/principale.jsp");
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(true);

        // --- Création d'un élève ---
        if (request.getParameter("btnCreate") != null) {
            String matricule = request.getParameter("matricule");
            String nom = request.getParameter("nom");
            String prenom = request.getParameter("prenom");
            String niveau = request.getParameter("niveau");
            String filiere = request.getParameter("filiere");

            boolean matriculeExiste = false;
            for (Eleve e : ObjectsListes.elevesList) {
                if (e.getMatricule().equals(matricule)) {
                    matriculeExiste = true;
                    break;
                }
            }

            if (matriculeExiste) {
                session.setAttribute("errorMsg", "Matricule déjà utilisé.");
                session.setAttribute("contentItem", "CreateEleve.jsp");
            } else {
                ObjectsListes.elevesList.add(new Eleve(matricule, nom, prenom, niveau, filiere));
                session.setAttribute("contentItem", "ListeEleves.jsp");
                session.setAttribute("errorMsg", "");
            }
            response.sendRedirect("web/view/principale.jsp");
        }

        // --- Mise à jour d'un élève ---
        if (request.getParameter("btnUpdate") != null) {
            Eleve eleveToEdit = (Eleve) session.getAttribute("eleveToEdit");

            if (eleveToEdit != null) {
                String matricule = request.getParameter("matricule");
                String nom = request.getParameter("nom");
                String prenom = request.getParameter("prenom");
                String niveau = request.getParameter("niveau");
                String filiere = request.getParameter("filiere");

                boolean matriculeExiste = false;
                for (Eleve e : ObjectsListes.elevesList) {
                    if (e != eleveToEdit && e.getMatricule().equals(matricule)) {
                        matriculeExiste = true;
                        break;
                    }
                }

                if (matriculeExiste) {
                    session.setAttribute("errorMsg", "Matricule déjà utilisé.");
                    session.setAttribute("contentItem", "UpdateEleve.jsp");
                } else {
                    eleveToEdit.setMatricule(matricule);
                    eleveToEdit.setNom(nom);
                    eleveToEdit.setPrenom(prenom);
                    eleveToEdit.setNiveau(niveau);
                    eleveToEdit.setFiliere(filiere);

                    session.removeAttribute("eleveToEdit");
                    session.setAttribute("errorMsg", "");
                    session.setAttribute("contentItem", "ListeEleves.jsp");
                }
            }
            response.sendRedirect("web/view/principale.jsp");
        }

        // --- Calcul de la moyenne ---
        if (request.getParameter("btnCalcul") != null) {
            try {
                float noteJee = Float.parseFloat(request.getParameter("noteJee"));
                float noteIdm = Float.parseFloat(request.getParameter("noteIdm"));

                metier.IMetierMoyenne metier = new metier.MetierMoyenne();
                float moy = metier.CalculerMoyenne(noteJee, noteIdm);

                session.setAttribute("moyenne", moy);
                session.setAttribute("noteJee", noteJee);
                session.setAttribute("noteIdm", noteIdm);
                session.setAttribute("contentItem", "MoyenneEleve.jsp");
            } catch (NumberFormatException e) {
                session.setAttribute("errorMsg", "Veuillez saisir des notes valides.");
                session.setAttribute("contentItem", "MoyenneEleve.jsp");
            }
            response.sendRedirect("web/view/principale.jsp");
        }
    }
}