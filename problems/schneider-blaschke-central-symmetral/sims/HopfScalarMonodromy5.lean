import Std

namespace HopfScalarMonodromy5
open Lean.Grind

/- The exact elimination of the first three coefficients of a homogeneous
   Taylor polynomial for the two divided source equations.  The complex
   numbers mu and nu are treated as independent ring variables here. -/
theorem leadingElimination {R : Type u} [CommRing R]
    (n mu nu c0 c1 c2 : R) :
    (n*c0 + mu*c1 + 2*mu^2*c2)
      - mu^2*(2*c2 + nu*(n-1)^2*c1 + n*(n-1)*nu^2*c0)
      - (mu-mu^2*(n-1)^2*nu)*(c1+nu*n^2*c0)
    = n*(1-n*(mu*nu)+(n-1)*(n*(n-1)-1)*(mu*nu)^2)*c0 := by
  grind

theorem completedSquare {R : Type u} [CommRing R] (n r : R) :
    4*(1-n*r+(n-1)*(n*(n-1)-1)*r^2)
    = (2-n*r)^2+(n^2*(4*n-9)+4)*r^2 := by grind

theorem discriminantGap {R : Type u} [CommRing R] (n : R) :
    4*(n-1)*(n*(n-1)-1)-n^2 = n^2*(4*n-9)+4 := by grind

theorem degreeTwo {R : Type u} [CommRing R] (r : R) :
    1-2*r+(2-1)*(2*(2-1)-1)*r^2 = (1-r)^2 := by grind

-- The arithmetic sign step is unbounded, not a finite jet cutoff.
theorem degreeAtLeastThreeGap (n : Int) (hn : 3 ≤ n) :
    0 < n^2*(4*n-9)+4 := by
  have h : 0 ≤ 4*n-9 := by omega
  have hn2 : 0 ≤ n*n := Int.mul_nonneg (by omega) (by omega)
  have hh : 0 ≤ (n*n)*(4*n-9) := Int.mul_nonneg hn2 h
  have heq : n^2 = n*n := by grind
  rw [heq]
  omega

-- An eigenbranch multiplier c obeys c^2=chi_g*chi_h by cubic homogeneity.
-- At a fractional divisor, the nontrivial indicial multiplier obeys
-- c*chi_g^2=1.  Matched and unpaired cases therefore have odd order.
theorem matchedOrder {R : Type u} [CommRing R] (c chi : R)
    (h1 : c^2=chi^2) (h2 : c*chi^2=1) : c^3=1 := by
  calc
    c^3 = c*c^2 := by grind
    _ = c*chi^2 := by rw [h1]
    _ = 1 := h2

theorem unpairedOrder {R : Type u} [CommRing R] (c chi : R)
    (h1 : c^2=chi) (h2 : c*chi^2=1) : c^5=1 := by
  calc
    c^5 = c*(c^2)^2 := by grind
    _ = c*chi^2 := by rw [h1]
    _ = 1 := h2

theorem commonOddOrder {R : Type u} [CommRing R] (c : R)
    (hc : c^3=1 ∨ c^5=1) : c^15=1 := by
  rcases hc with h | h
  · calc
      c^15 = (c^3)^5 := by grind
      _ = 1 := by rw [h]; grind
  · calc
      c^15 = (c^5)^3 := by grind
      _ = 1 := by rw [h]; grind

theorem roundSign {R : Type u} [CommRing R] (c : R) (hc : c^15=1) :
    (-c)^15 = -(1:R) := by
  calc
    (-c)^15 = (-(c^15) : R) := by grind
    _ = -1 := by rw [hc]

end HopfScalarMonodromy5
#print axioms HopfScalarMonodromy5.leadingElimination
#print axioms HopfScalarMonodromy5.completedSquare
#print axioms HopfScalarMonodromy5.discriminantGap
#print axioms HopfScalarMonodromy5.degreeTwo
#print axioms HopfScalarMonodromy5.degreeAtLeastThreeGap
#print axioms HopfScalarMonodromy5.matchedOrder
#print axioms HopfScalarMonodromy5.unpairedOrder
#print axioms HopfScalarMonodromy5.commonOddOrder
#print axioms HopfScalarMonodromy5.roundSign
