package web.model;

public class User {
	private String _nom;
	private String _prenom;
	private String _garde;
	private String _email;
	private String _motPasse;
	private String _rmotPasse;
	
	public User(String nom, String prenom, String garde, String email, String motPasse, String rmotPasse) {
		_nom = nom;
		_prenom = prenom;
		_garde = garde;
		_email = email;
		_motPasse = motPasse;
		_rmotPasse = rmotPasse;
	}
	// nom
	public String getNom() {
		return _nom;
	}
	public void setNom(String nom) {
		_nom = nom;
	}
	
	// prenom
	public String getPrenom() {
		return _prenom;
	}
	public void setPrenom(String prenom) {
		_prenom = prenom;
	}
	public void setEmail(String email) {
		_email = email;
	}
	
	public void setMotPasse(String motPasse) {
		_motPasse = motPasse;
	}
	
	public void setRmotPasse(String rmotPasse) {
		_rmotPasse = rmotPasse;
	}
	
	// garde
	public String getGrade() {
		return _garde;
	}
	public void setGrade(String garde) {
		_garde = garde;
	}
	
	// email
	public String getEmail() {
		return _email;
	}
	
	public String getMotPasse() {
		return _motPasse;
	}

}



















