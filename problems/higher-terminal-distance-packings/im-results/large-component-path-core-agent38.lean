import Std

set_option maxHeartbeats 5000000

/-- Three strict base labels and a fourth label whose three triples are
    degenerate with coherent paths must have the tripod-center profile.
    `cohA`, `cohB`, `cohC` encode that two labels on a single chosen
    shortest path have distance equal to the difference of their depths. -/
theorem clean_tripod_center (ab ac bc x y z : Int)
    (px : 0 < x) (py : 0 < y) (pz : 0 < z)
    (pab : 0 < ab) (pac : 0 < ac) (pbc : 0 < bc)
    (sab : ab < ac + bc) (sac : ac < ab + bc) (sbc : bc < ab + ac)
    (dab : ab = x+y ∨ ab = x-y ∨ ab = y-x)
    (dac : ac = x+z ∨ ac = x-z ∨ ac = z-x)
    (dbc : bc = y+z ∨ bc = y-z ∨ bc = z-y)
    (cohA : ab = x-y → ac = x-z → bc = y-z ∨ bc = z-y)
    (cohB : ab = y-x → bc = y-z → ac = x-z ∨ ac = z-x)
    (cohC : ac = z-x → bc = z-y → ab = x-y ∨ ab = y-x) :
    ab = x+y ∧ ac = x+z ∧ bc = y+z := by
  rcases dab with h1 | h1 | h1 <;>
    rcases dac with h2 | h2 | h2 <;>
    rcases dbc with h3 | h3 | h3
  all_goals first
    | omega
    | have h := cohA h1 h2; omega
    | have h := cohB h1 h3; omega
    | have h := cohC h2 h3; omega

/-- Two clean fourth labels have the same distance profile to a strict triple. -/
theorem tripod_center_unique (ab ac bc x y z x' y' z' : Int)
    (h1 : ab = x+y) (h2 : ac = x+z) (h3 : bc = y+z)
    (h4 : ab = x'+y') (h5 : ac = x'+z') (h6 : bc = y'+z') :
    x=x' ∧ y=y' ∧ z=z' := by omega

/-- No fifth positive-depth point can be added to a non-line metric
    having only degenerate triangles.  `u,v` are the complementary
    interior diameter coordinates; `x,y` are the distances from the
    fifth point to them. -/
theorem no_fifth_rectangle (D u v w x y : Int)
    (hu : 0 < u ∧ u < D) (hv : 0 < v ∧ v < D)
    (hw : 0 < w ∧ w < D) (hc : u+v = D)
    (hx : 0 < x) (hy : 0 < y) (hxy : x+y = D)
    (dx : x = D ∨ x = u-w ∨ x = w-u)
    (dy : y = D ∨ y = v-w ∨ y = w-v) : False := by
  rcases dx with h1 | h1 | h1 <;> rcases dy with h2 | h2 | h2 <;> omega

/-- The counting inequality: one bad strict triple, one per dirty label,
    and at least two per pair of clean labels. -/
theorem bad_count (p k B : Nat)
    (hp : 3 ≤ p) (hk : k ≤ p-3)
    (hB : 1 + (p-3-k) + k*(k-1) ≤ B) : p-3 ≤ B := by
  by_cases h : k = 0
  · omega
  · have hpos : 1 ≤ k := by omega
    have hm : k-1 ≤ k*(k-1) := by
      simpa using Nat.mul_le_mul_right (k-1) hpos
    omega

#print axioms clean_tripod_center
#print axioms tripod_center_unique
#print axioms no_fifth_rectangle
#print axioms bad_count
