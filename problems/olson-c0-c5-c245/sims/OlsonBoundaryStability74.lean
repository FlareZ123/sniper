import Std

set_option warningAsError true
set_option linter.unusedVariables false

-- The prior triple-pair packing also tolerates one extra unit of lambda,
-- provided kappa is not the top boundary value.
theorem relaxed_packing (p kap lam k N M t u : Int)
    (hp : 5 ≤ p) (hkap : 0 ≤ kap) (hkl : kap ≤ lam)
    (hl : 2*lam ≤ p-1) (hc : 2*kap ≤ p-3) (hk : k = p-1-kap)
    (hN : 2*p-2-lam ≤ N) (hM : M ≤ k-2)
    (ht : t = max 0 (kap+1-p/3)) (hu : u = (k-3*t)/2) :
    0 ≤ t ∧ 0 ≤ u ∧ 3*t+2*u ≤ k ∧ kap+1 ≤ 3*t+u ∧
    (0 < t → 3*t ≤ N ∧ 2*t ≤ N-M ∧ t ≤ N-2*M) ∧
    2*u ≤ N-3*t ∧ u ≤ N-3*t-M := by omega

-- Boundary p=2k+1, kappa=lambda=k: one distinct quadruple pays six
-- excess units, and triples/pairs fill the remaining witness budget.
theorem boundary_quadruple_packing (k N M t u : Int)
    (hk : 4 ≤ k) (hN : 3*k ≤ N) (hM : M ≤ k-2)
    (ht : t = (k-4)/3) (hu : u = (k-4-3*t)/2) :
    0 ≤ t ∧ 0 ≤ u ∧ 4+3*t+2*u ≤ k ∧ k+1 ≤ 6+3*t+u ∧
    N-4 ≥ 3*t ∧ N-4-M ≥ 2*t ∧ N-4-2*M ≥ t ∧
    N-4-3*t ≥ 2*u ∧ N-4-3*t-M ≥ u := by omega

theorem strict_majority_except_small_kappa (k kap r0 eta : Int)
    (hk : 2 ≤ k) (hkap : 0 ≤ kap ∧ kap ≤ k)
    (hr : r0 = 2*k-1-kap) (he : eta = k-kap)
    (hbig : kap ≥ 2) : 2*(r0-eta) > r0 := by omega

theorem smallest_tied_remainder (k r s : Int)
    (hk : 2 ≤ k) (hr : r ≥ k-1) (hmin : 2*r ≤ 2*k-1)
    (hs : s = 2*k-1-r) (hcap : s ≤ k) :
    r = k-1 ∧ s = k ∧ (2*k+1+r)-s = 2*k := by omega

theorem two_tied_remainders (k r1 r2 s : Int)
    (hk : 2 ≤ k) (h1 : r1 ≥ k-1) (h2 : r2 ≥ k-1)
    (hs : 0 ≤ s) (h : r1+r2+s = 2*k-2) :
    r1 = k-1 ∧ r2 = k-1 ∧ s = 0 := by omega

theorem tied_one_exception_filler (p s pure : Int)
    (hp : 5 ≤ p) (hs : 1 ≤ s) (h : pure ≥ p+s-1) :
    pure-s ≥ p-1 := by omega

theorem unit_difference_impossible (n a eps1 eps2 j : Int)
    (hn : n ≥ 25) (ha : a = 1 ∨ a = -1)
    (h1 : eps1 = 1 ∨ eps1 = -1) (h2 : eps2 = 1 ∨ eps2 = -1)
    (h : a = eps2-eps1+n*j) (hz : -n < n*j ∧ n*j < n) : False := by
  have hz0 : n*j = 0 := by
    by_cases hj : j = 0
    · simp [hj]
    · have hpos : 0 < n := by omega
      by_cases hjp : 0 < j
      · have hm := Int.mul_le_mul_of_nonneg_left (show 1 ≤ j by omega) (show 0 ≤ n by omega)
        simp at hm
        omega
      · have hm := Int.mul_le_mul_of_nonneg_left (show j ≤ -1 by omega) (show 0 ≤ n by omega)
        simp at hm
        omega
  omega

theorem p5_two_high_fibers (j a : Int)
    (hj : -2 ≤ j ∧ j ≤ 2 ∧ j ≠ 0)
    (ha : a = -1 ∨ a = 1) (h : 1 = j+a) : j = 2 ∧ a = -1 := by omega

theorem longer_pure_weight_fills (p q kap B : Int)
    (hp : p = 2*kap+1) (hk : kap ≥ 2)
    (hB : B ≥ p*q+kap-1+(kap+1)) : B ≥ p*(q+1)-1 := by
  have hpq : p*(q+1) = p*q+p := by simp [Int.mul_add]
  omega

theorem stronger_boundary_margins (p d E : Int)
    (hp : p ≥ 5) (hd : 1 ≤ d ∧ 2*d ≤ p+1)
    (hE : E = p*p-3*p+1+d) :
    2*(p*p)-6*p+8 > 2*E-2*p+1+d ∧
    2*(p*p-2*p+2) > 2*E+2-2*p+d ∧
    p*p-2*p+2 ≥ E+1 ∧ 2*(d-1) < p := by omega

theorem boundary_unit_budget (p d cap cost deletion mixed pure : Int)
    (hp : p ≥ 5) (hd : 1 ≤ d ∧ 2*d ≤ p+1)
    (hcap : cap ≥ 2*p-2) (hcost : cost ≤ d-1)
    (hn : 0 ≤ deletion ∧ 0 ≤ mixed ∧ 0 ≤ pure)
    (hs : deletion+mixed+pure ≤ cost) :
    cap-deletion-mixed-2*pure ≥ p-1 ∧
    cap-deletion-mixed-2*pure ≥ d-1 := by omega

#print axioms relaxed_packing
#print axioms boundary_quadruple_packing
#print axioms strict_majority_except_small_kappa
#print axioms smallest_tied_remainder
#print axioms two_tied_remainders
#print axioms tied_one_exception_filler
#print axioms unit_difference_impossible
#print axioms p5_two_high_fibers
#print axioms longer_pure_weight_fills
#print axioms stronger_boundary_margins
#print axioms boundary_unit_budget
