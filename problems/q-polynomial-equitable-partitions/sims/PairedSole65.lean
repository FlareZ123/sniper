import Std

set_option warningAsError true

namespace PairedSole65

-- A scalar block at degree three has a repeated residue pair.
-- Comparing it to a first pair forces both low labels to coincide with xi.
theorem repeated_residue (p theta eta xi : Int)
    (h : (theta % p = xi % p ∧ eta % p = xi % p) ∨
         (eta % p = xi % p ∧ theta % p = xi % p)) :
    theta % p = eta % p ∧ eta % p = xi % p := by
  rcases h with h | h <;> omega

-- The two parallel p-toggle trace congruences transfer the q-variation
-- from the bad axis to the unchanged trace on the good-coordinate slab.
theorem trace_variation_transfer (p eta xi L : Int)
    (h0 : p ∣ eta + xi - L) (h1 : p ∣ 2*eta - L) :
    p ∣ xi - eta := by
  obtain ⟨a, ha⟩ := h0
  obtain ⟨b, hb⟩ := h1
  refine ⟨a-b, ?_⟩
  grind

-- The binary nonzero slices force the principal gap to be n.
theorem binary_slice_gap (n g c : Int) (_hn : 0 < n)
    (hg : 0 < g ∧ g < 2*n) (hc : 0 ≤ c ∧ c ≤ 2)
    (he : g = n*c) : g = n := by
  have hcases : c = 0 ∨ c = 1 ∨ c = 2 := by omega
  rcases hcases with h | h | h <;> simp [h] at he <;> omega

#print axioms repeated_residue
#print axioms trace_variation_transfer
#print axioms binary_slice_gap
end PairedSole65
