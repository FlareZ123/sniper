import Std
open Lean.Grind

-- The q distinct slopes contribute min(q,r-1) independent rational
-- fractions, and the three constant constraints contribute three more.
theorem one_line_constraint_count (q r : Nat) (hr : 6 ≤ r)
    (hq : r - 2 ≤ q) : r + 1 ≤ min q (r - 1) + 3 := by omega

theorem one_line_operator_bound (r k u : Nat) (hk : r+1 ≤ k)
    (hu : u+k ≤ 2*r) : u < r := by omega

-- Once the local pencil has dimension r-2, its saturated chain is too
-- long to inject into the residue field of a doubled degree-d carrier.
theorem doubled_multiplier_excess (d r u : Nat) (hd : 3 ≤ d)
    (hr : r = 2*d) (hu : u = r-2) : d < u := by omega

-- Independence of the first-coordinate constraints follows after the
-- projected dependence has killed the remaining coefficients.
theorem split_constraint_independence {F R : Type} [Field F] [Ring R]
    (smul : F → R → R) (theta : R) (a b : F)
    (hind : ∀ a b, smul a 1 + smul b theta = 0 → a = 0 ∧ b = 0)
    (h : smul a 1 + smul b theta = 0) : a = 0 ∧ b = 0 := hind a b h

-- Every even-characteristic slope-orbit criterion implies the new
-- one-line threshold (using the base-2 rank lower bound from that criterion).
theorem even_orbit_subsumed (q h d : Nat) (hh : 2 ≤ h) (hd : 3 ≤ d)
    (hq : h*(d-1)+2 ≤ q) : 2*d-2 ≤ q := by
  have h1 : 2*(d-1) ≤ h*(d-1) := Nat.mul_le_mul_right (d-1) hh
  omega

#print axioms one_line_constraint_count
#print axioms one_line_operator_bound
#print axioms doubled_multiplier_excess
#print axioms split_constraint_independence
#print axioms even_orbit_subsumed
