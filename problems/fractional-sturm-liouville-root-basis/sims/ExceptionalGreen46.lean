import Std
set_option warningAsError true
namespace ExceptionalGreen46

-- All exponents in the Hilbert Schur test are strict.  The left kernel
-- has had its first algebraic term removed on the root-span hyperplane.
theorem exceptionalSchur (a gamma beta delta zeta : Rat)
    (ha : 0 < a) (_ha2 : a < 2)
    (hg : 1/2 < gamma) (hg2 : gamma < a+1/2)
    (hb : beta = gamma-a-1) (hd : delta = a-beta)
    (hz : zeta = gamma-beta) :
    zeta = a+1 ∧ beta < -1/2 ∧
    1/2 < delta ∧ delta-a-1 > -1/2 ∧ delta-2*a-1 < -1/2 ∧
    gamma-1 > -1/2 ∧ gamma-a-1 < -1/2 := by grind

-- Critical case: both left and right first algebraic remainders
-- have exactly the borderline exponent, whereas the next term is integrable
-- on each truncated interval with power strictly below -1/2.
theorem exceptionalCritical (a gamma beta delta : Rat)
    (ha : 0 < a) (hg : gamma = a+1/2)
    (hb : beta = gamma-a-1) (hd : delta = a-beta) :
    beta = -1/2 ∧ gamma = delta ∧ gamma-a-1 = -1/2 ∧
    gamma-2*a-1 < -1/2 := by grind

theorem secondCoefficientNotExceptional (a zeta : Rat)
    (ha : 0 < a) (hz : zeta ≤ a) : zeta-1-2*a < 0 := by grind

-- A finite selected set, represented by abstract positive band masses,
-- cannot stay above half-density once a later band is empty.
theorem weightedLateCrossing (mass sel : Nat → Rat)
    (hm : ∀ k, 0 < mass k)
    (hfinite : ∃ K, ∀ k, K ≤ k → sel k = 0)
    (k0 : Nat) (h0 : mass k0 ≤ 2*sel k0) :
    ∃ k, k0 ≤ k ∧ mass k ≤ 2*sel k ∧ 2*sel (k+1) < mass (k+1) := by
  by_cases hx : ∃ k, k0 ≤ k ∧ mass k ≤ 2*sel k ∧ 2*sel (k+1) < mass (k+1)
  · exact hx
  · exfalso
    have hs : ∀ k, k0 ≤ k → mass k ≤ 2*sel k → mass (k+1) ≤ 2*sel (k+1) := by
      intro k hk hyes
      by_cases h : mass (k+1) ≤ 2*sel (k+1)
      · exact h
      · exact False.elim (hx ⟨k,hk,hyes, by grind⟩)
    have hall : ∀ j, mass (k0+j) ≤ 2*sel (k0+j) := by
      intro j
      induction j with
      | zero => simpa using h0
      | succ j ih => exact hs (k0+j) (by omega) ih
    obtain ⟨K,hK⟩ := hfinite
    have h := hall K
    rw [hK (k0+K) (by omega)] at h
    have hp := hm (k0+K)
    grind

-- Within a band or across two bands, coefficients cancelling the full
-- positive common tail leave an uncancelled selected tail when densities differ.
theorem weightedCancellation (A B s t c : Rat)
    (hA : 0 < A) (_hB : 0 < B) (hc : c*B = A)
    (hs : 3*A ≤ 4*s) (ht : 4*t ≤ B) (hsel : c ≥ 0) :
    0 < s-c*t := by
  have h1 : c*(4*t) ≤ c*B := Rat.mul_le_mul_of_nonneg_left ht hsel
  have h2 : c*B = A := hc
  grind

#print axioms exceptionalSchur
#print axioms exceptionalCritical
#print axioms secondCoefficientNotExceptional
#print axioms weightedLateCrossing
#print axioms weightedCancellation
end ExceptionalGreen46
