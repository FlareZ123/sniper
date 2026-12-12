import Std

namespace JacobiGamma120

/-- Rising factorial for exact rational parameters. -/
def rising (x : Rat) : Nat → Rat
  | 0 => 1
  | n+1 => rising x n * (x + (n : Rat))

/-- A positive base has strictly positive rising factorials. -/
theorem rising_pos (x : Rat) (hx : 0 < x) (n : Nat) : 0 < rising x n := by
  induction n with
  | zero => simp [rising] <;> decide
  | succ n ih =>
    rw [rising]
    apply Rat.mul_pos ih
    have hn : (0 : Rat) ≤ (n : Rat) := by exact_mod_cast Nat.zero_le n
    grind

/-- Sign of a rising factorial in the initial negative factors. -/
theorem signed_rising_pos (d : Rat) (n : Nat) (h : (n : Rat) - 1 < d) :
    0 < (-1 : Rat)^n * rising (-d) n := by
  induction n with
  | zero => simp [rising] <;> decide
  | succ n ih =>
    have hn : (n : Rat) < d := by
      push_cast at h
      grind
    have hprev : (n : Rat) - 1 < d := by grind
    have hp := ih hprev
    have hf : 0 < d - (n : Rat) := by grind
    rw [rising, Rat.pow_succ]
    calc
      _ = ((-1 : Rat)^n * rising (-d) n) * (d - (n : Rat)) := by grind
      _ > 0 := Rat.mul_pos hp hf

/-- The first positive factor, after j+1 negative factors for j<d<j+1.
    This is the endpoint derivative sign used at the first failing degree j+3. -/
theorem first_failing_endpoint_sign (d : Rat) (j : Nat)
    (hl : (j : Rat) < d) (hu : d < (j : Rat)+1) :
    0 < (-1 : Rat)^(j+1) * rising (-d) (j+2) := by
  have hh : ((j+1 : Nat) : Rat)-1 < d := by push_cast; grind
  have hp := signed_rising_pos d (j+1) hh
  have hf : 0 < -d + ((j+1 : Nat) : Rat) := by push_cast; grind
  rw [rising]
  calc
    _ = ((-1 : Rat)^(j+1) * rising (-d) (j+1)) * (-d + ((j+1 : Nat) : Rat)) := by grind
    _ > 0 := Rat.mul_pos hp hf

/-- Exact sign of every coefficient in the Pfaff-transformed Jensen
    polynomial when j < d < j+1: initial alternation, then constant sign. -/
theorem pfaff_sign (d : Rat) (j n : Nat)
    (hl : (j : Rat) < d) (hu : d < (j : Rat)+1) :
    0 < (-1 : Rat)^(min n (j+1)) * rising (-d) n := by
  induction n with
  | zero => simp [rising] <;> decide
  | succ n ih =>
    by_cases h : n < j+1
    · have hmin : min (n+1) (j+1) = n+1 := Nat.min_eq_left (by omega)
      rw [hmin]
      apply signed_rising_pos
      push_cast
      have hn : n ≤ j := by omega
      have hn' : (n : Rat) ≤ (j : Rat) := by exact_mod_cast hn
      grind
    · have hn : j+1 ≤ n := by omega
      have hmin : min n (j+1) = j+1 := Nat.min_eq_right hn
      have hmin' : min (n+1) (j+1) = j+1 := Nat.min_eq_right (by omega)
      rw [hmin] at ih
      rw [hmin', rising]
      have hn' : ((j+1 : Nat) : Rat) ≤ (n : Rat) := by exact_mod_cast hn
      have hf : 0 < -d+(n : Rat) := by push_cast at hn'; grind
      calc
        _ = ((-1 : Rat)^(j+1) * rising (-d) n) * (-d+(n : Rat)) := by grind
        _ > 0 := Rat.mul_pos ih hf

/-- Quadratic Jensen discriminant, after multiplying by positive c²(c+1). -/
theorem quadratic_discriminant_numerator (a c : Rat) :
    4*a*a*(c+1) - 4*a*(a+1)*c = 4*a*(a-c) := by grind

/-- Differential equation coefficient identity for a hypergeometric polynomial.
    If C_(k+1)/C_k=(N-k)(a+k)/((k+1)(c+k)), then the coefficient
    of z^k in z(1+z)J'' + [c+(a-N+1)z]J' - NaJ vanishes. -/
theorem ode_coefficient (N k a c u v : Rat)
    (h : (k+1)*(c+k)*v = (N-k)*(a+k)*u) :
    (k+1)*(c+k)*v + (k*(k-1)+(a-N+1)*k-N*a)*u = 0 := by grind

/-- Nonnegative integer offset produces a finite Euler-factor product. -/
theorem rising_shift_identity (c : Rat) (n j : Nat) :
    rising c (n+j) = rising c n * rising (c+(n : Rat)) j := by
  induction j with
  | zero => simp [rising] <;> decide
  | succ j ih =>
    rw [Nat.add_succ, rising, ih, rising]
    push_cast
    grind

#print axioms rising_pos
#print axioms signed_rising_pos
#print axioms first_failing_endpoint_sign
#print axioms pfaff_sign
#print axioms quadratic_discriminant_numerator
#print axioms ode_coefficient
#print axioms rising_shift_identity

end JacobiGamma120
