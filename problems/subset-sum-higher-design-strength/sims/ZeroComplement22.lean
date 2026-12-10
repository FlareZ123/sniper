import Std
namespace ZeroComplement22

-- Twice the signed scalar numerator, so no rational arithmetic is hidden.
def twiceN (e phi a2 m l u : Int) : Int :=
  a2*(m-1)*(m-2)-phi*l*((e+2*u)*m-4*u-2*e*l)

def n1 (p M q b r : Int) := twiceN p (p-1) (r*(r+1)) (p*M) (p*q+b) (r+1)
def n2 (p M q b r : Int) := twiceN (p*p) (p*(p-1))
  (r*(r+1)+(p-1)*(p*b*b+2*b*(r+1))) M q (p*b+r+1)

theorem even_difference (p M q b : Int) :
  n2 p M q b (2*b)-n1 p M q b (2*b) =
  M*p*(p-1)*(2*q*(b*(p-2)+p-1)-b*(M*(3*b+2)-(b+p+2))) := by
  grind [n1,n2,twiceN]

theorem odd_difference (p M q c : Int) :
  n2 p M q (p-c) (p-2*c)-n1 p M q (p-c) (p-2*c) =
  M*p*(p-1)*(M*(2*p*c-3*c*c+1)+c*c-c*p+4*c-p-3-2*q*(c*(p-2)+1)) := by
  grind [n1,n2,twiceN]

theorem even_margin_identity (p M b : Int) :
  2*b*(M-1)*(b*(p-2)+p-1)-(p-1)*b*(M*(3*b+2)-(b+p+2)) =
    -b*((p+1)*b*M+b*(p-3)-p*(p-1)) := by grind

theorem odd_margin_identity (p M c : Int) :
  (p-1)*(M*(2*p*c-3*c*c+1)+c*c-c*p+4*c-p-3) -
  (c*(p-2)+1)*((p-2*c)*M-(2*p-2*c-1)) =
  M*(c*p*p-c*c*(p+1)+2*c-1)+(c-1)*p*p-c*c*(p-3)-4*c+2 := by grind

theorem even_inner_margin (p b H : Int) (hp : 5 <= p) (hb : 1 <= b) (hH : p+b <= H) :
    2*H < (p+1)*H+b*(p-3)-p*(p-1) := by
  have h1 : 0 < (p-1)*(H-p) := Int.mul_pos (by omega) (by omega)
  have h2 : 0 <= b*(p-3) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem odd_constant_margin (p c : Int) (hp : 5 <= p) (hc : 2 <= c) (hpc : 2*c <= p-1) :
    0 < (c-1)*p*p-c*c*(p-3)-4*c+2 := by
  have h1 := Int.mul_le_mul_of_nonneg_right (show c <= 2*(c-1) by omega) (show 0 <= p*p by exact Int.mul_nonneg (by omega) (by omega))
  have h2 := Int.mul_le_mul_of_nonneg_right hpc (show 0 <= c*(p-3) by exact Int.mul_nonneg (by omega) (by omega))
  have h3 : 0 < c*(4*p-11) := Int.mul_pos (by omega) (by omega)
  grind

theorem odd_coefficient_margin (p c : Int) (hp : 5 <= p) (hc : 2 <= c) (hpc : 2*c <= p-1) :
    p*p <= c*p*p-c*c*(p+1)+2*c-1 := by
  have h1 := Int.mul_le_mul_of_nonneg_right hpc (show 0 <= p+1 by omega)
  have h2 := Int.mul_le_mul_of_nonneg_left h1 (show 0 <= c by omega)
  have h3 := Int.mul_le_mul_of_nonneg_right hc (show 0 <= p*p+1 by have hpp := Int.mul_nonneg (show 0 <= p by omega) (show 0 <= p by omega); omega)
  grind

-- Binomial recurrence; only small exact evaluations used in base margins.
def C (n : Nat) : Nat → Nat
  | 0 => 1
  | k+1 => C n k * (n-k)/(k+1)

def margin1 (d p L cB : Nat) : Prop :=
  let m := d*L
  let c := L-L/p-1
  let a := C (d*(c+1)-1) c
  let b := C ((d-1)*L-2) cB
  m*m*p*p*L*L*b+7*m*m*m*a < 4*a*b

theorem base_first_13 : margin1 3 13 13 6 := by unfold margin1; decide
theorem base_first_11 : margin1 5 11 11 5 := by unfold margin1; decide
theorem base_first_5 : margin1 401 5 5 4 := by unfold margin1; decide
theorem base_first_7 : margin1 11 7 7 6 := by unfold margin1; decide

def margin2 (d p L scale : Nat) : Prop :=
  let c := L-L/p-1
  let a := C (d*(c+1)-1) c
  p^4*L*L+7*a < scale*a

theorem base_second_5_even : margin2 7 5 5 20 := by unfold margin2; decide
theorem base_second_7 : margin2 3 7 7 28 := by unfold margin2; decide
theorem base_second_11 : margin2 3 11 11 44 := by unfold margin2; decide
theorem base_second_5_odd : margin2 3 5 5 160 := by unfold margin2; decide
theorem large_first_base : 25^5*(4*4^12)+7*75^3*(4*3^17) < (4*3^17)*(4*4^12) := by decide
theorem large_second_base : 25^4*20+7*(4*3^19) < 20*(4*3^19) := by decide
theorem growth_base : 27^5 < 3*25^5 ∧ 27^3 < 4*25^3 ∧ 15^6 < 15*13^6 ∧
  15^3 < 4*13^3 ∧ 27^4 < 3*25^4 ∧ 13^5 < 15*11^5 := by decide

#print axioms even_difference
#print axioms odd_difference
#print axioms even_margin_identity
#print axioms odd_margin_identity
#print axioms even_inner_margin
#print axioms odd_constant_margin
#print axioms odd_coefficient_margin
#print axioms base_first_13
#print axioms base_first_11
#print axioms base_first_5
#print axioms base_first_7
#print axioms base_second_5_even
#print axioms base_second_7
#print axioms base_second_11
#print axioms base_second_5_odd
#print axioms large_first_base
#print axioms large_second_base
#print axioms growth_base
end ZeroComplement22
