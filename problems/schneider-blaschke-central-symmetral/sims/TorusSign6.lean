import Std

/- Integer certificate for a lower Riemann sum. The integral comparison
   and support-Hessian derivation are in the accompanying manuscript. -/
def lowerCell (i : Nat) : Nat :=
  let a := 60 + i
  let b := a + 1
  (3*a^2 - 10000)*10^14 / (b^5 * (10000+b^2))

theorem lowerSum_exact : (List.range 90 |>.map lowerCell |>.sum) = 810119 := by decide

theorem lowerSum_strict : 800000 < (List.range 90 |>.map lowerCell |>.sum) := by decide

theorem comparison_margin : (34 : Nat) * 5 < 4 * 43 := by decide

#print axioms lowerSum_exact
#print axioms lowerSum_strict
#print axioms comparison_margin
