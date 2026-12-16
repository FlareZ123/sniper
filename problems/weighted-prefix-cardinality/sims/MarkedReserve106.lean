import Std

set_option autoImplicit false
set_option warningAsError true

namespace MarkedReserve106

/-- Descending batched deletion: its remainder is the larger of the
    unavoidable residue and the remainder after using the entire rank. -/
theorem greedy_remainder (b u c : Nat) (_hu : 0 < u) :
    b - u * min c (b / u) = max (b % u) (b - u*c) := by
  have hdiv := Nat.mod_add_div b u
  by_cases h : c ≤ b/u
  · rw [Nat.min_eq_left h]
    have hm := Nat.mul_le_mul_left u h
    have hle : b % u ≤ b - u*c := by omega
    rw [Nat.max_eq_right hle]
  · have h' : b/u ≤ c := by omega
    rw [Nat.min_eq_right h']
    have hm := Nat.mul_le_mul_left u h'
    have hle : b - u*c ≤ b % u := by omega
    rw [Nat.max_eq_left hle]
    omega

/-- Signed cumulative residuals obey a suffix minimum, with no hypothesis
    that the stock has contiguous rank support. -/
theorem suffix_step (a next b e : Int) :
    a - max e (b - (next-a)) = min (a-e) (next-b) := by
  by_cases h : e ≤ b-(next-a)
  · rw [Int.max_eq_right h, Int.min_eq_right (by omega)]
    omega
  · rw [Int.max_eq_left (by omega), Int.min_eq_left (by omega)]

/-- Saturation commutes with addition. -/
theorem clip_add (s x y : Nat) :
    min s (x+y) = min s (min s x + min s y) := by
  by_cases hx : s ≤ x
  · rw [Nat.min_eq_left hx, Nat.min_eq_left (by omega : s ≤ x+y),
      Nat.min_eq_left (by omega : s ≤ s+min s y)]
  · rw [Nat.min_eq_right (by omega : x ≤ s)]
    by_cases hy : s ≤ y
    · rw [Nat.min_eq_left hy, Nat.min_eq_left (by omega : s ≤ x+y),
        Nat.min_eq_left (by omega : s ≤ x+s)]
    · rw [Nat.min_eq_right (by omega : y ≤ s)]

/-- A coefficient-weighted contribution can be clipped before expansion
    whenever its retained cap alone suffices to reach the output cap. -/
theorem clip_mul (s c x t : Nat) (h : s ≤ c*t) :
    min s (c*x) = min s (c*min t x) := by
  by_cases hx : x ≤ t
  · rw [Nat.min_eq_right hx]
  · have htx : t ≤ x := by omega
    have hm := Nat.mul_le_mul_left c htx
    rw [Nat.min_eq_left htx, Nat.min_eq_left (by omega : s ≤ c*x), Nat.min_eq_left h]

/-- A cap preserving the residue and required future slack preserves both
    exact feasibility and the clipped adjusted value. -/
theorem clip_adjust (a e t s : Nat) (h : e+t ≤ s) :
    (e ≤ a ↔ e ≤ min s a) ∧
      min t (a-e) = min t (min s a-e) := by
  constructor
  · omega
  · by_cases ha : a ≤ s
    · rw [Nat.min_eq_right ha]
    · have hsa : s ≤ a := by omega
      rw [Nat.min_eq_left hsa, Nat.min_eq_left (by omega : t ≤ a-e),
        Nat.min_eq_left (by omega : t ≤ s-e)]

/-- Saturation of the summands in an arbitrary finite weighted expansion. -/
def total (xs : List (Nat × Nat × Nat)) : Nat :=
  (xs.map (fun x => x.1*x.2.1)).sum

def clippedTotal (xs : List (Nat × Nat × Nat)) : Nat :=
  (xs.map (fun x => x.1*min x.2.2 x.2.1)).sum

theorem clip_weighted_sum (s : Nat) (xs : List (Nat × Nat × Nat))
    (h : ∀ x ∈ xs, s ≤ x.1*x.2.2) :
    min s (total xs) = min s (clippedTotal xs) := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    have ha := h a (by simp)
    have hs : ∀ x ∈ xs, s ≤ x.1*x.2.2 := by
      intro x hx
      exact h x (by simp [hx])
    simp only [total, clippedTotal, List.map_cons, List.sum_cons]
    rw [clip_add, clip_mul s a.1 a.2.1 a.2.2 ha]
    have hi := ih hs
    simp only [total, clippedTotal] at hi
    rw [hi, ← clip_add]

#print axioms greedy_remainder
#print axioms suffix_step
#print axioms clip_add
#print axioms clip_mul
#print axioms clip_adjust
#print axioms clip_weighted_sum

end MarkedReserve106
