import Std

set_option warningAsError true
set_option autoImplicit false
set_option maxHeartbeats 2000000

namespace ShortRelationStress53
open Lean.Grind Std

/-- Rank bounds for any stress support in a spanning t-vector family.
    Here q is the excess t minus the span rank. -/
theorem supportRank (L q j r : Int)
    (hL : L ≤ r) (hspan : j-q ≤ r) : L-q ≤ 2*r-j := by omega

/-- Comparing lower and upper dimensions of the stress incidence gives the
    additional codimension estimate. All geometric dimension bounds are
    hypotheses, not claimed to be formalized. -/
theorem stressBudget (ell q c L : Int)
    (hdim : 2*ell+q-2*c-1 ≤ 2*ell+q-L) : L ≤ 2*c+1 := by omega

/-- Integer rounding of the dimension inequality. -/
theorem stressFloor (L c : Nat) (h : L ≤ 2*c+1) : L/2 ≤ c := by omega

/-- If every possible extra direction imposes one codimension, the strict
    degree threshold h(t-1) is sufficient. -/
theorem fullCodimBudget (h ell q d : Int)
    (hh : 1 ≤ h) (he : 0 ≤ ell) (hq : 1 ≤ q)
    (hd : h*(ell+q-1) < d) : ell*(h+q-1) < d*q := by
  have hn : 0 ≤ (q-1)*((h-1)*ell+h*q) := by
    apply Int.mul_nonneg (by omega)
    apply Int.add_nonneg
    · exact Int.mul_nonneg (by omega) he
    · exact Int.mul_nonneg (by omega) (by omega)
  have heq : h*(ell+q-1)*q - ell*(h+q-1) = (q-1)*((h-1)*ell+h*q) := by grind
  have hpos : h*(ell+q-1)*q < d*q := Int.mul_lt_mul_of_pos_right hd (by omega)
  omega

/-- The sole deficient-codimension case for h=2, t=3a+2,
    L=ell=2a+1, q=a+1, c=a, at the smallest allowed degree. -/
theorem twoDimExceptional (a d : Int) (ha : 2 ≤ a) (hd : 6*a+3 ≤ d) :
    (2*a+1)*(a+2) < d*a := by
  have hn : 0 < 2*(2*a+1)*(a-1) := by
    exact Int.mul_pos (Int.mul_pos (by decide) (by omega)) (by omega)
  have heq : (6*a+3)*a - (2*a+1)*(a+2) = 2*(2*a+1)*(a-1) := by grind
  have hle : (6*a+3)*a ≤ d*a := Int.mul_le_mul_of_nonneg_right hd (by omega)
  omega

/-- In the h=1 case, even when the stress bound gives only ceil(k/2)
    additional codimensions, the degree threshold 2k+1 is enough. -/
theorem oneDimBudget (ell q k c d : Int)
    (he : 0 ≤ ell) (hq : 0 ≤ q) (hk : 1 ≤ k)
    (ht : ell+q ≤ 2*k) (hc : k ≤ 2*c) (hd : 2*k+1 ≤ d) :
    ell*q < d*c := by
  have hnon : 0 ≤ (ell-q)*(ell-q) := by
    simpa [Int.pow_succ] using Int.sq_nonneg (ell-q)
  have hsq : 0 ≤ (2*k-(ell+q))*(2*k+(ell+q)) :=
    Int.mul_nonneg (by omega) (by omega)
  have heq1 : (ell+q)*(ell+q) - 4*ell*q = (ell-q)*(ell-q) := by grind
  have heq2 : 4*k*k-(ell+q)*(ell+q) = (2*k-(ell+q))*(2*k+(ell+q)) := by grind
  have hle1 : k*k ≤ 2*k*c := by
    have := Int.mul_le_mul_of_nonneg_left hc (by omega : 0 ≤ k)
    grind
  have hp : (2*k)*c < d*c := Int.mul_lt_mul_of_pos_right (by omega) (by omega)
  have heq3 : 4*k*k = 4*(k*k) := by grind
  have heq4 : 4*ell*q = 4*(ell*q) := by grind
  omega

/-- Genus calculation for a smooth complete intersection of d quadrics
    in P^(d+1), after adjunction and the degree formula. -/
theorem curveGenusPositive (d degK : Nat) (hd : 3 ≤ d)
    (hdeg : degK = (d-2)*2^d) : 0 < degK := by
  have h1 : 0 < d-2 := by omega
  have h2 : 0 < 2^d := Nat.pow_pos (by decide)
  rw [hdeg]
  exact Nat.mul_pos h1 h2

#print axioms supportRank
#print axioms stressBudget
#print axioms stressFloor
#print axioms fullCodimBudget
#print axioms twoDimExceptional
#print axioms oneDimBudget
#print axioms curveGenusPositive
end ShortRelationStress53
