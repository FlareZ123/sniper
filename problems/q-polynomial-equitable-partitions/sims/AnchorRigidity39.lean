import Std

namespace AnchorRigidity39

theorem two_anchor_binary_bound (a b c d : Int)
    (ha : 0 <= a ∧ a <= 1) (hb : 0 <= b ∧ b <= 1)
    (hc : 0 <= c ∧ c <= 1) (hd : 0 <= d ∧ d <= 1) :
    -2 <= a - b - c + d ∧ a - b - c + d <= 2 := by omega

theorem bounded_multiple_zero (r B x : Int)
    (hr : 0 < r) (hB : B < r) (hx : -B <= x ∧ x <= B)
    (hd : r ∣ x) : x = 0 := by
  obtain ⟨k, hk⟩ := hd
  by_cases h0 : k = 0
  · simp [h0] at hk
    exact hk
  · by_cases hp : 0 < k
    · have h1 : 1 <= k := by omega
      have hm := Int.mul_le_mul_of_nonneg_left h1 (Int.le_of_lt hr)
      simp at hm
      omega
    · have h1 : k <= -1 := by omega
      have hm := Int.mul_le_mul_of_nonneg_left h1 (Int.le_of_lt hr)
      simp at hm
      omega

theorem two_anchor_binary_rigidity (r a b c d : Int)
    (hr : 3 <= r)
    (ha : 0 <= a ∧ a <= 1) (hb : 0 <= b ∧ b <= 1)
    (hc : 0 <= c ∧ c <= 1) (hd : 0 <= d ∧ d <= 1)
    (hdiv : r ∣ a - b - c + d) : a - b - c + d = 0 :=
  bounded_multiple_zero r 2 _ (by omega) (by omega)
    (two_anchor_binary_bound a b c d ha hb hc hd) hdiv

-- Cancellation of a trace pair sharing one of its labels.
theorem trace_sharing_left (a b c : Int) (h : a + b = a + c) : b = c := by omega
theorem trace_sharing_right (a b c : Int) (h : a + b = c + b) : a = c := by omega

end AnchorRigidity39

#print axioms AnchorRigidity39.two_anchor_binary_bound
#print axioms AnchorRigidity39.bounded_multiple_zero
#print axioms AnchorRigidity39.two_anchor_binary_rigidity
#print axioms AnchorRigidity39.trace_sharing_left
#print axioms AnchorRigidity39.trace_sharing_right
