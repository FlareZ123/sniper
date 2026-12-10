import Std

namespace GMRPrivate92
-- X,Y are membership flags; A is allowed only when both flags are zero.
-- Previous X and current Y cannot both be one (the missing-product constraint).
def flags : List Bool := [false,true]
def weight (prev curr : Bool) : Nat :=
  ((flags.flatMap fun y => flags.map fun a => (y,a)).filter fun (y,a) =>
    !(prev && y) && !(a && (curr || y))).length

theorem transfer_entries : weight false false = 3 ∧ weight false true = 2 ∧
  weight true false = 2 ∧ weight true true = 1 := by decide +kernel

-- trace of powers of [[3,2],[2,1]]: a0=2, a1=4, a_{k+2}=4a_{k+1}+a_k.
def tr : Nat → Nat
  | 0 => 2
  | 1 => 4
  | k+2 => 4*tr (k+1)+tr k

theorem trace_recurrence (k : Nat) : tr (k+2)=4*tr (k+1)+tr k := by rfl

theorem trace_two : tr 2=18 ∧ tr 3=76 := by decide +kernel

theorem trace_lower (k : Nat) : 4*tr (k+1) ≤ tr (k+2) := by
  rw [trace_recurrence]; omega

theorem trace_step (k : Nat) : tr (k+4) ≤ 18*tr (k+2) := by
  have h := trace_lower k
  have h1 : tr (k+3) = 4*tr (k+2)+tr (k+1) := trace_recurrence (k+1)
  have h2 : tr (k+4) = 4*tr (k+3)+tr (k+2) := trace_recurrence (k+2)
  omega

-- A cycle of every positive length contributes at most 18^(length/2).
-- Squared version avoids reals and square roots entirely.
theorem trace_square_bound (k : Nat) (h : 0<k) : tr k * tr k ≤ 18^k := by
  match k with
  | 0 => omega
  | 1 => decide
  | 2 => decide
  | 3 => decide
  | k+4 =>
    have hp := trace_square_bound (k+2) (by omega)
    have ht := trace_step k
    have hm := Nat.mul_le_mul ht ht
    calc
      tr (k+4) * tr (k+4) ≤ (18*tr (k+2))*(18*tr (k+2)) := hm
      _ = (18*18)*(tr (k+2)*tr (k+2)) := by ac_rfl
      _ ≤ (18*18)*18^(k+2) := Nat.mul_le_mul_left _ hp
      _ = 18^(k+4) := by
        change (18*18)*18^(k+2) = 18^((k+2)+2)
        rw [Nat.pow_add 18 (k+2) 2]
        change (18*18)*18^(k+2) = 18^(k+2)*(18*18)
        ac_rfl
termination_by k

-- Exact cross-multiplied monotonicity used to prune all strict extensions.
-- rho=rn/rd bounds prefix improvement relative to baseline; s<=cap,
-- q>=qmin, t>=tmin. If qmin*tmin>=rho*cap*qprime, no improvement.
theorem prune_bound (rn rd cap qp s q t qmin tmin : Nat)
    (hs : s≤cap) (hq : qmin≤q) (ht : tmin≤t)
    (h : rn*cap*qp ≤ rd*qmin*tmin) : rn*s*qp ≤ rd*q*t := by
  calc
    rn*s*qp ≤ rn*cap*qp := Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ hs)
    _ ≤ rd*qmin*tmin := h
    _ ≤ rd*q*t := Nat.mul_le_mul (Nat.mul_le_mul_left _ hq) ht

-- A reduced path for groups through order 24 uses fewer than 24 strict
-- prefix additions. Even a conservative 24^26 bound is below 2^128.
theorem integer_capacity : 24^26 < 2^128 := by decide +kernel
#print axioms transfer_entries
#print axioms trace_recurrence
#print axioms trace_two
#print axioms trace_lower
#print axioms trace_step
#print axioms trace_square_bound
#print axioms prune_bound
#print axioms integer_capacity
end GMRPrivate92
