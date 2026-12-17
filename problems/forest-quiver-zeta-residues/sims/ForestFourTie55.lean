import Std.Tactic
namespace ForestFourTie55
-- Arithmetic kernels of the fine-face packing argument.
theorem region_count_cap (a k c : Nat) (ha : 41 <= a)
    (hk : k <= 4) (hc : 0 < c) (h : c + k * a = 121) : k <= 2 := by
  have hcases : k = 0 ∨ k = 1 ∨ k = 2 ∨ k = 3 ∨ k = 4 := by omega
  rcases hcases with h0 | h1 | h2 | h3 | h4
  · omega
  · omega
  · omega
  · simp [h3, Nat.succ_mul] at h
    omega
  · simp [h4, Nat.succ_mul] at h
    omega
theorem balanced_counts (a k l c d : Nat) (ha : 41 <= a)
    (hkl : k + l = 4) (hc : 0 < c) (hd : 0 < d)
    (h1 : c + k * a = 121) (h2 : d + l * a = 121) :
    k = 2 ∧ l = 2 ∧ c = d ∧ c + 2 * a = 121 := by
  have hk := region_count_cap a k c ha (by omega) hc h1
  have hl := region_count_cap a l d ha (by omega) hd h2
  have k2 : k = 2 := by omega
  have l2 : l = 2 := by omega
  rw [k2] at h1
  rw [l2] at h2
  omega
theorem four_region_total (a k l c d : Nat) (hkl : k + l = 4)
    (h1 : c + k * a = 121) (h2 : d + l * a = 121) :
    c + d + 4 * a = 242 := by
  have hmul : k * a + l * a = 4 * a := by rw [← Nat.add_mul, hkl]
  omega
theorem tied_max_region_count (k l : Nat) (hk : 2 <= k) (hl : 1 <= l)
    (h : k + l = 4) : k = 2 ∨ k = 3 := by omega
theorem core_separator_exponent (n A a c : Int)
    (hA : A = 121 + a) (hc : c = 121 - n * a) :
    1089 * (n - 1) - (n * A + c) = 968 * n - 1210 := by
  rw [hA, Int.mul_add, hc]
  omega
theorem negative_prefix_pair (s A : Int)
    (hA : 122 <= A ∧ A <= 181) (hs : 1 <= s ∧ s < A) :
    (1089 - s + A) % 2420 = 1210 ↔ s = A - 121 := by omega
theorem no_negative_reciprocal_boundary (s A : Int)
    (hA : 122 <= A ∧ A <= 181) (hs : 1 <= s ∧ s < A) :
    (1089 - s - A) % 2420 ≠ 1210 := by omega
theorem no_prefix_pair (s t : Int)
    (hs : 1 <= s ∧ s <= 180) (ht : 1 <= t ∧ t <= 180) :
    ((1089 - s) - (1089 - t)) % 2420 ≠ 1210 ∧
    ((1089 - s) + (1089 - t)) % 2420 ≠ 1210 := by omega
#print axioms region_count_cap
#print axioms balanced_counts
#print axioms four_region_total
#print axioms tied_max_region_count
#print axioms core_separator_exponent
#print axioms negative_prefix_pair
#print axioms no_negative_reciprocal_boundary
#print axioms no_prefix_pair
end ForestFourTie55
