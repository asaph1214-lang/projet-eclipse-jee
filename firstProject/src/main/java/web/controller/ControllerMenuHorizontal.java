package web.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/ControllerMenuHorizontal")
public class ControllerMenuHorizontal extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String pathContentJsp;
        HttpSession session = request.getSession(true);

        // --- Module Utilisateurs ---
        if (request.getParameter("btnNewUser") != null) {
            pathContentJsp = "CreateUser.jsp";
        } else if (request.getParameter("btnListUsers") != null) {
            pathContentJsp = "ListeUsers.jsp";

        // --- Module Élèves ---
        } else if (request.getParameter("btnNewEleve") != null) {
            pathContentJsp = "CreateEleve.jsp";
        } else if (request.getParameter("btnListEleves") != null) {
            pathContentJsp = "ListeEleves.jsp";
        } else if (request.getParameter("btnCalculMoy") != null) {
            pathContentJsp = "MoyenneEleve.jsp";

        // --- Module Profs ---
        } else if (request.getParameter("btnNewProf") != null) {
            pathContentJsp = "CreateProf.jsp";
        } else if (request.getParameter("btnListProfs") != null) {
            pathContentJsp = "ListeProfs.jsp";

        // --- Module Classes ---
        } else if (request.getParameter("btnNewClasse") != null) {
            pathContentJsp = "CreateClasse.jsp";
        } else if (request.getParameter("btnListClasses") != null) {
            pathContentJsp = "ListeClasses.jsp";

        // --- Module Matières ---
        } else if (request.getParameter("btnNewMatiere") != null) {
            pathContentJsp = "CreateMatiere.jsp";
        } else if (request.getParameter("btnListMatieres") != null) {
            pathContentJsp = "ListeMatieres.jsp";

        // --- Par défaut ---
        } else {
            pathContentJsp = "CreateUser.jsp";
        }

        session.setAttribute("contentItem", pathContentJsp);
        response.sendRedirect("web/view/principale.jsp");
    }
}