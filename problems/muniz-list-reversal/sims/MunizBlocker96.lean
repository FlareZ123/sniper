import Std.Tactic

namespace Muniz96

-- Exact integer arithmetic bridges for the shifted-blocker lemma.
theorem mixed_count (H f g ell e : Int)
    (room : H ≥ f + g + 6)
    (lower_fail : e ≤ 2*f + g + 2*ell - 2*H + 10) :
    H - f - e - 2*g + 2*ell - 5 ≥ 3 := by omega

theorem overlap_bound (a d r o H D : Int)
    (ha : a ≤ 2*H+2) (hd : d ≤ 2*D+2)
    (ho : 0 ≤ o) (hor : o ≤ r)
    (hH : H ≤ r+o+5) (hD : D ≤ r-o) :
    2*a+d ≤ 8*r+26 ∧ H+D ≤ 2*r+5 := by omega

theorem disjoint_bound (a d r u H D : Int)
    (ha : a ≤ 2*H+2) (hd : d ≤ 2*D+2)
    (hu : 0 ≤ u)
    (hH : H ≤ r-u+5) (hD : D ≤ r+u+2) :
    2*a+d ≤ 6*r+30 ∧ H+D ≤ 2*r+7 := by omega

theorem residual_cap (a d b H D r : Int)
    (hb : b = a+d) (ha : a ≤ 2*H+2) (hd : d ≤ 2*D+2)
    (h : H+D ≤ 2*r+7) : b ≤ 4*r+18 := by omega

theorem residual_cap_overlap (a d b H D r : Int)
    (hb : b = a+d) (ha : a ≤ 2*H+2) (hd : d ≤ 2*D+2)
    (h : H+D ≤ 2*r+5) : b ≤ 4*r+14 := by omega

#print axioms mixed_count
#print axioms overlap_bound
#print axioms disjoint_bound
#print axioms residual_cap
#print axioms residual_cap_overlap
end Muniz96
