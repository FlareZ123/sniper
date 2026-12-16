import Std

/- Arithmetic core for the disjoint monochromatic quota diameter proof.
   These lemmas use only Nat arithmetic; Hall's theorem and literal token
   routing/permutation sorting remain in the analytic manuscript. -/

theorem charge_eq_zero_or_one (r x q : Nat)
    (hx : x < r) (hq : q ≤ r-x) : q-(r-1-x) ≤ 1 := by omega

theorem charge_positive_iff_all_noncolor (r x q : Nat)
    (hx : x < r) (hq : q ≤ r-x) :
    0 < q-(r-1-x) ↔ q = r-x := by omega

theorem two_color_capacity (r b x y : Nat)
    (hr : 2 ≤ r) (hb : b ≤ r) (hxy : x+y ≤ r-b) :
    b ≤ (r-1-x)+(r-1-y) := by omega

theorem two_disjoint_charges_complement (r x y : Nat)
    (hx : x < r) (hy : y < r) (hxy : x+y ≤ r)
    (hdisj : (r-x)+(r-y) ≤ r) : x+y=r := by omega

theorem three_disjoint_charges_impossible (r x y z : Nat)
    (hr : 0 < r) (hx : x < r) (hy : y < r) (hz : z < r)
    (hxyz : x+y+z ≤ r) (hdisj : (r-x)+(r-y)+(r-z) ≤ r) : False := by omega

theorem one_charge_all_outgoing (d a cap : Nat)
    (ha : a ≤ d) (hdef : cap < a) (hq : d-cap=1) : a=d ∧ a-cap=1 := by omega

theorem fully_wrong_needs_two_charges (r a cap : Nat)
    (ha : a < r) (hdef : cap < a) : 2 ≤ r-cap := by omega

theorem equality_forces_large_class (r a cap : Nat)
    (ha : a < r) (hdef : cap < a) (hq : r-cap=2) : a=r-1 ∧ a-cap=1 := by omega

theorem two_complementary_block_sizes (r x y : Nat)
    (hr : 3 ≤ r) (hx : x=1 ∨ x=r-1) (hy : y=1 ∨ y=r-1)
    (hs : x+y=r) : (x=1 ∧ y=r-1) ∨ (x=r-1 ∧ y=1) := by omega

theorem spare_helper_has_unrequested_noncolor (r x q : Nat)
    (hx : x < r) (hspare : q < r-1-x) : 2 ≤ r-x-q := by omega

#print axioms charge_eq_zero_or_one
#print axioms charge_positive_iff_all_noncolor
#print axioms two_color_capacity
#print axioms two_disjoint_charges_complement
#print axioms three_disjoint_charges_impossible
#print axioms one_charge_all_outgoing
#print axioms fully_wrong_needs_two_charges
#print axioms equality_forces_large_class
#print axioms two_complementary_block_sizes
#print axioms spare_helper_has_unrequested_noncolor
