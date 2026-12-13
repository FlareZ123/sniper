import Std
namespace Boundary123

theorem modulus_identity (l u v : Rat) :
  (1-l*u)^2+(l*v)^2-l^2*((1-u)^2+v^2) = (1-l)*(1+l-2*l*u) := by
  grind

theorem squared_modulus_lower (l u v : Rat) (hl0 : 0 ≤ l) (hl1 : l ≤ 1) (hu : u ≤ 1) :
  l^2*((1-u)^2+v^2) ≤ (1-l*u)^2+(l*v)^2 := by
  have h1 : 0 ≤ 1-l := by grind
  have h2 : l*u ≤ l := by
    have h := Rat.mul_le_mul_of_nonneg_left hu hl0
    simpa using h
  have h3 : 0 ≤ 1+l-2*l*u := by grind
  have h4 : 0 ≤ (1-l)*(1+l-2*l*u) := Rat.mul_nonneg h1 h3
  rw [←modulus_identity l u v] at h4
  grind
#print axioms modulus_identity
#print axioms squared_modulus_lower
end Boundary123
