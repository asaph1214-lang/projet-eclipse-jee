package metier;

public class MetierMoyenne implements IMetierMoyenne {
	@Override
	public float CalculerMoyenne(float noteJee, float noteIdm) {
		float moy = (noteJee + noteIdm) / 2;
		return moy;
	}
}
