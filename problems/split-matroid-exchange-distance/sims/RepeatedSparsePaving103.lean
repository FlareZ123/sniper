import Std

namespace Repeated103

theorem double_short_separation (s : Nat) (hs : 5 ≤ s) : 3 ≠ 1 ∧ 3 ≠ s - 1 := by omega

theorem short_cut_budget (s : Nat) (hs : 3 ≤ s) : 1 + (s - 1) = s := by omega

theorem triangle_cut_budget (s : Nat) (hs : 4 ≤ s) : 2 + (s - 2) = s := by omega

theorem cluster_bound (s u c : Nat) (hu : u ≤ 3*c) (hs : u+5*c ≤ s) : 8*u ≤ 3*s := by omega

theorem repeat_density (s u h : Nat) (hu : 8*u ≤ 3*s) (hs : u+h = s) : 5*s ≤ 8*h := by omega

theorem small_residual (s h : Nat) (hs : 6 ≤ s) (hh : h ≤ 4) (hd : 5*s ≤ 8*h) : s = 6 ∧ h = 4 := by omega

theorem six_no_two_unique (d : Nat) (hd : 0 < d ∧ d < 6) : (3 ≤ d ∧ d ≤ 5) ∨ (3 ≤ 6-d ∧ 6-d ≤ 5) := by omega

theorem five_residual (s h : Nat) (hs : 6 ≤ s) (hh : h ≤ 5) (hd : 5*s ≤ 8*h) : s ≤ 8 := by omega

theorem leaf_excess (s h : Nat) (_hs : 6 ≤ s) (hd : 5*s ≤ 8*h) : 10*((s-3)/2)+15 ≤ 8*h := by omega

theorem combine_excess (a b h k : Nat) (ha : 10*a+15 ≤ 8*h) (hb : 10*b+15 ≤ 8*k) : 10*(a+b)+15 ≤ 8*(h+k) := by omega

end Repeated103
#print axioms Repeated103.double_short_separation
#print axioms Repeated103.short_cut_budget
#print axioms Repeated103.triangle_cut_budget
#print axioms Repeated103.cluster_bound
#print axioms Repeated103.repeat_density
#print axioms Repeated103.small_residual
#print axioms Repeated103.six_no_two_unique
#print axioms Repeated103.five_residual
#print axioms Repeated103.leaf_excess
#print axioms Repeated103.combine_excess
