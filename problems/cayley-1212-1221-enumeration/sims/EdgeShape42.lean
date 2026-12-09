import Std
namespace EdgeShape42

theorem lower_step (t i : Int) :
  (2*t+1-i)*(2*t-i) - 4*t*(t+1-i) = i*(i-1)-2*t := by grind

theorem upper_step (t i : Int) :
  (2*t+i+2)*(2*t+i+1) - 4*(t+1)*(t+i+1) = i*(i-1)-2*(t+1) := by grind

theorem u_correction (t h : Int) :
  4*(t+1)*(t-h+1) - (2*t+2-h)*(2*t+1-h) = 2*(t+1)-h*(h+1) := by grind

theorem lower_normalized_step (t h A : Int) :
  let B := A-h*(h+1)
  (A*t+A+B)*(2*t-h+1)*(2*t-h+2) - (A*t+B)*2*(2*t+1)*(t-h+2) =
  h*(t*(A*(h-5)+4*(h+1))+(h-2)*(2*A-(h+1)*(h+1))) := by
  dsimp
  grind

theorem lower_normalized_positive (t h A : Int)
    (ht : 0 < t) (hh : 5 ≤ h) (ha : 0 ≤ A) (ha2 : (h+1)*(h+1) ≤ 2*A) :
  0 < h*(t*(A*(h-5)+4*(h+1))+(h-2)*(2*A-(h+1)*(h+1))) := by
  have p1 : 0 ≤ A*(h-5) := Int.mul_nonneg ha (by omega)
  have p2 : 0 < t*(A*(h-5)+4*(h+1)) := Int.mul_pos ht (by omega)
  have p3 : 0 ≤ (h-2)*(2*A-(h+1)*(h+1)) := Int.mul_nonneg (by omega) (by omega)
  exact Int.mul_pos (by omega) (by omega)

theorem upper_factor (t j : Int) (hj : 0 < j) :
  (2*t+j)*(t+1+j) < (2*(t+1)+j)*(t+j) := by
  have id : (2*(t+1)+j)*(t+j) - (2*t+j)*(t+1+j) = j := by grind
  omega

theorem exp_bound_one (i : Int) (hi : 3 ≤ i) :
  2*((i+1)*(i+2)+4) ≤ 3*(i*(i+1)+4) := by
  have hn := Int.mul_nonneg (a := i) (b := i-3) (by omega) (by omega)
  have id : 3*(i*(i+1)+4)-2*((i+1)*(i+2)+4)=i*(i-3) := by grind
  omega

theorem exp_bound_two (i : Int) (hi : 4 ≤ i) :
  2*((i+1)*(i+2)+2) ≤ 3*(i*(i+1)+2) := by
  have hn := Int.mul_nonneg (a := i-4) (b := i+1) (by omega) (by omega)
  have id : 3*(i*(i+1)+2)-2*((i+1)*(i+2)+2)=(i-4)*(i+1)+2 := by grind
  omega

#print axioms lower_step
#print axioms upper_step
#print axioms u_correction
#print axioms lower_normalized_step
#print axioms lower_normalized_positive
#print axioms upper_factor
#print axioms exp_bound_one
#print axioms exp_bound_two
end EdgeShape42
