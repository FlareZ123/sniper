import Lean

namespace WeightedPlanarLeaves23

-- A frequency derivative of a monomial xi^gamma |xi|^h can lower
-- its radial exponent by at most two.  An induction on k preserves
-- the bound h >= -2*k.
theorem radial_exponent_step (k h drop : Int)
    (hk : 0 <= k) (hh : -2*k <= h) (hd : drop <= 2) :
    -2*(k+1) <= h-drop := by omega

theorem clear_radial_exponent (k h a : Int)
    (hh : -2*k <= h) (ha : 2*k+2 <= a) : 2 <= h+a := by omega

-- A derivative of q^(-1/2-j) either differentiates the numerator or
-- raises j by one and the numerator degree by at most one.
theorem numerator_invariant (j r : Nat) (h : r <= j) :
    r-1 <= j ∧ r+1 <= j+1 := by omega

-- Twice the exponent after a numerator monomial z^l is expanded at
-- the affine pole and a Weyl derivative of order ell+1/2 is applied.
theorem half_order_clears_branch (j l ell : Nat) (h : l <= j) :
    2*(j+ell+1-l) = 2*j+2*ell+2-2*l ∧
    ell+1 <= j+ell+1-l := by omega

-- The central cube budget O(n log n) is O(n^(3/2)); adding an
-- artificial sqrt(n) degree is summable to n^d for all d >= 3.
theorem central_degree_budget (d : Nat) (hd : 3 <= d) :
    d+3 <= 2*d := by omega

-- Dimension reduction by a 2D radial foliation has Jacobian |r|^(d-2).
-- For integral q >= 1 this is the discrete counterpart of choosing k>=d-2.
theorem jacobian_integer_exponent (d k q : Nat)
    (hk : d-2 <= k) (hq : 1 <= q) : d-2 <= k*q := by
  have h := Nat.mul_le_mul_left k hq
  simp at h
  omega

end WeightedPlanarLeaves23

#print axioms WeightedPlanarLeaves23.radial_exponent_step
#print axioms WeightedPlanarLeaves23.clear_radial_exponent
#print axioms WeightedPlanarLeaves23.numerator_invariant
#print axioms WeightedPlanarLeaves23.half_order_clears_branch
#print axioms WeightedPlanarLeaves23.central_degree_budget
#print axioms WeightedPlanarLeaves23.jacobian_integer_exponent
