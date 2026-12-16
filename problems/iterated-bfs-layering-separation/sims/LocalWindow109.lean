import Std

/-! Finite rank and edge-budget arithmetic for the local-window drop
iteration. The geometric/probabilistic local-window lemma is proved in
its companion manuscript; it is not assumed to be kernel-verified here. -/
namespace LocalWindow109

def sumPrefix (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => sumPrefix f n + f n

/-- Constant-factor drops compound exactly. -/
theorem iterated_drop (m : Nat → Nat) (t : Nat)
    (drop : ∀ i < t, 16 * m (i+1) ≤ m i) :
    16^t * m t ≤ m 0 := by
  induction t with
  | zero => simp
  | succ t ih =>
    have hp := ih (fun i hi => drop i (by omega))
    have hs := Nat.mul_le_mul_left (16^t) (drop t (by omega))
    rw [Nat.pow_succ, Nat.mul_assoc]
    exact Nat.le_trans hs hp

/-- The ceiling-halving allowance costs at most one unit per step. -/
theorem dyadic_sum (r : Nat → Nat) (t : Nat)
    (half : ∀ i < t, 2*r (i+1) ≤ r i+1) :
    sumPrefix r t + 2*r t ≤ 2*r 0+t := by
  induction t with
  | zero => simp [sumPrefix]
  | succ t ih =>
    have hp := ih (fun i hi => half i (by omega))
    have hs := half t (by omega)
    simp only [sumPrefix]
    omega

/-- Sum the local rank-window charges before applying the geometric bound. -/
theorem summed_windows (a r : Nat → Nat) (K H t : Nat)
    (step : ∀ i < t, a i ≤ a (i+1)+K*(r i+H)) :
    a 0 ≤ a t+K*(sumPrefix r t+H*t) := by
  induction t with
  | zero => simp [sumPrefix]
  | succ t ih =>
    have hp := ih (fun i hi => step i (by omega))
    have hs := step t (by omega)
    simp only [sumPrefix, Nat.mul_succ, Nat.mul_add] at hp hs ⊢
    omega

/-- A rank-half traversal cannot be paid for by a small initial root
budget. The remaining number of steps is proportional to rank/surplus. -/
theorem window_count (a r : Nat → Nat) (K H t : Nat)
    (half : ∀ i < t, 2*r (i+1) ≤ r i+1)
    (step : ∀ i < t, a i ≤ a (i+1)+K*(r i+H))
    (traverse : 2*a t ≤ a 0)
    (small : 8*(K*r 0) ≤ a 0) :
    a 0 ≤ 4*(K*((H+1)*t)) := by
  have hsum := dyadic_sum r t half
  have hwin := summed_windows a r K H t step
  have hroot : sumPrefix r t+H*t ≤ 2*r 0+(H+1)*t := by
    rw [Nat.add_mul, Nat.one_mul]
    omega
  have hcharge : K*(sumPrefix r t+H*t) ≤ 2*(K*r 0)+K*((H+1)*t) := by
    calc
      K*(sumPrefix r t+H*t) ≤ K*(2*r 0+(H+1)*t) := Nat.mul_le_mul_left K hroot
      _ = 2*(K*r 0)+K*((H+1)*t) := by
        rw [Nat.mul_add]
        congr 1
        simp [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
  omega

/-- A terminal cubic base and a count of forced drops give a
finite multiplicative lower bound without real logarithms. -/
theorem multiplicative_frontier (a r m : Nat → Nat) (K H t b : Nat)
    (half : ∀ i < t, 2*r (i+1) ≤ r i+1)
    (step : ∀ i < t, a i ≤ a (i+1)+K*(r i+H))
    (drop : ∀ i < t, 16*m (i+1) ≤ m i)
    (traverse : 2*a t ≤ a 0)
    (small : 8*(K*r 0) ≤ a 0)
    (base : b ≤ m t) :
    a 0 ≤ 4*(K*((H+1)*t)) ∧ 16^t*b ≤ m 0 := by
  exact ⟨window_count a r K H t half step traverse small,
    Nat.le_trans (Nat.mul_le_mul_left (16^t) base) (iterated_drop m t drop)⟩

end LocalWindow109

#print axioms LocalWindow109.iterated_drop
#print axioms LocalWindow109.dyadic_sum
#print axioms LocalWindow109.summed_windows
#print axioms LocalWindow109.window_count
#print axioms LocalWindow109.multiplicative_frontier
