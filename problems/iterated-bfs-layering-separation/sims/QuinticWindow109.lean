import Std

/-! Finite fifth-root envelope and window/drop accounting.
The graph, measure and analytic startup estimates are in the manuscript. -/
namespace QuinticWindow109

def sumPrefix (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => sumPrefix f n + f n

/-- A factor-16 drop of a fifth power fits a 3/5 contraction,
with the four-unit ceiling allowance for the integer root. -/
theorem fifth_root_envelope (m n r t : Nat)
    (drop : 16*n ≤ m) (bound : m ≤ r^5)
    (ceil_lower : (t-1)^5 < n) : 5*t ≤ 3*r+4 := by
  by_cases hn : 5*t ≤ 3*r+4
  · exact hn
  · have h : 3*r ≤ 5*(t-1) := by omega
    have hp := Nat.pow_le_pow_left h 5
    rw [Nat.mul_pow, Nat.mul_pow] at hp
    change 243*r^5 ≤ 3125*(t-1)^5 at hp
    omega

/-- Telescoping the ceiling-contracted root envelope. -/
theorem fifth_sum (r : Nat → Nat) (t : Nat)
    (contract : ∀ i < t, 5*r (i+1) ≤ 3*r i+4) :
    2*sumPrefix r t+5*r t ≤ 5*r 0+4*t := by
  induction t with
  | zero => simp [sumPrefix]
  | succ t ih =>
    have hp := ih (fun i hi => contract i (by omega))
    have hs := contract t (by omega)
    simp only [sumPrefix]
    omega

/-- Sum the rank cost of every local window. -/
theorem window_sum (a r : Nat → Nat) (K H t : Nat)
    (step : ∀ i < t, a i ≤ a (i+1)+K*(r i+H)) :
    a 0 ≤ a t+K*(sumPrefix r t+H*t) := by
  induction t with
  | zero => simp [sumPrefix]
  | succ t ih =>
    have hp := ih (fun i hi => step i (by omega))
    have hs := step t (by omega)
    simp only [sumPrefix, Nat.mul_succ, Nat.mul_add] at hp hs ⊢
    omega

/-- Traversing half the ranks with a small initial fifth-root budget
forces a number of drops linear in rank divided by the fixed overhead. -/
theorem fifth_window_count (a r : Nat → Nat) (K H t : Nat)
    (contract : ∀ i < t, 5*r (i+1) ≤ 3*r i+4)
    (step : ∀ i < t, a i ≤ a (i+1)+K*(r i+H))
    (traverse : 2*a t ≤ a 0)
    (small : 10*(K*r 0) ≤ a 0) :
    a 0 ≤ 4*(K*((H+2)*t)) := by
  have hsum := fifth_sum r t contract
  have hwin := window_sum a r K H t step
  have hr : 2*(sumPrefix r t+H*t) ≤ 5*r 0+2*((H+2)*t) := by
    rw [Nat.add_mul, Nat.mul_comm 2 t]
    omega
  have hcharge : 2*(K*(sumPrefix r t+H*t)) ≤ 5*(K*r 0)+2*(K*((H+2)*t)) := by
    calc
      2*(K*(sumPrefix r t+H*t)) = K*(2*(sumPrefix r t+H*t)) := by
        simp [Nat.mul_left_comm]
      _ ≤ K*(5*r 0+2*((H+2)*t)) := Nat.mul_le_mul_left K hr
      _ = 5*(K*r 0)+2*(K*((H+2)*t)) := by
        rw [Nat.mul_add]
        congr 1 <;> simp [Nat.mul_left_comm]
  omega

/-- Iterate the forced edge drops without invoking real logarithms. -/
theorem iterated_drop (m : Nat → Nat) (t : Nat)
    (drop : ∀ i < t, 16*m (i+1) ≤ m i) :
    16^t*m t ≤ m 0 := by
  induction t with
  | zero => simp
  | succ t ih =>
    have hp := ih (fun i hi => drop i (by omega))
    have hs := Nat.mul_le_mul_left (16^t) (drop t (by omega))
    rw [Nat.pow_succ, Nat.mul_assoc]
    exact Nat.le_trans hs hp

/-- The complete finite accounting statement. -/
theorem fifth_frontier (a r m : Nat → Nat) (K H t b : Nat)
    (contract : ∀ i < t, 5*r (i+1) ≤ 3*r i+4)
    (step : ∀ i < t, a i ≤ a (i+1)+K*(r i+H))
    (drop : ∀ i < t, 16*m (i+1) ≤ m i)
    (traverse : 2*a t ≤ a 0)
    (small : 10*(K*r 0) ≤ a 0)
    (base : b ≤ m t) :
    a 0 ≤ 4*(K*((H+2)*t)) ∧ 16^t*b ≤ m 0 := by
  exact ⟨fifth_window_count a r K H t contract step traverse small,
    Nat.le_trans (Nat.mul_le_mul_left (16^t) base) (iterated_drop m t drop)⟩

end QuinticWindow109

#print axioms QuinticWindow109.fifth_root_envelope
#print axioms QuinticWindow109.fifth_sum
#print axioms QuinticWindow109.window_sum
#print axioms QuinticWindow109.fifth_window_count
#print axioms QuinticWindow109.iterated_drop
#print axioms QuinticWindow109.fifth_frontier
