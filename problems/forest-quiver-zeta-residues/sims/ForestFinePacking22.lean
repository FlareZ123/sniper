import Std

/-! Scalar consequences of the fine-face packing argument.
    Connected-block and monotonicity arguments are proved in prose;
    these declarations check the exact integer thresholds. -/
namespace ForestFinePacking22

theorem residual_must_attach (A B I : Nat) (attached : Prop)
    (hexchange : I = B) (hbudget : B < A - 121)
    (hpartition : A - 121 ≤ I ∨ attached) : attached := by
  rcases hpartition with hzero | hattached
  · omega
  · exact hattached

theorem distinct_light_attachments (A : Nat) (hA : 182 ≤ A)
    (hpack : 1 + 2 * (A - 121) ≤ 121) : False := by
  omega

theorem no_light_at_doubled_maximum (A : Nat) (hA : 182 ≤ A)
    (hpack : 1 + A + (A - 121) ≤ 242) : False := by
  omega

theorem collision_zero_budget (A k d j B : Nat)
    (hcount : k ≤ d + j) (hzero : j * (A - 121) ≤ B) :
    (k - d) * (A - 121) ≤ B := by
  have h : k - d ≤ j := by omega
  exact Nat.le_trans (Nat.mul_le_mul_right (A - 121) h) hzero

theorem mixed_241_budget (y z B I : Nat)
    (hy : 0 < y) (hz : 0 < z) (hB : B + y + z ≤ 121)
    (hI : I = B) : I < 241 - 121 := by
  omega

theorem mixed_241_no_collision (y z B d : Nat)
    (hy : 0 < y) (hz : 0 < z) (hB : B + y + z ≤ 121)
    (hpack : (3 - d) * (241 - 121) ≤ B) : 3 ≤ d := by
  omega

theorem extremal_core_unit_blocks (r x y z : Nat)
    (hr : r = 726 - 3 * 241) (hs : x + y + z = r)
    (hx : 0 < x) (hy : 0 < y) (hz : 0 < z) :
    x = 1 ∧ y = 1 ∧ z = 1 := by
  omega

theorem extremal_no_internal_zero (r B : Nat)
    (hr : r = 726 - 3 * 241) (hused : 3 ≤ r - B) :
    B = 0 := by
  omega

#print axioms residual_must_attach
#print axioms distinct_light_attachments
#print axioms no_light_at_doubled_maximum
#print axioms collision_zero_budget
#print axioms mixed_241_budget
#print axioms mixed_241_no_collision
#print axioms extremal_core_unit_blocks
#print axioms extremal_no_internal_zero

end ForestFinePacking22
