package web.model;

public class MoyenneEl {
	private float _noteJee;
	private float _noteIdm;
	private float _moye;
	public MoyenneEl(float noteJee, float noteIdm, float moye) {
		_noteJee = noteJee;
		_noteIdm = noteIdm;
		_moye = moye;
	}
	
	// noteJee
	public float getNoteJee() {
		return _noteJee;
	}
	public void setNoteJee(float noteJee) {
		_noteJee = noteJee;
	}
	
	// noteIdm
	public float getNoteIdm() {
		return _noteIdm;
	}
	public void setNoteIdm(float noteIdm) {
		_noteIdm = noteIdm;
	}
	
	// moye
	public float getMoye() {
		return _moye;
	}
	public void setMoye(float moye) {
		_moye = moye;
	}

}




















