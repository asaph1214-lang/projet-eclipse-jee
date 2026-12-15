package web.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

/**
 * Servlet implementation class ControllerConnexion
 */
@WebServlet("/ControllerConnexion")
public class ControllerConnexion extends HttpServlet {
	private static final long serialVersionUID = 1L;

    /**
     * @see HttpServlet#HttpServlet()
     */
    public ControllerConnexion() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		//response.getWriter().append("Served at: ").append(request.getContextPath());
		response.setContentType("text/html");
		HttpSession hs = request.getSession(true);
		try {
			String email = request.getParameter("email");
			String motpasse = request.getParameter("password");
			String vrai_pass = new String("12");
			String vrai_mail = new String("asaph1214@gmail.com");
			if (motpasse.equals(vrai_pass)  & email.equals(vrai_mail) ) {
				hs.setAttribute("resultat", "Connexion succes ✅");
				request.getRequestDispatcher("web/view/principale.jsp").forward(request,response);
			} else {
				hs.setAttribute("resultat", "email ou mot de passe incorect ❌");
				request.getRequestDispatcher("web/view/Connexion.jsp").forward(request,response);
			}

		} catch (Exception e) {
			hs.setAttribute("resultat", e.getMessage());
			request.getRequestDispatcher("web/view/Connexion.jsp").forward(request,response);
		}
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
