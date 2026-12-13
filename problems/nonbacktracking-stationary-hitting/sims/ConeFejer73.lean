import Std

namespace ConeFejer73
private theorem sq_nonneg (x : Rat) : 0 <= x*x := by
  by_cases h : 0 <= x
  · exact Rat.mul_nonneg h h
  · have hn : 0 <= -x := by grind
    have hs := Rat.mul_nonneg hn hn
    grind

theorem reciprocal_tangent (P L : Rat) (hP : 0 < P) :
    2*L - L*L*P <= 1/P := by
  have h := sq_nonneg (1-L*P)
  have h' : (2*L-L*L*P)*P <= 1 := by grind
  have hne : P ≠ 0 := by grind
  have hi := Rat.mul_inv_cancel P hne
  have hi' : (1/P)*P = 1 := by grind
  apply Rat.le_of_mul_le_mul_right (c := P) _ hP
  rw [hi']
  exact h'

theorem quadratic_tangent (A Z M c g : Rat) (hZ : 0 <= Z) (hc : 0 <= c) :
    (A+Z*g/2)*(M-c*g) <= A*M+(Z*M/2-A*c)*g := by
  have h2 : (0 : Rat) <= 1/2 := by grind
  have h := Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg hZ hc) (sq_nonneg g)) h2
  grind
#print axioms reciprocal_tangent
#print axioms quadratic_tangent
end ConeFejer73
