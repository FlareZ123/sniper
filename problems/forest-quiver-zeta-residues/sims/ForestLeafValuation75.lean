import Std

/-! Scalar arithmetic used in the isolated-leaf ramification argument.
The cyclotomic, order-cone and graph arguments are analytic in the manuscript. -/

namespace ForestLeafValuation75

/-- The good-component count after paying for high-outdegree vertices. -/
theorem component_count (g g0 g1 s q c : Int)
    (h : g ≤ 2*g0 + g1 + s - (c-2)*q) :
    g - 1 ≤ 2*(g0+g1-q) + s + (4-c)*q - g1 - 1 := by
  simp only [Int.sub_mul] at h ⊢
  omega

/-- A low-outdegree budget paying all high-block savings leaves strict mass. -/
theorem paid_savings (rg good total saving penalty : Int)
    (hbudget : rg ≤ good + saving - penalty)
    (hpaid : saving ≤ penalty) (hgood : good < total) : rg < total := by
  omega

/-- If the remaining zero blocks carry the saving, the same strict bound holds. -/
theorem zero_pays_savings (rg good zero total saving penalty : Int)
    (hbudget : rg ≤ good + saving - penalty)
    (hpenalty : 0 ≤ penalty) (htotal : good + zero ≤ total)
    (hzero : saving < zero) : rg < total := by
  omega

/-- Integer strict mass budget gives the uniform per-scale excess margin. -/
theorem strict_excess (r g u : Int) (h : r*g < u) :
    r*(g-1) ≤ u-r-1 := by
  simp only [Int.mul_sub, Int.mul_one]
  omega

/-- Half-count rounding for the three-leaf threshold. All quantities are
scaled integers: D is the common denominator, R=r*D, C=t. -/
theorem half_count (D R C N J S : Int)
    (hD : 0 < D) (hC : D < C) (hR : D ≤ R)
    (h2R : C ≤ 2*R) (hS : 0 ≤ S)
    (hMass : R*S + C*J < D+C*N) :
    2*J + S ≤ 2*N := by
  by_cases h : 2*J+S ≤ 2*N
  · exact h
  · exfalso
    let k := S / 2
    have hk : 0 ≤ k := by omega
    have hpar : S = 2*k ∨ S = 2*k+1 := by omega
    have hCpos : 0 ≤ C := by omega
    have hkcomp : C*k ≤ (2*R)*k := Int.mul_le_mul_of_nonneg_right h2R hk
    rw [Int.mul_assoc] at hkcomp
    -- Avoid relying on nonlinear arithmetic: use the two exact parity cases.
    rcases hpar with he | ho
    · have hJ : N-k+1 ≤ J := by omega
      have hCJ : C*(N-k+1) ≤ C*J := Int.mul_le_mul_of_nonneg_left hJ hCpos
      have he' : R*S = 2*(R*k) := by rw [he, Int.mul_comm 2 k, ← Int.mul_assoc, Int.mul_comm (R*k) 2]
      simp only [Int.mul_add, Int.mul_sub, Int.mul_one] at hCJ
      omega
    · have hJ : N-k ≤ J := by omega
      have hCJ : C*(N-k) ≤ C*J := Int.mul_le_mul_of_nonneg_left hJ hCpos
      have ho' : R*S = 2*(R*k)+R := by rw [ho, Int.mul_add, Int.mul_one, Int.mul_comm 2 k, ← Int.mul_assoc, Int.mul_comm (R*k) 2]
      simp only [Int.mul_sub] at hCJ
      omega

/-- The high-block correction for c=3 is zero when at most one such block exists. -/
theorem half_excess_one (g g0 g1 s q N : Int)
    (hq : q ≤ 1) (hg1 : 0 ≤ g1)
    (hcount : g ≤ 2*g0+g1+s-q)
    (hhalf : 2*(g0+g1-q)+s ≤ 2*N) :
    g-1 ≤ 2*N := by omega

/-- At most two high blocks costs just one extra count. -/
theorem half_excess_two (g g0 g1 s q N : Int)
    (hq : q ≤ 2) (hg1 : 0 ≤ g1)
    (hcount : g ≤ 2*g0+g1+s-q)
    (hhalf : 2*(g0+g1-q)+s ≤ 2*N) :
    g-1 ≤ 2*N+1 := by omega

/-- Exact integer residue order and lower bound on the prime exponent. -/
theorem integer_valuation_margin (r V u ell : Int)
    (hell : 1 < ell) (hr : 0 < r)
    (h : (r*V)*(ell-1) ≤ u*(ell-1)-r) :
    r*V+1 ≤ u := by
  by_cases hn : r*V+1 ≤ u
  · exact hn
  · exfalso
    have hle : u ≤ r*V := by omega
    have hp : 0 ≤ ell-1 := by omega
    have hm := Int.mul_le_mul_of_nonneg_right hle hp
    omega

#print axioms component_count
#print axioms paid_savings
#print axioms zero_pays_savings
#print axioms strict_excess
#print axioms half_count
#print axioms half_excess_one
#print axioms half_excess_two
#print axioms integer_valuation_margin

end ForestLeafValuation75
