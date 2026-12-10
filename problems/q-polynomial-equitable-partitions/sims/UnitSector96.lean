import Std

set_option warningAsError true

namespace UnitSector96

-- Integer marginal differences: each within-sheet zero-coordinate
-- count excludes the loop; a nonzero-coordinate count does not.
theorem diagonal_range (Q x0 x1 : Int)
    (h0 : 0 <= x0) (h1 : x0 <= Q - 1)
    (h2 : 0 <= x1) (h3 : x1 <= Q) :
    -Q <= x0 - x1 ∧ x0 - x1 <= Q - 1 := by omega

theorem contrast_range (Q v w : Int)
    (hv0 : -Q <= v) (hv1 : v <= Q - 1)
    (hw0 : -Q <= w) (hw1 : w <= Q - 1) :
    -(2 * Q - 1) <= v - w ∧ v - w <= 2 * Q - 1 := by omega

-- A nonzero integer multiple of an odd subgroup size times all
-- complementary primary factors cannot lie in the contrast interval.
theorem full_fusion_impossible (H Q delta : Nat)
    (hH : 3 <= H) (hQ : 1 <= Q) (hd : 0 < delta)
    (hdiv : H * Q ∣ delta) (hbound : delta <= 2 * Q - 1) : False := by
  have h3 : 3 * Q <= H * Q := Nat.mul_le_mul_right Q hH
  have hle : H * Q <= delta := Nat.le_of_dvd hd hdiv
  omega

-- Sum over all spatial cosets leaves one exceptional value at zero.
theorem coset_divisor (H regular other exceptional : Int)
    (h : regular = H * other + exceptional) :
    H ∣ regular - exceptional := by
  exact ⟨other, by omega⟩

-- Equitability: an additive within-sheet difference is canceled by
-- the corresponding outside-coset counts using regularity.
theorem cancellation (P O0 O1 c : Int)
    (hp : 0 < P) (h : P * (O0 - O1 + c) = 0) : O0 + c = O1 := by
  have hz : O0 - O1 + c = 0 := by
    rcases Int.mul_eq_zero.mp h with h0 | h1
    · omega
    · exact h1
  omega

theorem equal_cell_counts (O0 O1 A0 A1 T c : Int)
    (hO : O0 + c = O1) (hA : A0 - A1 = c) :
    O0 + A0 + T = O1 + A1 + T := by omega

-- If the principal residue equals eta, the trace congruence fixes
-- the other (contrast) residue.  Here all variables are residues
-- represented in any additive normalization with this exact identity.
theorem trace_cancel (k eta xi sigma : Int)
    (hk : k = eta) (ht : eta + xi = k + sigma) : xi = sigma := by omega

#print axioms diagonal_range
#print axioms contrast_range
#print axioms full_fusion_impossible
#print axioms coset_divisor
#print axioms cancellation
#print axioms equal_cell_counts
#print axioms trace_cancel
end UnitSector96
