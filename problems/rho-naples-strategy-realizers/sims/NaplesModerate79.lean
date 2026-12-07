import Std

namespace NaplesModerate79

/-- Factorial, defined locally because the installed toolchain is standard-library only. -/
def fact : Nat -> Nat
  | 0 => 1
  | n+1 => (n+1) * fact n

/-- Numerator of the Lagrange coefficient at degree k+1:
    h (h+k+1)^k / (k+1)!. -/
def btNum (h k : Nat) : Nat := h * (h + k + 1)^k

/-- Equality of two non-reduced rational presentations, by cross multiplication. -/
def FracEq (a b c d : Nat) : Prop := a * d = c * b

theorem fact_pos (n : Nat) : 0 < fact n := by
  induction n with
  | zero => decide
  | succ n ih => simp [fact]; omega

theorem fact_succ (n : Nat) : fact (n+1) = (n+1) * fact n := rfl

/-- Numerator of the Boltzmann-weighted Borel--Tanner coefficient, with a
formal natural activity r in place of the analytic radius R. -/
def btWeightNum (h k r : Nat) : Nat := btNum h k * r^(k+1)

/-- Exact adjacent-degree ratio for
h(h+k)^(k-1) R^k/k!, cross-multiplied so no division is hidden.
The statement is an algebraic certificate for the coefficient ratio; it does
not formalize Lagrange inversion or any asymptotic/local-limit argument. -/
theorem borel_tanner_weight_adjacent (h k r : Nat) :
    FracEq (btWeightNum h (k+1) r * ((k+2) * btNum h k)) (fact (k+2))
           (btWeightNum h k r * (r * btNum h (k+1))) (fact (k+1)) := by
  simp [FracEq, btWeightNum, btNum, fact, Nat.add_assoc, Nat.add_comm,
    Nat.add_left_comm, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm, Nat.pow_succ]

end NaplesModerate79

#print axioms NaplesModerate79.fact_pos
#print axioms NaplesModerate79.borel_tanner_weight_adjacent
