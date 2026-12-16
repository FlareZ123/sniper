import Std

/- Arithmetic only: the four strict counting margins and fresh-coordinate index.
   The Littlewood-Offord, real linear algebra, and probability arguments are not
   formalized by these declarations. -/
namespace ScaledKernel111

theorem bootstrap1 : 2 * 200 < 99 * 5 := by decide
theorem bootstrap2 : 11 * 500 < 297 * 20 := by decide
theorem bootstrap3 : 3 * 4000 < 3267 * 4 := by decide
theorem bootstrap4 : 100 * 8 < 94 * 9 := by decide

theorem prefix_index (k : Nat) (h : 2 <= k) :
    k * (k - 2) + 1 = (k - 1)^2 := by
  obtain ⟨t, rfl⟩ : ∃ t, k = t + 2 := ⟨k-2, by omega⟩
  simp [Nat.add_mul, Nat.mul_add, Nat.pow_two, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm]
  omega

theorem fresh_half (k : Nat) (h : 2 <= k) :
    k*k <= 2*((k-1)^2+1) := by
  obtain ⟨t, rfl⟩ : ∃ t, k = t + 2 := ⟨k-2, by omega⟩
  simp [Nat.add_mul, Nat.mul_add, Nat.pow_two]
  omega

theorem prefix_codim (k r : Nat) (h : r <= k-2) (hk : 2 <= k) : 3 <= k-r+1 := by omega

theorem twice_alpha_gt_one (a : Nat) (h : 3 <= a) : 2 < 2*a := by omega

#print axioms bootstrap1
#print axioms bootstrap2
#print axioms bootstrap3
#print axioms bootstrap4
#print axioms prefix_index
#print axioms fresh_half
#print axioms prefix_codim
#print axioms twice_alpha_gt_one
end ScaledKernel111
