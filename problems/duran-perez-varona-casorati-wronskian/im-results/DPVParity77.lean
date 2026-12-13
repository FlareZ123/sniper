import Std

/-! Exact scalar identities underlying the DPV Conjecture 2.14 counterexample.
The positive-measure realization and geometric rank count are proved in prose. -/

def p2 (a x : Int) : Int := (x-a)*x-1

def p3 (a b x : Int) : Int := (x-b)*p2 a x-x

def p3prime (a b x : Int) : Int := 3*x*x-2*(a+b)*x+a*b-2

def w13 (a b x : Int) : Int := x*p3prime a b x-p3 a b x

theorem recurrence_polynomial (a b x : Int) :
    p3 a b x = x*x*x-(a+b)*x*x+(a*b-2)*x+b := by
  simp [p3,p2]; grind

theorem wronskian_polynomial (a b x : Int) :
    w13 a b x = 2*x*x*x-(a+b)*x*x-b := by
  simp [w13,p3prime,p3,p2]; grind

theorem parity_counterexample (x : Int) :
    w13 1 0 x = x*x*(2*x-1) := by
  rw [wronskian_polynomial]; grind

theorem kernel_entry_nonzero : (1 : Int) ≠ 0 := by decide

theorem one_root_case (x : Int) :
    w13 0 0 x = 2*x*x*x := by
  rw [wronskian_polynomial]; grind

theorem three_root_case :
    w13 5 (-1) (-1) < 0 ∧ w13 5 (-1) 0 > 0 ∧
    w13 5 (-1) 1 < 0 ∧ w13 5 (-1) 3 > 0 := by decide

#print axioms recurrence_polynomial
#print axioms wronskian_polynomial
#print axioms parity_counterexample
#print axioms one_root_case
#print axioms three_root_case
