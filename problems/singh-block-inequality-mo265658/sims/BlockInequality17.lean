import Std

set_option maxRecDepth 20000
set_option maxHeartbeats 0
set_option exponentiation.threshold 1000

namespace BlockInequality17

-- The exact rational exponent p=281/100 makes these comparisons
-- equivalent to the two consecutive ratio tests at x=4 and x=5.
theorem ratio_at_four : 2^100 * 3^281 < (4:Nat)^281 := by decide
theorem ratio_at_five : (5:Nat)^281 < 2^100 * 4^281 := by decide

theorem ratio_growing (x : Nat) (hx : 5 ≤ x) :
    x^281 < 2^100 * (x-1)^281 := by
  have h : 4*x ≤ 5*(x-1) := by omega
  have hp := Nat.pow_le_pow_left h 281
  rw [Nat.mul_pow, Nat.mul_pow] at hp
  have hq := Nat.mul_lt_mul_of_pos_right ratio_at_five
    (Nat.pow_pos (n := 281) (show 0 < x-1 by omega))
  apply Nat.lt_of_mul_lt_mul_left (a := 4^281)
  calc
    4^281 * x^281 ≤ 5^281 * (x-1)^281 := hp
    _ < (2^100 * 4^281) * (x-1)^281 := hq
    _ = 4^281 * (2^100 * (x-1)^281) := by ac_rfl

theorem ratio_falling (x : Nat) (hx : 1 ≤ x) (h4 : x ≤ 4) :
    2^100 * (x-1)^281 < x^281 := by
  have h : x=1 ∨ x=2 ∨ x=3 ∨ x=4 := by omega
  rcases h with h | h | h | h <;> subst x <;> decide

def objective (d t : Nat) : Nat := 2^(100*t) * (d+1-t)^281

theorem objective_step (d t : Nat) :
    objective d (t+1) = 2^(100*t) * (2^100 * (d+1-t-1)^281) := by
  unfold objective
  rw [Nat.mul_add, Nat.pow_add]
  simp only [Nat.mul_one, Nat.sub_sub]
  rw [Nat.mul_assoc]

theorem objective_growing (d t : Nat) (hx : t+4 ≤ d) :
    objective d t < objective d (t+1) := by
  rw [objective_step]
  unfold objective
  exact Nat.mul_lt_mul_of_pos_left
    (ratio_growing (d+1-t) (by omega)) (Nat.pow_pos (by decide))

theorem objective_falling (d t : Nat) (hx : d ≤ t+3) (ht : t ≤ d) :
    objective d (t+1) < objective d t := by
  rw [objective_step]
  unfold objective
  exact Nat.mul_lt_mul_of_pos_left
    (ratio_falling (d+1-t) (by omega) (by omega)) (Nat.pow_pos (by decide))

-- A finite interval monotonicity lemma, used twice at the peak.
theorem interval_mono (f : Nat → Nat) (a b : Nat) (hab : a ≤ b)
    (h : ∀ i, a ≤ i → i < b → f i ≤ f (i+1)) : f a ≤ f b := by
  induction b with
  | zero =>
    have he : a=0 := by omega
    subst a
    exact Nat.le_refl _
  | succ b ih =>
    by_cases he : a=b+1
    · subst a; exact Nat.le_refl _
    · have h1 : a ≤ b := by omega
      have h2 := ih h1 (fun i hai hib => h i hai (by omega))
      exact Nat.le_trans h2 (h b h1 (by omega))

theorem interval_anti (f : Nat → Nat) (a b : Nat) (hab : a ≤ b)
    (h : ∀ i, a ≤ i → i < b → f (i+1) ≤ f i) : f b ≤ f a := by
  induction b with
  | zero =>
    have he : a=0 := by omega
    subst a
    exact Nat.le_refl _
  | succ b ih =>
    by_cases he : a=b+1
    · subst a; exact Nat.le_refl _
    · have h1 : a ≤ b := by omega
      have h2 := ih h1 (fun i hai hib => h i hai (by omega))
      exact Nat.le_trans (h b h1 (by omega)) h2

-- This is exactly the integer 100th-power maximization of 2^t*(d+1-t)^p.
theorem objective_peak (d k t : Nat) (hd : 1 ≤ d) (_hk : 2 ≤ k)
    (ht1 : 1 ≤ t) (htk : t ≤ k-1) (htd : t ≤ d+1) :
    objective d t ≤ objective d (min (k-1) (max 1 (d-3))) := by
  let m := min (k-1) (max 1 (d-3))
  change objective d t ≤ objective d m
  have hm1 : 1 ≤ m := by dsimp [m]; omega
  by_cases htm : t ≤ m
  · apply interval_mono (objective d) t m htm
    intro i hi1 hi2
    apply Nat.le_of_lt
    apply objective_growing
    dsimp [m] at hi2
    omega
  · have hmt : m ≤ t := by omega
    apply interval_anti (objective d) m t hmt
    intro i hi1 hi2
    apply Nat.le_of_lt
    apply objective_falling
    · dsimp [m] at hi1
      omega
    · omega

-- Arithmetic identity linking incidence counts to the original graph order.
theorem order_identity (n k c s u : Nat) (_hk : k ≥ 1)
    (h1 : n+k = u+1) (h2 : u=s+k+c-1) (hc : k+c ≥ 1) : n=c+s := by omega

-- A block of incidence degree t consumes t-1 of the total excess c-1;
-- all other internal blocks consume at least one, so the leaf bound follows.
theorem leaf_bound (k c t L r : Nat) (h1 : L+r=k) (hr : 1 ≤ r)
    (ht : 2 ≤ t) (h2 : (t-1)+(r-1) ≤ c-1) (hc : 1 ≤ c) :
    k+t ≤ c+L+1 := by omega

-- The leaf bound controls the maximum available private-vertex excess.
theorem excess_bound (n k c t L P : Nat) (h1 : n=c+L+P)
    (h2 : k+t ≤ c+L+1) : P ≤ n-k+1-t := by omega

#print axioms ratio_at_four
#print axioms ratio_at_five
#print axioms ratio_growing
#print axioms ratio_falling
#print axioms objective_step
#print axioms objective_growing
#print axioms objective_falling
#print axioms objective_peak
#print axioms order_identity
#print axioms leaf_bound
#print axioms excess_bound
end BlockInequality17
