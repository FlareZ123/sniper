import Std

namespace Agent12

/-- Denominator and numerator of a finite causal Laplace sum. -/
def plusDen (z : Rat) (l : List (Rat × Rat)) : Rat :=
  (l.map fun ac => z + ac.1).prod

def minusDen (z : Rat) (l : List (Rat × Rat)) : Rat :=
  (l.map fun ac => z - ac.1).prod

def lapSum (z : Rat) (l : List (Rat × Rat)) : Rat :=
  (l.map fun ac => ac.2 / (z+ac.1)).sum

def lapNum (z : Rat) : List (Rat × Rat) → Rat
  | [] => 0
  | ac :: l => ac.2 * plusDen z l + (z+ac.1) * lapNum z l

/-- Exact cancellation of every causal pole before dividing by the
anticausal denominator. Repetitions and arbitrary coefficients allowed. -/
theorem laplace_numerator (z : Rat) (l : List (Rat × Rat))
    (h : ∀ ac ∈ l, z+ac.1 ≠ 0) :
    plusDen z l * lapSum z l = lapNum z l := by
  induction l with
  | nil => simp [plusDen, lapSum, lapNum]
  | cons ac l ih =>
    have h0 := h ac (List.mem_cons_self)
    have h1 : ∀ x ∈ l, z+x.1 ≠ 0 := fun x hx => h x (List.mem_cons_of_mem _ hx)
    have ih := ih h1
    change ((z+ac.1)*plusDen z l)*(ac.2/(z+ac.1)+lapSum z l) = _
    rw [Rat.mul_add]
    have hh : ((z+ac.1)*plusDen z l)*(ac.2/(z+ac.1)) = ac.2*plusDen z l := by
      calc
        _ = plusDen z l * ((ac.2/(z+ac.1))*(z+ac.1)) := by grind
        _ = _ := by rw [Rat.div_mul_cancel h0, Rat.mul_comm]
    rw [hh, Rat.mul_assoc, ih]
    rfl

/-- Denominator clearing gives the precise anti-causal rational numerator. -/
theorem anticausal_quotient (z : Rat) (l : List (Rat × Rat))
    (h : ∀ ac ∈ l, z+ac.1 ≠ 0)
    (hm : minusDen z l ≠ 0) :
    (lapSum z l * plusDen z l / minusDen z l) * minusDen z l = lapNum z l := by
  rw [Rat.div_mul_cancel hm, Rat.mul_comm (lapSum z l), laplace_numerator z l h]

/-- Squared moduli of i*xi-a and i*xi+a coincide (over rational real/imag
coordinates). This is the unit-modulus all-pass factor arithmetic. -/
theorem factor_equal_modulus (xi a : Rat) :
    (-a)*(-a)+xi*xi = a*a+xi*xi := by
  grind

/-- Critical exponent for s>=1: with tau=2/(1+s), s*tau>=1.
Multiplication-cleared rational form, avoiding division by zero. -/
theorem critical_sum_exponent (s : Rat) (hs : 1 ≤ s) : 1+s ≤ 2*s := by
  grind

#print axioms laplace_numerator
#print axioms anticausal_quotient
#print axioms factor_equal_modulus
#print axioms critical_sum_exponent
end Agent12
