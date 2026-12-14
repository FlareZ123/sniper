import Std

set_option warningAsError true

namespace GlobalTilt126

theorem j_identity (x : Int) :
  3*(x+1)*(6*x+4) = 2*(3*x+1)*(3*x+4)+4 := by grind

theorem mismatch_identity (x : Int) :
  (x+1)*(6*x+4)-(x+2)*(3*x+1) = 3*x*x+3*x+2 := by grind

theorem mismatch_margin (x : Int) (hx : 1 <= x) :
  2*((3*x+1)*(3*x+4)) <= 7*(3*x*x+3*x+2) := by
  have h : 0 <= (x-1)*(x-2) := by
    by_cases h1 : x=1
    · simp [h1]
    · exact Int.mul_nonneg (by omega) (by omega)
  grind

theorem correction_derivative (x c : Int) :
  (3-3*c)*(3*x+c)*(3*x+c+3) -
    ((3-3*c)*(3*x)+(3+c)*(3-2*c))*(6*x+2*c+3) =
  -(3-3*c)*9*x*x - 6*(3+c)*(3-2*c)*x +
    (3-3*c)*c*(c+3) - (3+c)*(3-2*c)*(2*c+3) := by grind

theorem low_middle_counts (w d : Nat) :
  w+d = w+d ∧ (w+2)+d = (w+d)+2 ∧
  w+(d+2)=(w+d)+2 := by grind

theorem boundary_counts (w d : Nat) (hd : 1 <= d) :
  (w+2)+(d-1)=w+d+1 ∧ w+(d+1)=w+d+1 := by grind

theorem count_bump (m c : Nat) :
  c <= c+2-(if c=m then 1 else 0) := by grind

theorem general_margin_numerator (x A C : Int) :
  (x+A)*(2*x+C+1)-(x+A+1)*(x+C) = x*x+A*x+A-C := by grind

theorem bulk_margin (x C : Int) (hC : 1 <= C) (hx : 4*(C+1) <= x) :
  (x+C)*(x+C+1) <= 2*(x+2*C+1)*x := by
  have h1 : x+C+1 <= 2*x := by omega
  have h2 : x+C <= x+2*C+1 := by omega
  have h3 : 0 <= x+C := by omega
  have h4 : 0 <= 2*x := by omega
  have h5 := Int.mul_le_mul_of_nonneg_left h1 h3
  have h6 := Int.mul_le_mul_of_nonneg_right h2 h4
  have h7 := Int.le_trans h5 h6
  grind

#print axioms general_margin_numerator
#print axioms bulk_margin
#print axioms j_identity
#print axioms mismatch_identity
#print axioms mismatch_margin
#print axioms correction_derivative
#print axioms low_middle_counts
#print axioms boundary_counts
#print axioms count_bump
end GlobalTilt126
