import Std

namespace UniversalTreeAgent15

-- Digits in ascending exponent order. The most significant digit may be arbitrary.
def eval (B : Int) : List Int → Int
  | [] => 0
  | a :: xs => a + (-B) * eval B xs

def valid (B : Int) : List Int → Prop
  | [] => True
  | [_] => True
  | a :: b :: xs => (0 ≤ a ∧ a < B) ∧ valid B (b :: xs)

theorem eval_mod (B a : Int) (xs : List Int) :
    eval B (a :: xs) % B = a % B := by
  have hz : (-B) % B = 0 := by
    apply Int.emod_eq_zero_of_dvd
    exact ⟨-1, by simp⟩
  simp [eval, Int.add_emod, Int.mul_emod, hz]

theorem negative_base_injective (B : Int) (hB : 2 ≤ B) (xs ys : List Int)
    (hlen : xs.length = ys.length) (hx : valid B xs) (hy : valid B ys)
    (he : eval B xs = eval B ys) : xs = ys := by
  induction xs generalizing ys with
  | nil =>
    cases ys with
    | nil => rfl
    | cons b ys => simp at hlen
  | cons a xs ih =>
    cases ys with
    | nil => simp at hlen
    | cons b ys =>
      have ht : xs.length = ys.length := by simpa using hlen
      cases xs with
      | nil =>
        cases ys with
        | nil =>
          simp [eval] at he
          simp [he]
        | cons y ys => simp at ht
      | cons x xs =>
        cases ys with
        | nil => simp at ht
        | cons y ys =>
          have hx' : (0 ≤ a ∧ a < B) ∧ valid B (x :: xs) := hx
          have hy' : (0 ≤ b ∧ b < B) ∧ valid B (y :: ys) := hy
          have hm := congrArg (fun z : Int => z % B) he
          rw [eval_mod, eval_mod, Int.emod_eq_of_lt hx'.1.1 hx'.1.2,
              Int.emod_eq_of_lt hy'.1.1 hy'.1.2] at hm
          have hmul : (-B) * eval B (x :: xs) = (-B) * eval B (y :: ys) := by
            change a + (-B) * eval B (x :: xs) = b + (-B) * eval B (y :: ys) at he
            rw [hm] at he
            omega
          have htval := Int.eq_of_mul_eq_mul_left (by omega : -B ≠ 0) hmul
          have htlist := ih (y :: ys) ht hx'.2 hy'.2 htval
          rw [hm, htlist]

-- If the lower digit is a difference of two nested subgroup sizes,
-- at least two elements already belong to the preceding subgroup.
theorem lower_digit_bound (h u v : Nat) (hu : 2 ≤ u) (huv : u ≤ v)
    (hv : v ≤ h) : v - u < h - 1 := by omega

-- The numerical implication of the large-side cut-edge bound.
theorem unbalanced_order_bound (R b x y marked : Nat)
    (hR : R ≤ y - x) (hxy : x ≤ y) (hb : b - 1 ≤ marked)
    (hm : marked ≤ x - 1) (hx : 1 ≤ x) (hb1 : 1 ≤ b) :
    R + 2*b ≤ x+y := by omega

-- The two components at a highest-valuation cut give the balanced bound.
theorem balanced_order_bound (q b x y u v marksA marksB : Nat)
    (hA : q ≤ y-x) (hB : q ≤ v-u) (hxy : x ≤ y) (huv : u ≤ v)
    (hmA : marksA ≤ x-1) (hmB : marksB ≤ u-1)
    (hm : b ≤ marksA+marksB+1) (hx : 1 ≤ x) (hu : 1 ≤ u) :
    2*q+2*b+2 ≤ x+y+u+v := by omega

-- For two consecutive marker ranks, the caterpillar loses at most one copy.
theorem marker_ranks_separated (a b e f : Nat)
    (hab : b < a) (he : e ≤ 1) (hf : f ≤ 1) :
    2*b-f < 2*a-e := by omega

theorem marker_rank_positive (a e : Nat) (ha : 1 ≤ a) (he : e ≤ 1) :
    1 ≤ 2*a-e := by omega

-- A doubling divisibility chain leaves a nonnegative residual marker.
theorem residual_chain_step (s d next : Nat) (hs : s+d ≤ next)
    (hd : 1 ≤ d) : s < next := by omega

theorem caterpillar_order (L J oddLeaves evenLeaves : Nat)
    (ho : oddLeaves = L+J) (he : evenLeaves = L+J) :
    2*L+oddLeaves+evenLeaves = 2*J+4*L := by omega

#print axioms negative_base_injective
#print axioms lower_digit_bound
#print axioms unbalanced_order_bound
#print axioms balanced_order_bound
#print axioms marker_ranks_separated
#print axioms marker_rank_positive
#print axioms caterpillar_order

end UniversalTreeAgent15
