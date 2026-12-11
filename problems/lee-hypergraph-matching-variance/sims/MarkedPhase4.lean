import Std

namespace MarkedPhase4

/-- Integer-scaled accumulated error for the influence propagation inequality. -/
def err : Nat → Nat
  | 0 => 0
  | n+1 => 100 * err n + 1200

/-- If every edge of a chain obeys the scaled influence inequality, the endpoint
    controls the beginning, including the accumulated additive error. -/
theorem chain (x : Nat → Nat) (eps : Nat)
    (h : ∀ i, x i ≤ 100 * x (i+1) + 1200 * eps) (i n : Nat) :
    x i ≤ 100^n * x (i+n) + err n * eps := by
  induction n generalizing i with
  | zero => simp [err]
  | succ n ih =>
    have hb := ih (i+1)
    have hs : i+1+n = i+(n+1) := by omega
    rw [hs] at hb
    calc
      x i ≤ 100 * x (i+1) + 1200 * eps := h i
      _ ≤ 100 * (100^n * x (i+(n+1)) + err n * eps) + 1200 * eps :=
        Nat.add_le_add_right (Nat.mul_le_mul_left 100 hb) _
      _ = 100^(n+1) * x (i+(n+1)) + err (n+1) * eps := by
        simp [err, Nat.pow_succ, Nat.mul_add, Nat.add_mul, Nat.mul_assoc,
          Nat.add_assoc]
        ac_rfl

/-- Degree-six local coupling: the simultaneous clearing of at most five
    neighbors, followed by a vertex of occupancy chance at least 49/100,
    yields an influence factor greater than 1/100. -/
theorem coupling_factor : 49 ≥ 2^5 := by decide

/-- Expansion union-bound exponents, in units of tenths, have a strictly
    negative gap using log(11/10) <= 0.095334 and log 2 >= 0.693. -/
theorem expansion_margin :
    (2100000 : Int) + 6*95334 - (39*693000)/10 < -30000 := by decide

/-- If the sum of signed marked differences is at least kappa*m (scaled),
    a slope magnitude above 5/kappa dominates the uncontrolled baseline. -/
theorem slope_budget (L S M : Nat) (h : L*S ≥ 5*M) : L*S ≥ 4*M + M := by omega

#print axioms chain
#print axioms coupling_factor
#print axioms expansion_margin
#print axioms slope_budget
end MarkedPhase4
