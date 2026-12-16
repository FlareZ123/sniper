import Std

/- Polynomial cores of the scalar identities in the cap-relay obstruction.
   Doubled latitude x = 2s avoids fractions. The real-analytic and spherical
   topology arguments in the accompanying paper are not formalized here. -/
namespace DomeRelayObstruction27

theorem translationChord (x : Int) :
  16 - 4*x*x - 4*(x+1)*(x+1) + x*x*(x+1)*(x+1) - (2-x*(x+1))*(2-x*(x+1)) =
  4*(x+2)*(1-x) := by grind

theorem translationFactor (x : Int) :
  (4-x*x)*(4-(x+1)*(x+1)) = (2-x)*(x+2)*(1-x)*(x+3) := by grind

theorem latitudeDenominator (x : Int) :
  4*(2-x)*(x+3) = 25-(2*x+1)*(2*x+1) := by grind

theorem screwHeight (u : Int) :
  u*(4*u-1) - (2*u-1)*(2*u-1) = 3*u-1 := by grind

-- The degree-two Fourier harmonics of the squared diagonal equation
-- cannot both vanish unless both first-harmonic coefficients vanish.
theorem squareHarmonic (a b : Int) (h1 : a*a = b*b) (h2 : a*b = 0) :
    a = 0 ∧ b = 0 := by
  have h : a = 0 ∨ b = 0 := by exact Int.mul_eq_zero.mp h2
  rcases h with ha | hb
  · subst a
    simp at h1
    exact ⟨rfl, (Int.mul_eq_zero.mp h1.symm).elim id id⟩
  · subst b
    simp at h1
    exact ⟨(Int.mul_eq_zero.mp h1).elim id id,rfl⟩

#print axioms translationChord
#print axioms translationFactor
#print axioms latitudeDenominator
#print axioms screwHeight
#print axioms squareHarmonic
end DomeRelayObstruction27
