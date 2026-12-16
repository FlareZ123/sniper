import Std
namespace EdgeRatio42
theorem lower_ratio_numerator (t i : Int) :
  2*(t-i) = (2*t-i-1)-(i-1) := by grind
theorem product_log_numerator (t j : Int) :
  2*(t+j)-(2*t+j)=j := by grind
theorem upper_component_comparison (t j i : Int) (ht : 0 < t)
    (hj : 0 < j) (hji : j ≤ i) :
    j*(t+i+1) < (i+1)*(2*t+j) := by
  have p : 0 < t*(2*(i+1)-j) := Int.mul_pos ht (by omega)
  have id : (i+1)*(2*t+j)-j*(t+i+1)=t*(2*(i+1)-j) := by grind
  omega
theorem lower_factor_log_numerator (t j : Int) :
  2*(2*t-j)-2*(2*t-2*j+2)=2*(j-2) := by grind
theorem separated_lower_bound (i : Int) (hi : 32 ≤ i) :
    4*i*(i-1) < 5*(i*i-2*i-1) := by
  have p : 0 ≤ (i-32)*(i+26) := Int.mul_nonneg (by omega) (by omega)
  have id : 5*(i*i-2*i-1)-4*i*(i-1)=(i-32)*(i+26)+827 := by grind
  omega
theorem early_cutoff_bound (i u : Int) (hi : 32 ≤ i)
    (hu : 4*u ≤ i*i+3) : 10*(u+i+1) ≤ 3*i*i := by
  have p : 0 ≤ (i-32)*(i+12) := Int.mul_nonneg (by omega) (by omega)
  have id : i*i-20*i-35=(i-32)*(i+12)+349 := by grind
  have id2 : 3*i*i=3*(i*i) := by grind
  rw [id2]
  omega
theorem derivative_budget (i t : Int) (hi : 32 ≤ i) (ht : i*i ≤ 4*t) :
    6*i < t := by
  have p : 0 ≤ i*(i-32) := Int.mul_nonneg (by omega) (by omega)
  have id : i*i = i*(i-32)+32*i := by grind
  omega
theorem ratio_mix_identity (a b w wp ap bp : Rat) :
    w*ap+(1-w)*bp+wp*(a-b) = w*ap+(1-w)*bp+wp*a-wp*b := by grind
theorem product_order_transfer (a b p q : Int) (_ha : 0 < a) (hb : 0 < b)
    (h : a ≤ b) (h2 : p < q) (hp : 0 < p) : a*p < b*q := by
  have h3 : 0 ≤ (b-a)*p := Int.mul_nonneg (by omega) (by omega)
  have h4 : 0 < b*(q-p) := Int.mul_pos hb (by omega)
  have id : b*q-a*p=(b-a)*p+b*(q-p) := by grind
  omega
#print axioms lower_ratio_numerator
#print axioms product_log_numerator
#print axioms upper_component_comparison
#print axioms lower_factor_log_numerator
#print axioms separated_lower_bound
#print axioms early_cutoff_bound
#print axioms derivative_budget
#print axioms ratio_mix_identity
#print axioms product_order_transfer
end EdgeRatio42
