import Std

-- A primitive integral vector of at most four coordinates cannot have
-- squared norm divisible by 8.  Pad shorter vectors with zeros.
theorem mod8_four_squares (a b c d : Fin 8) :
    (a.val*a.val + b.val*b.val + c.val*c.val + d.val*d.val) % 8 = 0 ->
    a.val % 2 = 0 /\ b.val % 2 = 0 /\ c.val % 2 = 0 /\ d.val % 2 = 0 := by
  revert a b c d
  decide

theorem drift_sum (s n : Nat) (potential : Nat -> Int)
    (h : forall t, 3 * potential (t+1) <= 3 * potential t - (s : Int)) :
    3 * potential n <= 3 * potential 0 - (n : Int) * (s : Int) := by
  induction n with
  | zero => simp
  | succ n ih =>
    have ht := h n
    push_cast
    rw [Int.add_mul]
    omega

#print axioms mod8_four_squares
#print axioms drift_sum
