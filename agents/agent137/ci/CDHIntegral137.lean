import Std

/- Fixed-point lower rectangle certificate for the C2 slope.
   Analytic bridge: p=pi in (157/50,22/7), h=1/512;
   exp(-22/(7*512)) >= 1-x+x^2/2-x^3/6.
   The real integral and first-zero derivative are justified in prose. -/
namespace CDHIntegral137

def B : Nat := 1000000000
def Q : Nat := 993880408
def n : Nat := 512

def state : Nat -> Nat × Nat
  | 0 => (B, 0)
  | k+1 =>
    let (e,s) := state k
    let e' := e * Q / B
    (e', s + e' * n^3 / (n^2 + (k+1)^2)^2)

-- The exact rational exponential bound uses the lower Taylor cubic.
theorem q_lower : Q * (6 * 1792^3) <
    B * (6 * 1792^3 - 6 * 11 * 1792^2 + 3 * 11^2 * 1792 - 11^3) := by decide

theorem q_positive : 0 < Q := by decide
theorem b_positive : 0 < B := by decide

theorem step_exp (k : Nat) : (state (k+1)).1 * B ≤ (state k).1 * Q := by
  change ((state k).1 * Q / B) * B ≤ (state k).1 * Q
  exact Nat.div_mul_le_self _ _

theorem exponential_guard (k : Nat) : (state k).1 * B^k ≤ B * Q^k := by
  induction k with
  | zero => simp [state]
  | succ k ih =>
    rw [Nat.pow_succ, Nat.pow_succ]
    calc
      (state (k+1)).1 * (B^k * B) = ((state (k+1)).1 * B) * B^k := by ac_rfl
      _ ≤ ((state k).1 * Q) * B^k := by
        exact Nat.mul_le_mul_right _ (step_exp k)
      _ = ((state k).1 * B^k) * Q := by ac_rfl
      _ ≤ (B * Q^k) * Q := by exact Nat.mul_le_mul_right _ ih
      _ = B * (Q^k * Q) := by ac_rfl

def increment (k : Nat) : Nat := (state (k+1)).1 * n^3 / (n^2 + (k+1)^2)^2

theorem step_sum (k : Nat) : (state (k+1)).2 = (state k).2 + increment k := by
  rfl

theorem rectangle_guard (k : Nat) : increment k * (n^2 + (k+1)^2)^2 ≤ (state (k+1)).1 * n^3 := by
  exact Nat.div_mul_le_self _ _

-- Both the state and the returned sum are computed only by natural division.
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem exact_sum : (state 1536).2 = 255237256 := by decide

theorem slope_lower : 26 * 200 * B < 25 * (157 * B + 200 * (state 1536).2) := by
  rw [exact_sum]
  decide

#print axioms q_lower
#print axioms step_exp
#print axioms exponential_guard
#print axioms step_sum
#print axioms rectangle_guard
#print axioms exact_sum
#print axioms slope_lower
end CDHIntegral137
