import Std

namespace Landscape73

/-- A list records weights and the membership bits of the actual subset. -/
def selectedSum : List (Int × Bool) → Int
  | [] => 0
  | (a,b) :: xs => (if b then a else 0) + selectedSum xs

theorem selectedSum_append (xs ys : List (Int × Bool)) :
    selectedSum (xs ++ ys) = selectedSum xs + selectedSum ys := by
  induction xs with
  | nil => simp [selectedSum]
  | cons x xs ih =>
    rcases x with ⟨a,b⟩
    simp [selectedSum, ih, Int.add_assoc]

/-- Every single membership flip is represented by a prefix/item/suffix split.
    This is the actual energy based on selectedSum, not a surrogate predicate. -/
def strictLocal (xs : List (Int × Bool)) (n : Int) : Prop :=
  ∀ (pre post : List (Int × Bool)) (a : Int) (b : Bool),
    xs = pre ++ (a,b) :: post →
    (selectedSum xs - n).natAbs <
      (selectedSum (pre ++ (a,!b) :: post) - n).natAbs

theorem flip_delta (pre post : List (Int × Bool)) (a n : Int) (b : Bool) :
    selectedSum (pre ++ (a,!b) :: post) - n =
      (selectedSum (pre ++ (a,b) :: post) - n) +
        (if b then -a else a) := by
  cases b <;> simp [selectedSum_append, selectedSum] <;> omega

theorem positive_local_iff (xs : List (Int × Bool)) (n : Int)
    (hw : ∀ (a : Int) (b : Bool), (a,b) ∈ xs → 0 < a)
    (hd : 0 < selectedSum xs - n) :
    strictLocal xs n ↔
      ∀ (pre post : List (Int × Bool)) (a : Int) (b : Bool),
        xs = pre ++ (a,b) :: post → b = true →
          2 * (selectedSum xs - n) < a := by
  constructor
  · intro h pre post a b hx hb
    have ha := hw a b (by rw [hx]; simp)
    have hh := h pre post a b hx
    rw [flip_delta, ← hx] at hh
    simp [hb] at hh
    omega
  · intro h pre post a b hx
    have ha := hw a b (by rw [hx]; simp)
    rw [flip_delta, ← hx]
    by_cases hb : b = true
    · have hsmall := h pre post a b hx hb
      simp [hb] <;> omega
    · have hf : b = false := by cases b <;> simp_all
      simp [hf] <;> omega

theorem negative_local_iff (xs : List (Int × Bool)) (n : Int)
    (hw : ∀ (a : Int) (b : Bool), (a,b) ∈ xs → 0 < a)
    (hd : selectedSum xs - n < 0) :
    strictLocal xs n ↔
      ∀ (pre post : List (Int × Bool)) (a : Int) (b : Bool),
        xs = pre ++ (a,b) :: post → b = false →
          -2 * (selectedSum xs - n) < a := by
  constructor
  · intro h pre post a b hx hb
    have ha := hw a b (by rw [hx]; simp)
    have hh := h pre post a b hx
    rw [flip_delta, ← hx] at hh
    simp [hb] at hh
    omega
  · intro h pre post a b hx
    have ha := hw a b (by rw [hx]; simp)
    rw [flip_delta, ← hx]
    by_cases hb : b = false
    · have hsmall := h pre post a b hx hb
      simp [hb] <;> omega
    · have ht : b = true := by cases b <;> simp_all
      simp [ht] <;> omega

theorem zero_local (xs : List (Int × Bool)) (n : Int)
    (hw : ∀ (a : Int) (b : Bool), (a,b) ∈ xs → 0 < a)
    (hd : selectedSum xs = n) :
    strictLocal xs n := by
  intro pre post a b hx
  have ha := hw a b (by rw [hx]; simp)
  rw [flip_delta, ← hx, hd]
  cases b <;> simp <;> omega

/-- No oddness hypothesis: the half-open interval also handles an even weight
    equal to twice the discrepancy, where strictness fails. -/
theorem gap_interval (a b d : Nat) (ha : 1 ≤ a) (hb : 1 ≤ b) :
    a ≤ 2*d ∧ 2*d < b ↔ (a+1)/2 ≤ d ∧ d ≤ (b-1)/2 := by
  omega

theorem gap_card (a b : Nat) (ha : 1 ≤ a) (hab : a ≤ b) :
    (b-1)/2 + 1 - (a+1)/2 = (b-1)/2 - (a-1)/2 := by
  omega

theorem parity_weight (a : Nat) (ha : 1 ≤ a) :
    2*((a-1)/2)+1 = a - (1-a%2) := by
  omega

/-- The two suffix offsets in twice-centered coordinates. -/
theorem doubled_offsets (n T A d : Int) :
    2*(n+d)-(T-A) = (2*n-T)+(2*d+A) ∧
    2*(n-d-A)-(T-A) = (2*n-T)-(2*d+A) := by
  omega

#print axioms selectedSum_append
#print axioms flip_delta
#print axioms positive_local_iff
#print axioms negative_local_iff
#print axioms zero_local
#print axioms gap_interval
#print axioms gap_card
#print axioms parity_weight
#print axioms doubled_offsets

end Landscape73
