import Std.Tactic

theorem mass14_mask_uniqueness (h : Nat) (hh : h ≤ 4) :
    2 * (9-h) > 14-2*h := by omega

theorem mass14_extra_uniform (h j : Nat) (hh : h ≤ 4) (hj : h ≤ j) :
    13-h-j < 14-2*h := by omega

theorem mass14_heavy_dirty (l : Nat) (hl : l ≤ 4) :
    26-2*l > 17 := by omega

theorem mass14_no_full_trajectory (missing : Nat) (h : missing ≤ 2) :
    18-missing > 15 := by omega

theorem mass14_no_constant_heavy (w : Int) : 34 + 17*w ≠ 36 := by omega

#print axioms mass14_mask_uniqueness
#print axioms mass14_extra_uniform
#print axioms mass14_heavy_dirty
#print axioms mass14_no_full_trajectory
#print axioms mass14_no_constant_heavy
