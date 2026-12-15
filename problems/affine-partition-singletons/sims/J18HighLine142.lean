import Lean

/-! Scalar end of the mass204 J18 equality case.  The geometric
missing-point and projection identities are stated in the manuscript. -/

theorem equality_boundary (d J S V A B R : Int)
    (hd0 : 0 <= d) (hd3 : d <= 3) (hJ : J <= 18)
    (hS : 0 <= S) (hB : 0 <= B) (hR : 0 <= R)
    (hlo : V = d*d + 11*d + 30 + S - J)
    (hhi : V = d*d + 15*d - B - R) :
    d = 3 ∧ J = 18 ∧ S = 0 ∧ B = 0 ∧ R = 0 := by
  omega

theorem high_atom_exact (a t : Int) (ha : 17 <= a)
    (ht : 1 <= t) (h : t = 18-a) : a = 17 ∧ t = 1 := by
  omega

theorem zero_direction_exists (n mass : Nat)
    (hmass : mass = 18) (h : 2*n <= mass) : n <= 9 ∧ 9 <= 18-n := by
  omega

theorem radial_gap_bounds (a r j l : Int)
    (ha : 13 <= a ∧ a <= 16) (hr : 3 <= r ∧ r <= 12)
    (hj : j = 17+r-a) (hsmall : 17+r <= a+11) (hl : 5+r <= l) :
    r < j ∧ j <= 11 ∧ j < l := by
  omega

#print axioms equality_boundary
#print axioms high_atom_exact
#print axioms zero_direction_exists
#print axioms radial_gap_bounds
