import Std

/-! Arithmetic kernels for the real-Gram and fixed-return obstructions.
The analytic/linear-algebraic reductions are in the manuscript. -/

namespace QuantumMemory93

/-- Odd rational numerator cannot be canceled by twice an odd-denominator rational. -/
theorem odd_cannot_cancel_twice (a b c d : Int)
    (ha : a % 2 = 1) (_hb : b % 2 = 1) (hd : d % 2 = 1) :
    a*d + 2*c*b ≠ 0 := by
  intro h
  have hmod := congrArg (fun z : Int => z % 2) h
  simp [Int.add_emod, Int.mul_emod, ha, hd] at hmod

/-- Numerator of an odd-denominator sum of even-numerator rationals is even. -/
theorem even_sum_numerator (a b c d : Int)
    (ha : a % 2 = 0) (hc : c % 2 = 0) :
    (a*d + c*b) % 2 = 0 := by
  simp [Int.add_emod, Int.mul_emod, ha, hc]

/-- The denominator of a periodic geometric series of ratio 2/3 is odd. -/
theorem period_denominator_odd (m : Nat) (hm : m > 0) :
    ((3 : Int)^m - (2 : Int)^m) % 2 = 1 := by
  cases m with
  | zero => omega
  | succ k =>
    simp [Int.pow_succ, Int.sub_emod, Int.mul_emod]
    induction k with
    | zero => decide
    | succ k ih => simpa [Int.pow_succ, Int.mul_emod] using ih

/-- A rational sum with a positive-power 2 factor and odd denominator is not 1. -/
theorem even_over_odd_ne_one (a b : Int) (m : Nat) (hm : m > 0)
    (hb : b % 2 = 1) : (2 : Int)^m * a ≠ b := by
  intro h
  cases m with
  | zero => omega
  | succ k =>
    have hmod := congrArg (fun z : Int => z % 2) h
    simp [Int.pow_succ, Int.mul_emod, hb] at hmod

/-- One step of the 2-adic denominator descent, represented without valuations:
if r=A/(2^k B), A,B odd, and c=C/D, D odd, then
(3r-c)/2 has odd numerator over 2^(k+1) B D. -/
theorem descent_numerator_odd (A B C D : Int) (k : Nat) (hk : k > 0)
    (hA : A % 2 = 1) (hD : D % 2 = 1) :
    (3*A*D - C*(2 : Int)^k*B) % 2 = 1 := by
  cases k with
  | zero => omega
  | succ j => simp [Int.pow_succ, Int.sub_emod, Int.mul_emod, hA, hD]

/-- The two projected masses from the tight-resolution proof cannot both be
strictly larger than 2/3; scaled integer form of the interval calculation. -/
theorem mass_interval (u v n : Nat) (hu : 3*u ≥ n) (hv : 3*v ≥ n)
    (h : u+v=n) : 3*u ≤ 2*n ∧ 3*v ≤ 2*n := by omega

end QuantumMemory93

#print axioms QuantumMemory93.odd_cannot_cancel_twice
#print axioms QuantumMemory93.even_sum_numerator
#print axioms QuantumMemory93.period_denominator_odd
#print axioms QuantumMemory93.even_over_odd_ne_one
#print axioms QuantumMemory93.descent_numerator_odd
#print axioms QuantumMemory93.mass_interval
