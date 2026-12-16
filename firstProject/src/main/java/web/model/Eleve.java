package web.model;

public class Eleve {
	private String _maticule;
	private String _nom;
	private String _prenom;
	private String _niveau;
	private String _filiere;
	
	public Eleve (String matricule, String nom, String prenom, String niveau, String filiere) {
		_nom = nom;
		_maticule = matricule;
		_prenom = prenom;
		_niveau = niveau;
		_filiere = filiere;
	}
	
	public void setMatricule(String maticule) {
		_maticule = maticule;
	}
	
	public String getMatricule() {
		return _maticule;
	}
	
	public void setNom(String nom) {
		_nom = nom;
	}
	public void setPrenom(String prenom) {
		_prenom = prenom;
	}
	public void setNiveau(String niveau) {
		_niveau = niveau;
	}
	public void setFiliere(String filiere) {
		_filiere = filiere;
	}
	
	public String getNom() { 
		return _nom;	
	}
	
	public String getPrenom() { 
		return _prenom;	
	}
	
	public String getNiveau() { 
		return _niveau;	
	}
	
	public String getFiliere() { 
		return _filiere;	
	}
}