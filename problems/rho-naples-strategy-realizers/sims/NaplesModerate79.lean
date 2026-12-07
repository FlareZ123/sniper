import Std

namespace NaplesModerate79

/-- Factorial, defined locally because the installed toolchain is standard-library only. -/
def fact : Nat -> Nat
  | 0 => 1
  | n+1 => (n+1) * fact n

/-- Numerator of the Lagrange coefficient at degree k+1:
    h (h+k+1)^k / (k+1)!. -/
def btNum {R : Type} [CommSemiring R] (h k : Nat) : R :=
  (h : R) * ((h + k + 1 : Nat) : R)^k

/-- Numerator of the Boltzmann-weighted coefficient, with activity r. -/
def btWeightNum {R : Type} [CommSemiring R] (h k : Nat) (r : R) : R :=
  btNum h k * r^(k+1)

/-- Equality of two non-reduced rational presentations, by cross multiplication. -/
def CrossEq {R : Type} [Mul R] (a b c d : R) : Prop := a * d = c * b

theorem fact_pos (n : Nat) : 0 < fact n := by
  induction n with
  | zero => decide
  | succ n ih => simp [fact]; omega

theorem fact_succ (n : Nat) : fact (n+1) = (n+1) * fact n := rfl

/-- Exact adjacent-degree Borel--Tanner coefficient ratio, cross-multiplied
in every commutative semiring (hence also for real Boltzmann activity r).
This checks only the algebraic ratio; it does not formalize Lagrange inversion
or any asymptotic/local-limit argument. -/
theorem borel_tanner_weight_adjacent {R : Type} [CommSemiring R]
    (h k : Nat) (r : R) :
    CrossEq (btWeightNum h (k+1) r * ((k+2 : Nat) * btNum h k))
      (fact (k+2) : R)
      (btWeightNum h k r * (r * btNum h (k+1)))
      (fact (k+1) : R) := by
  simp [CrossEq, btWeightNum, btNum, fact, Nat.add_assoc, Nat.add_comm,
    Nat.add_left_comm, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm, Nat.pow_succ]

end NaplesModerate79

#print axioms NaplesModerate79.fact_pos
#print axioms NaplesModerate79.borel_tanner_weight_adjacent
