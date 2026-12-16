import Std

namespace SparsePositive54

/-- A weighted transition contributing to one coefficient. -/
structure Term (State : Type) where
  target : State
  index : Nat
  weight : Nat

def eval (f : State → Nat → Int) (xs : List (Term State)) : Int :=
  (xs.map (fun x => (x.weight : Int) * f x.target x.index)).sum

theorem eval_nonnegative (f : State → Nat → Int) (xs : List (Term State))
    (H : ∀ t ∈ xs, 0 ≤ f t.target t.index) : 0 ≤ eval f xs := by
  induction xs with
  | nil => simp [eval]
  | cons t ts ih =>
    have ht : 0 ≤ f t.target t.index := H t (by simp)
    have hts : ∀ x ∈ ts, 0 ≤ f x.target x.index := by
      intro x hx
      exact H x (by simp [hx])
    have hm : 0 ≤ (t.weight : Int) * f t.target t.index :=
      Int.mul_nonneg (Int.natCast_nonneg _) ht
    have hs := ih hts
    simp only [eval, List.map_cons, List.sum_cons]
    exact Int.add_nonneg hm hs

/-- Simultaneous all-index positivity from a nonnegative, strictly lower-index
coefficient recurrence. The state type need not be finite for the induction. -/
theorem positive_system (f : State → Nat → Int)
    (trans : State → Nat → List (Term State))
    (base : ∀ s, 0 ≤ f s 0)
    (recurrence : ∀ s n, 0 < n → f s n = eval f (trans s n))
    (decreasing : ∀ s n t, 0 < n → t ∈ trans s n → t.index < n) :
    ∀ n s, 0 ≤ f s n := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro s
    by_cases h : n = 0
    · subst n
      exact base s
    · have hp : 0 < n := Nat.pos_of_ne_zero h
      rw [recurrence s n hp]
      apply eval_nonnegative
      intro t ht
      exact ih t.index (decreasing s n t hp ht) t.target

/-- Each contribution from a radix L transition uses index (n-j)/L. -/
theorem radix_index_lt (L n j : Nat) (hL : 2 ≤ L) (hn : 0 < n) :
    (n-j)/L < n := by
  apply Nat.div_lt_of_lt_mul
  have h : n ≤ n * L := Nat.le_mul_of_pos_right n (by omega)
  have h2 : n < n * L := by
    have h3 : n * 2 ≤ n * L := Nat.mul_le_mul_left n hL
    omega
  exact Nat.lt_of_le_of_lt (Nat.sub_le n j) (by simpa [Nat.mul_comm] using h2)

/-- A monomial transition is present exactly when its exponent contributes
on the requested residue. -/
def transition (L n : Nat) (target : State) (j w : Nat) : List (Term State) :=
  if j ≤ n ∧ (n-j) % L = 0 then [⟨target, (n-j)/L, w⟩] else []

theorem transition_decreases (L n j w : Nat) (s : State)
    (t : Term State) (hL : 2 ≤ L) (hn : 0 < n)
    (ht : t ∈ transition L n s j w) : t.index < n := by
  unfold transition at ht
  split at ht
  · simp only [List.mem_singleton] at ht
    subst t
    exact radix_index_lt L n j hL hn
  · simp at ht

/-- State-system transition list for the two branches of the sharp-five proof.
The state transformation is abstract: in the manuscript the states are subsets,
shifted down by one, with the top slot inserted in the first branch. -/
def sharpFiveTrans (L a N : Nat) (bit : State → Bool)
    (shift addTop : State → State) (s : State) (n : Nat) : List (Term State) :=
  let A := if bit s then [0, 3*a] else [0, a]
  let T := if bit s then [N, N+2*a, N+4*a] else [N, N+a, N+2*a]
  A.flatMap (fun j => transition L n (addTop s) j 1) ++
  T.flatMap (fun j => transition L n (shift s) j 1)

theorem sharpFiveTrans_decreases (L a N : Nat) (bit : State → Bool)
    (shift addTop : State → State) (s : State) (n : Nat) (t : Term State)
    (hL : 2 ≤ L) (hn : 0 < n)
    (ht : t ∈ sharpFiveTrans L a N bit shift addTop s n) : t.index < n := by
  simp only [sharpFiveTrans, List.mem_append, List.mem_flatMap] at ht
  rcases ht with ⟨j, _, hj⟩ | ⟨j, _, hj⟩
  · exact transition_decreases L n j 1 (addTop s) t hL hn hj
  · exact transition_decreases L n j 1 (shift s) t hL hn hj

/-- The nonnegative two-branch coefficient system proves all-index positivity,
including the 2^h subset-state systems in the manuscript. -/
theorem sharpFive_positive (L a N : Nat) (bit : State → Bool)
    (shift addTop : State → State) (f : State → Nat → Int)
    (hL : 2 ≤ L) (base : ∀ s, 0 ≤ f s 0)
    (recurrence : ∀ s n, 0 < n →
      f s n = eval f (sharpFiveTrans L a N bit shift addTop s n)) :
    ∀ n s, 0 ≤ f s n := by
  apply positive_system f (sharpFiveTrans L a N bit shift addTop) base recurrence
  intro s n t hn ht
  exact sharpFiveTrans_decreases L a N bit shift addTop s n t hL hn ht

theorem f_binomial_identity (y : Int) :
    (1-y+y^2)*(1+y) = 1+y^3 := by grind

theorem f_trinomial_identity (y : Int) :
    (1-y+y^2)*(1+y+y^2) = 1+y^2+y^4 := by grind

end SparsePositive54
