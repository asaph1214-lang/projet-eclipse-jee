package web.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import web.model.ObjectsListes;
import web.model.User;

import java.io.IOException;
import java.util.List;

/**
 * Servlet implementation class controllerUser
 */
@WebServlet("/controllerUser")
public class controllerUser extends HttpServlet {
	private static final long serialVersionUID = 1L;
	
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public controllerUser() {
        super();
        // TODO Auto-generated constructor stub
    }

    /* Recuperer la liste des utilisateur */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		String action = request.getParameter("action");
		HttpSession session = request.getSession(true);
		
		if ("list".equals(action) || action == null) {
		    
		    List<User> users = ObjectsListes.userList;
		
		    
		    request.setAttribute("users", users);
		
		    session.setAttribute("contentItem", "ListeUsers.jsp");
		
		    
		    response.sendRedirect("web/view/principale.jsp");
		
		} else if ("delete".equals(action)) {
            String email = request.getParameter("email");
            ObjectsListes.userList.removeIf(u -> u.getEmail().equals(email));
            session.setAttribute("contentItem", "ListeUsers.jsp");
            response.sendRedirect("web/view/principale.jsp");

        } else if ("edit".equals(action)) {
            String email = request.getParameter("email");
            User userToEdit = null;
            for (User u : ObjectsListes.userList) {
                if (u.getEmail().equals(email)) {
                    userToEdit = u;
                    break;
                }
            }
            session.setAttribute("userToEdit", userToEdit);
            session.setAttribute("contentItem", "UpdateUser.jsp");
            response.sendRedirect("web/view/principale.jsp");
        }
	}
	
	/* Ajouter un utilisateur*/
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		HttpSession session = request.getSession(true);

        if (request.getParameter("btnCreate") != null ) {
            String nom = request.getParameter("nom");
            String prenom = request.getParameter("prenom");
            String grade = request.getParameter("grade");
            String email = request.getParameter("email");
            String mp = request.getParameter("motPasse");
            String rmp = request.getParameter("rmotPasse");
            

            if (!mp.equals(rmp)) {
                session.setAttribute("errorMsg", "Les mots de passe ne correspondent pas.");
                session.setAttribute("contentItem", "CreateUser.jsp");
            } else {
            	boolean emailExiste = false;
            	for (User u : ObjectsListes.userList) {
                    if (u.getEmail().equals(email)) {
                    	emailExiste = true;
                        break;
                    }
                }
            	if(emailExiste) {
            		session.setAttribute("errorMsg", "email deja utilisée");
                    session.setAttribute("contentItem", "CreateUser.jsp");
            	} else {
            		ObjectsListes.userList.add(new User(nom, prenom, grade, email, mp, rmp));
	                session.setAttribute("contentItem", "ListeUsers.jsp");
	                session.setAttribute("errorMsg", "");
            	}
                
            }
            response.sendRedirect("web/view/principale.jsp");
        } 
        
        if (request.getParameter("btnUpdate") != null) {
        	User userToEdit = (User) session.getAttribute("userToEdit");
        	
        	String nom = request.getParameter("nom");
            String prenom = request.getParameter("prenom");
            String grade = request.getParameter("grade");
            String email = request.getParameter("email");
            String mp = request.getParameter("motPasse");
            String rmp = request.getParameter("rmotPasse");
            
            if (!mp.equals(rmp)) {
                session.setAttribute("errorMsg", "Les mots de passe ne correspondent pas.");
                session.setAttribute("contentItem", "CreateUser.jsp");
            } else {
                userToEdit.setNom(nom);
                userToEdit.setPrenom(prenom);
                userToEdit.setGrade(grade);	
                userToEdit.setEmail(email);
                userToEdit.setMotPasse(mp);
                userToEdit.setRmotPasse(rmp);

                session.removeAttribute("userToEdit");
                session.setAttribute("errorMsg", "");
                session.setAttribute("contentItem", "ListeUsers.jsp");
                
            }
            response.sendRedirect("web/view/principale.jsp");
        	
        }
	}

}
