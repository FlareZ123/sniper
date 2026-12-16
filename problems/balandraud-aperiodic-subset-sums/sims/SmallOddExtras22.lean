import Std

/-! Scalar arithmetic in the analytic endpoint-I and order-65 replacements. -/

theorem endpoint_I_scale (s : Nat) (hs : 7 ≤ s) :
    8*s+8 ≤ (s+1)*(s+1) ∧ 9*s-10 < (s+1)*(s+1) := by
  let u := s-7
  have e : s = 7+u := by omega
  rw [e]
  simp only [Nat.add_mul, Nat.mul_add]
  omega

theorem endpoint_I_straddle (s N a : Nat) (hs : 7 ≤ s) (hN : 4*s+4 ≤ N)
    (ha : 2*a ≤ N) : a+s-1 < N-s+1 ∧ s-1 < N-s+1 := by omega

theorem endpoint_I_upper (s N a : Int) (_hs : 7 ≤ s)
    (hN : 9*s-10 < 2*N) (hl : 2*N+1-2*(a+s-1) ≤ s-1) :
    2*N+1-2*a < a := by omega

-- The proper-direction interval count also holds at s=9.
theorem capped_lengths_nine (a b h : Int) (ha : 1 ≤ a) (hb : 1 ≤ b)
    (hn : a+2*b = 19) (hh : 11 ≤ h) (hah : a < h) :
    min h (2*max a b-1) + 2*min h (a+b-1) + min h (2*b-1) > 39 := by omega

theorem fold_J (r a : Int) (hr : 0 ≤ r ∧ r ≤ 8) (ha : r+2 ≤ a ∧ a ≤ 23+r) :
    a-r ≤ 57-a := by omega

theorem large_a_65 (r a : Int) (hr : 2 ≤ r ∧ r ≤ 4) (ha : 25 ≤ a ∧ a ≤ 23+r) :
    49+2*r-2*a ≤ max (2*r) (8-r) ∧
    65-2*a < a-r ∧ 65-2*a ≥ 19-2*r ∧
    19-2*r > max (2*r) (8-r) ∧
    (max (2*r) (8-r)+1)+(33-a+r)+(19-2*r-max (2*r) (8-r)) > 20 := by omega

theorem meet_origin_65 (r a : Int) (hr : 0 ≤ r ∧ r ≤ 3) (ha : 17 ≤ a ∧ a ≤ 24 ∧ a ≤ 23+r)
    (hmeet : 49+2*r-2*a ≤ max (2*r) (8-r)) :
    r ≤ 2 ∧
    max 0 (max (2*r) (8-r) - (49+2*r-2*a)+1) ≤ 6 ∧
    max 0 (66+r-3*a) ≤ 3 ∧
    (17-2*r)-6-3 > 2 := by omega

theorem disjoint_origin_65 (r overlap : Int) (hr : 0 ≤ r ∧ r ≤ 3) (ho : 0 ≤ overlap ∧ overlap ≤ 9+r)
    (hs : max (2*r) (8-r)+1+(9+r)+(17-2*r)-overlap ≤ 20) :
    (r=2 ∧ overlap=11) ∨ (r=3 ∧ overlap≥10) := by omega

theorem r2_interval_containment (a : Int) (h1 : 53-2*a ≤ a-2) (h2 : a+8 ≤ 65-2*a) : a=19 := by omega

theorem r3_interval_overlap (a : Int) (h1 : a-4 ≤ 55-2*a) (h2 : 65-2*a ≤ a+9) : a=19 := by omega

#print axioms endpoint_I_scale
#print axioms endpoint_I_straddle
#print axioms endpoint_I_upper
#print axioms capped_lengths_nine
#print axioms fold_J
#print axioms large_a_65
#print axioms meet_origin_65
#print axioms disjoint_origin_65
#print axioms r2_interval_containment
#print axioms r3_interval_overlap
