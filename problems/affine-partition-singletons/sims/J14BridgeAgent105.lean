import Std

namespace Agent105J14Bridge

/-- The e=2 directional bound: E6 >= 170 forces V <= 25, and evenness
    improves this to V <= 24. -/
theorem e2_v_le_24 (V : Int) (hEven : V % 2 = 0)
    (hE6 : 170 <= 608 - 17 * V) : V <= 24 := by
  omega

theorem e2_D_le_38 (V : Int) (hV : V <= 24) : 14 + V <= 38 := by
  omega

theorem e2_S_le_32 (V : Int) (hV : V <= 24) : 14 + V - 6 <= 32 := by
  omega

/-- A8's general weighted-blocker lower bound k >= 9 excludes a point
    of weight at least six on the a-side, since k = 14-b <= 8. -/
theorem blocker_cap5 (b k : Int) (hb : 6 <= b)
    (hMass : b + k = 14) (hBlock : 9 <= k) : False := by
  omega

/-- The remaining b=3,4,5 cases are excluded by the cited capped
    mass-187 / mass-170 / mass-153 results. -/
theorem cap2_from_exclusions (b : Int) (hb : b <= 5)
    (h3 : b ≠ 3) (h4 : b ≠ 4) (h5 : b ≠ 5) : b <= 2 := by
  have hcases : b <= 2 ∨ b = 3 ∨ b = 4 ∨ b = 5 := by omega
  rcases hcases with h | h | h | h
  · exact h
  · exact False.elim (h3 h)
  · exact False.elim (h4 h)
  · exact False.elim (h5 h)

theorem opposite_mass_b3 : 17 * (14 - 3) = 187 := by omega
theorem opposite_mass_b4 : 17 * (14 - 4) = 170 := by omega
theorem opposite_mass_b5 : 17 * (14 - 5) = 153 := by omega

/-- For each other double point R, the J<=12 exclusion is used only
    to prove c_R <= d-7. -/
theorem a119_bound_for_other_recharts (d c : Int)
    (hA119 : ¬ (2 * (d - c) <= 12)) : c <= d - 7 := by
  omega

/-- The original chart is the rechart at the distinguished double Q;
    J_Q=14 is exactly d-c_Q=7. -/
theorem a70_j14_rechart (d c : Int) (hJ : 2 * (d - c) = 14) : d - c = 7 := by
  omega

theorem a70_j14_saturates (d c : Int) (hJ : 2 * (d - c) = 14) : c = d - 7 := by
  omega

/-- The J=14 incidence bound is S<=106-8e, hence B<=53-4e.
    For e<=9 it rules out w=3,...,6, but intentionally does not rule
    out w=7 at e=9. -/
theorem w3to6_impossible (e B w : Int) (he0 : 0 <= e) (he9 : e <= 9)
    (hcap : 4 * e + B <= 53)
    (hlower : w + (18 - e - w) * (12 - w) <= B)
    (hwlo : 3 <= w) (hwhi : w <= 6) : False := by
  have hw : w = 3 ∨ w = 4 ∨ w = 5 ∨ w = 6 := by omega
  rcases hw with h | h | h | h
  · subst w; omega
  · subst w; omega
  · subst w; omega
  · subst w; omega

theorem w7_e9_boundary : 7 + (18 - 9 - 7) * (12 - 7) = 53 - 4 * 9 := by
  omega

theorem two_B_normals_cannot_make_zero_pencil (w1 w2 : Int)
    (h1 : 7 <= w1) (h2 : 7 <= w2) : 12 < w1 + w2 := by
  omega

theorem projective_mass252 : 18 * 14 = 252 := by
  omega

end Agent105J14Bridge

#print axioms Agent105J14Bridge.e2_v_le_24
#print axioms Agent105J14Bridge.blocker_cap5
#print axioms Agent105J14Bridge.cap2_from_exclusions
#print axioms Agent105J14Bridge.a119_bound_for_other_recharts
#print axioms Agent105J14Bridge.a70_j14_rechart
#print axioms Agent105J14Bridge.w3to6_impossible
