import Lean

namespace ShellSeam91

-- All lengths and areas are integral. The hypothesis on W is deliberately
-- a little stronger than the exact difference, which has an extra +2W.
theorem minimum_width (n W D w v a b : Int)
    (hW : 0 ≤ W) (hw : w ≤ W) (hthin : D + 6*W*W < 2*n)
    (hn : 0 ≤ n+W) (ha : 2*(n-2*W)*w ≤ a)
    (hb : b ≤ 2*(n+W)*v) (hd : a-b ≤ D) : w ≤ v := by
  by_cases h : w ≤ v
  · exact h
  · have hv : v ≤ w-1 := by omega
    have h1 : 0 ≤ (n+W)*(w-1-v) := Int.mul_nonneg hn (by omega)
    have h2 : 0 ≤ W*(W-w) := Int.mul_nonneg hW (by omega)
    simp only [Int.mul_sub, Int.add_mul, Int.sub_mul, Int.mul_one, Int.mul_assoc] at h1 h2 ha hb hthin
    omega

-- Each kink is paired to a positive opposite layer within its diagonal leg.
theorem last_layer_no_kink (a q d w v L : Int)
    (hw : w = d-a) (hq : a < q) (hl : L ≤ d-q)
    (hv : v ≤ L) (hmin : w ≤ v) : False := by omega

-- Each component contributes two ends plus its nonkink side switches.
theorem component_counts (c t m q : Nat)
    (ht : t = 2*m+q) (hc : t ≤ c) : 2*m ≤ c := by omega

theorem cap_two_forces_equality (c t m q : Nat)
    (ht : t = 2*m+q) (hc : t ≤ c) (hcap : c ≤ 2*m) :
    c = 2*m ∧ t = c ∧ q = 0 := by omega

-- Total widths of kinked and straight ends are identical, since each tile
-- contributes its transverse width to both. The corner matching is strict.
-- SS/KK/KS denote the integrated transverse lengths of the three seam types.
theorem weighted_balance (ci si ck sk SS KK KS : Int)
    (hK : ci = 2*KK+KS) (hS : si = 2*SS+KS)
    (htot : ci+ck = si+sk) (hcorner : sk < ck) : KK < SS := by omega

theorem no_straight_overlap (ci si ck sk KK KS : Int)
    (hK : ci = 2*KK+KS) (hS : si = KS)
    (htot : ci+ck = si+sk) (hcorner : sk < ck) (hkk : 0 ≤ KK) : False := by omega

-- A seam at every one of six distinct bands gives twelve interior kinks.
theorem six_core_sides (m c t q : Nat)
    (hm : 6 ≤ m) (ht : t = 2*m+q) (hc : t ≤ c) : 12 ≤ c := by omega

#print axioms minimum_width
#print axioms last_layer_no_kink
#print axioms component_counts
#print axioms cap_two_forces_equality
#print axioms weighted_balance
#print axioms no_straight_overlap
#print axioms six_core_sides

end ShellSeam91
