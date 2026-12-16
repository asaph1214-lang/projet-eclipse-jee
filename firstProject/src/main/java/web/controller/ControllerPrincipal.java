package web.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import jakarta.servlet.http.*;

/**
 * Servlet implementation class ControllerPrincipal
 */
@WebServlet("/")
public class ControllerPrincipal extends HttpServlet {
	private static final long serialVersionUID = 1L;
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String param = request.getParameter("param");
        String pathJspMenuHori;
        HttpSession session = request.getSession(true);

        if (param == null) {
            pathJspMenuHori = "MenuUser.jsp";
        } else {
            switch (param) {
                case "user":    pathJspMenuHori = "MenuUser.jsp"; break;
                case "eleve":   pathJspMenuHori = "MenuEleve.jsp"; break;
                case "prof":    pathJspMenuHori = "MenuProfs.jsp"; break;
                case "classe":  pathJspMenuHori = "MenuClasses.jsp"; break;
                case "matiere": pathJspMenuHori = "MenuMatieres.jsp"; break;
                default:        pathJspMenuHori = "MenuUser.jsp";
            }
        }

        session.setAttribute("menuHoriItem", pathJspMenuHori);
        session.setAttribute("contentItem", "");
        response.sendRedirect("web/view/principale.jsp");
    }
}
