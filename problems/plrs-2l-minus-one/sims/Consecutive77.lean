import Std

theorem six_obstruction (k : Int) (hk : k ≥ 6) : (k-2)*(k-3) > 2*(k-1) := by
  have h : 0 ≤ (k-6)*(k-1) := Int.mul_nonneg (by omega) (by omega)
  calc
    (k-2)*(k-3) = (k-6)*(k-1)+2*(k-1)+2 := by grind
    _ > 2*(k-1) := by omega

theorem four_even_threshold (a : Int) :
    let A := 2*a
    A*(A-1)+A*(A+2)*(A+3)+A*(A+1)*(A+3)+A*(A+1)*(A+2)
      = 2*(A*(A+1)*(3*a+5)) := by
  dsimp; grind

theorem four_odd_threshold (a : Int) :
    let A := 2*a+1
    A*(A-1)+A*(A+2)*(A+3)+2*A*(A+1)*(A+2)
      = 2*(3*A*(a+1)*(A+3)) := by
  dsimp; grind

theorem four_even_witness (a : Int) :
    let A := 2*a
    let n := A*(A+1)*(3*a+5)
    n = A*((A+1)*(3*a+5)) ∧
    n = (A+1)*(A*(3*a+5)) ∧
    n-4 = (A+2)*(6*a*a+7*a-2) ∧
    n-3 = (A+3)*(6*a*a+4*a-1) := by
  dsimp; grind

theorem four_odd_witness (a : Int) :
    let A := 2*a+1
    let n := 3*A*(a+1)*(A+3)
    n = A*(3*(a+1)*(A+3)) ∧
    n = (A+1)*(3*A*(a+2)) ∧
    n = (A+3)*(3*A*(a+1)) ∧
    n-3 = (A+2)*(6*a*a+12*a+3) := by
  dsimp; grind

theorem three_h2_witness (a : Int) :
    2*a*(a+1)-4 = (a+2)*(2*a-2) := by grind

#print axioms six_obstruction
#print axioms four_even_threshold
#print axioms four_odd_threshold
#print axioms four_even_witness
#print axioms four_odd_witness
#print axioms three_h2_witness
