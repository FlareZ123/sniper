import Std

namespace LowThree52

-- Degree accounting in a pair of LCMs when c divides a*b.
theorem min_sum_ge (a b c : Nat) (hc : c ≤ a + b) :
    c ≤ min a c + min b c := by omega

theorem max_sum_le (a b c : Nat) (hc : c ≤ a + b) :
    max a c + max b c ≤ a + b + c := by omega

theorem lcm_sum_le (l : List (Nat × Nat × Nat))
    (h : ∀ t ∈ l, t.2.2 ≤ t.1 + t.2.1) :
    (l.map (fun t => max t.1 t.2.2)).sum +
    (l.map (fun t => max t.2.1 t.2.2)).sum ≤
    (l.map (fun t => t.1 + t.2.1 + t.2.2)).sum := by
  induction l with
  | nil => simp
  | cons t ts ih =>
    have ht := h t (by simp)
    have hs : ∀ u ∈ ts, u.2.2 ≤ u.1 + u.2.1 := by
      intro u hu; exact h u (by simp [hu])
    have r := ih hs
    have p := max_sum_le t.1 t.2.1 t.2.2 ht
    simp at ⊢
    omega

theorem low_three_face (m s v b : Nat) (hm : 1 ≤ m) (hs : m+s ≤ 4)
    (hv : s ≤ 1 → v ≤ s) (hb : b+1 ≤ m+v) (hb4 : 4 ≤ b)
    (hsingle : m = 1 → v = 0) : m = 2 ∧ s = 2 ∧ 3 ≤ v := by
  by_cases h : s ≤ 1
  · have := hv h; omega
  · by_cases hm1 : m = 1
    · have := hsingle hm1; omega
    · omega

theorem triangle_bound (h a b c d : Nat) (ha : a ≤ d) (hb : b ≤ d) (hc : c ≤ d)
    (hl : 2*h ≤ a+b+c) : 2*h ≤ 3*d := by omega

theorem low_triangle_degree (a b c h : Nat) (ha : a ≤ 3) (hb : b ≤ 3) (hc : c ≤ 3)
    (hh : 4 ≤ h) (h1 : 2*h ≤ a+b+3) (h2 : 2*h ≤ a+c+3) (h3 : 2*h ≤ b+c+3) :
    h = 4 ∧ 2 ≤ a ∧ 2 ≤ b ∧ 2 ≤ c ∧ (a = 3 ∨ b = 3) ∧ (b = 3 ∨ c = 3) ∧ (a = 3 ∨ c = 3) := by omega

theorem three_missing_triples (n : Nat) (hn : 6 ≤ n) : n < 3*(n-3) := by omega

theorem complementary_facet (a0 a1 a2 a3 : Nat)
    (h3 : a3 = 1) (h2 : a2 = 3) (hi : a1+2*a2+3*a3 = 15)
    (ht : a0+a1+a2+a3 = 10) : a0 = 0 := by omega

theorem support_sizes (n i j : Nat) (hn : 6 ≤ n) (hi : i ≤ 3) (hj : j ≤ 3)
    (h : n = i+j) : n=6 ∧ i=3 ∧ j=3 := by omega

end LowThree52
#print axioms LowThree52.lcm_sum_le
#print axioms LowThree52.low_three_face
#print axioms LowThree52.low_triangle_degree
#print axioms LowThree52.complementary_facet
