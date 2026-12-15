import Std
namespace LiminalLinearAgent19

theorem squareNonneg (x : Rat) : 0 ≤ x*x := by
  rcases (show 0 ≤ x ∨ x ≤ 0 from Rat.le_total) with h | h
  · exact Rat.mul_nonneg h h
  · have h' : 0 ≤ -x := by grind
    have hh := Rat.mul_nonneg h' h'
    grind

theorem phiSubadd (x y : Rat) (hx : 1 ≤ x) (hy : 1 ≤ y) :
    (x - 1) + (y - 1) ≤ x * y - 1 := by
  have h : 0 ≤ (x - 1) * (y - 1) := Rat.mul_nonneg (by grind) (by grind)
  grind

theorem convexReciprocalNumerator (x s : Rat) (hx : 1 ≤ x) (hs : x ≤ s) :
    s ≤ x * (s + 1 - x) := by
  have h : 0 ≤ (x - 1) * (s - x) := Rat.mul_nonneg (by grind) (by grind)
  grind

theorem mixBad (x : Rat) : -(4/5 : Rat)*x*x + 2*x - 1 ≤ 1/4 := by
  have h := squareNonneg (4*x-5)
  grind

theorem mixGood9 (x : Rat) : -(43/60 : Rat)*x*x + 2*x - 13/12 ≤ 161/516 := by
  have h := squareNonneg (43*x-60)
  grind

theorem mixGood7 (x : Rat) : -(107/140 : Rat)*x*x + 2*x - 29/28 ≤ 817/2996 := by
  have h := squareNonneg (107*x-140)
  grind

theorem pureGood9 (M : Rat) (h : 1 ≤ M) :
    -(1/3 : Rat)*(M-1) + (1/5 : Rat)*M + (1/12 : Rat)*(M-1) ≤ 161/516 := by grind

theorem pureGood7 (M : Rat) (h : 1 ≤ M) :
    -(6/25 : Rat)*(M-1) + (1/5 : Rat)*M + (1/28 : Rat)*(M-1) ≤ 817/2996 := by grind

theorem goodThreshold9 (k : Rat) (h : 5 ≤ k) :
    k/2 + 2 ≤ (11*k+1)/12 := by grind

theorem goodThreshold7 (k : Rat) (h : 50 ≤ k) :
    k/3 + 2 ≤ (11*k+1)/28 := by grind

theorem finalPhi9 (k E : Rat) (hk : 5 ≤ k) :
    (11/10 : Rat)*(161/516*(11*k+1) + E/2) + 1/10 ≤ 4*k + 11/20*E := by grind

theorem finalBacklog7 (k : Rat) (hk : 50 ≤ k) :
    (275/19 : Rat)*((11/10)*(817/2996)*(11*k+1)+1/10) ≤ 48*k := by grind

theorem extraBacklog7 (E : Rat) (hE : 0 ≤ E) :
    (275/19 : Rat)*(33/40)*E ≤ 12*E := by grind

theorem squareBound9 (k z : Rat) (hk : 5 ≤ k) (hz : 0 ≤ z) :
    66*k*k + 10*(k+1)*z ≤ (17*k/2+z)*(17*k/2+z) := by
  have h1 := Rat.mul_nonneg (show 0 ≤ 7*k-10 by grind) hz
  have h2 := squareNonneg k
  have h3 := squareNonneg z
  grind

theorem squareBound7 (k z : Rat) (hk : 50 ≤ k) (hz : 0 ≤ z) :
    48*k*k + 12*(k+1)*z ≤ (139*k/20+z)*(139*k/20+z) := by
  have h1 := Rat.mul_nonneg (show 0 ≤ 19*k/10-12 by grind) hz
  have h2 := squareNonneg k
  have h3 := squareNonneg z
  grind

theorem rounding9 (k : Rat) (hk : 5 ≤ k) : 17*k/2+2 ≤ 9*k := by grind

theorem rounding7 (k : Rat) (hk : 50 ≤ k) : 139*k/20+2 ≤ 7*k := by grind

#print axioms squareNonneg
#print axioms phiSubadd
#print axioms convexReciprocalNumerator
#print axioms mixBad
#print axioms mixGood9
#print axioms mixGood7
#print axioms pureGood9
#print axioms pureGood7
#print axioms goodThreshold9
#print axioms goodThreshold7
#print axioms finalPhi9
#print axioms finalBacklog7
#print axioms extraBacklog7
#print axioms squareBound9
#print axioms squareBound7
#print axioms rounding9
#print axioms rounding7
end LiminalLinearAgent19
