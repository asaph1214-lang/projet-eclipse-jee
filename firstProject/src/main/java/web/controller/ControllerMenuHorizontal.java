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

        if (request.getParameter("btnNewUser") != null) {
            pathContentJsp = "CreateUser.jsp";
        } else if (request.getParameter("btnListUsers") != null) {
            pathContentJsp = "ListeUsers.jsp";
        } else if (request.getParameter("btnNewEleve") != null) {
            pathContentJsp = "CreateEleve.jsp";
        } else if (request.getParameter("btnListEleves") != null) {
            pathContentJsp = "ListeEleves.jsp";
        } else if (request.getParameter("btnCalculMoy") != null) {
            pathContentJsp = "MoyenneEleve.jsp";
        } else {
            pathContentJsp = "CreateUser.jsp";
        }

        session.setAttribute("contentItem", pathContentJsp);
        response.sendRedirect("web/view/principale.jsp");
    }
}