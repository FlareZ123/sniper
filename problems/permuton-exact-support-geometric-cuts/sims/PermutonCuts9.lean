import Std

namespace PermutonCuts9

def tails (n t : Nat) : Nat :=
  ((List.range n).map fun k => if t <= k then 1 else 0).sum

theorem tails_eq (n t : Nat) : tails n t = n - t := by
  induction n with
  | zero => simp [tails]
  | succ n ih =>
    rw [tails, List.range_succ, List.map_append, List.sum_append]
    change tails n t + (if t <= n then 1 else 0) = n + 1 - t
    rw [ih]
    split <;> omega

-- A shift by K moves integer levels -K,...,L-1 to natural levels.
theorem level_coarea (n a b : Nat) (ha : a <= n) (hb : b <= n) :
    (tails n b : Int) - (tails n a : Int) = (a : Int) - (b : Int) := by
  rw [tails_eq, tails_eq]
  omega

theorem pointwise_reward (n a b w : Nat) (ha : a <= n) (h : b + w <= a) :
    (w : Int) <= (tails n b : Int) - (tails n a : Int) := by
  rw [level_coarea n a b ha (by omega)]
  omega

def cutSum (n : Nat) (es : List (Nat × Nat × Nat)) : Int :=
  (es.map fun e => (tails n e.2.1 : Int) - (tails n e.1 : Int)).sum

def rewardSum (es : List (Nat × Nat × Nat)) : Int :=
  (es.map fun e => (e.2.2 : Int)).sum

theorem matching_cut_bound (n : Nat) (es : List (Nat × Nat × Nat))
    (h : ∀ e, e ∈ es → e.1 <= n ∧ e.2.1 + e.2.2 <= e.1) :
    rewardSum es <= cutSum n es := by
  induction es with
  | nil => simp [rewardSum, cutSum]
  | cons e es ih =>
    have he := h e (by simp)
    have htail : ∀ f, f ∈ es → f.1 <= n ∧ f.2.1 + f.2.2 <= f.1 :=
      fun f hf => h f (by simp [hf])
    have h1 := pointwise_reward n e.1 e.2.1 e.2.2 he.1 he.2
    have h2 := ih htail
    simp only [rewardSum, cutSum, List.map_cons, List.sum_cons] at *
    omega

theorem matching_cut_exact (n : Nat) (es : List (Nat × Nat × Nat))
    (h : ∀ e, e ∈ es → e.1 <= n ∧ e.2.1 + e.2.2 = e.1) :
    rewardSum es = cutSum n es := by
  induction es with
  | nil => simp [rewardSum, cutSum]
  | cons e es ih =>
    have he := h e (by simp)
    have htail : ∀ f, f ∈ es → f.1 <= n ∧ f.2.1 + f.2.2 = f.1 :=
      fun f hf => h f (by simp [hf])
    have h1 := level_coarea n e.1 e.2.1 he.1 (by omega)
    have h2 := ih htail
    simp only [rewardSum, cutSum, List.map_cons, List.sum_cons] at *
    omega

#print axioms tails_eq
#print axioms level_coarea
#print axioms pointwise_reward
#print axioms matching_cut_bound
#print axioms matching_cut_exact
end PermutonCuts9
