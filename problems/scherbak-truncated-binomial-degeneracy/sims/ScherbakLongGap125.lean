import Std

namespace ScherbakLongGap125

-- Exact arithmetic used in the all-last-gap, b>=64 theorem.
-- Products of the rational ratios at b=64, with denominators kept explicit.
def cpNum : Nat -> Nat
  | 0 => 1
  | 1 => 1
  | j+2 => cpNum (j+1) * 67 * (64-(j+2))
def cpDen : Nat -> Nat
  | 0 => 1
  | 1 => 1
  | j+2 => cpDen (j+1) * 65 * (65+(j+2))
def dwNum (j : Nat) : Nat := (j-2) * cpNum (j-1)
def dwDen (j : Nat) : Nat := cpDen (j-1)
def dwGt (j p q : Nat) : Prop := p * dwDen j < q * dwNum j
instance (j p q : Nat) : Decidable (dwGt j p q) := by unfold dwGt; infer_instance

theorem pair34 : dwGt 3 19 20 ∧ dwGt 4 19 20 := by decide
theorem pair56 : dwGt 5 47 20 ∧ dwGt 6 47 20 := by decide
theorem pair78 : dwGt 7 14 5 ∧ dwGt 8 14 5 := by decide
theorem pair_sum : (3 : Nat)*2*20 < 19+47+4*14 := by decide

-- For r_j(b)=(b+3)(b-j)/((b+1)(b+j+1)), write 1-r_j as
-- ((2j-1)b+4j+1)/((b+1)(b+j+1)).  Its derivative numerator is negative.
theorem derivative_identity (b j : Int) :
  (2*j-1)*(b+1)*(b+j+1)-((2*j-1)*b+4*j+1)*(2*b+j+2)
    = -((2*j-1)*b^2)-2*(4*j+1)*b-(2*j^2+8*j+3) := by grind

theorem derivative_negative (b j : Int) (hb : 0 <= b) (hj : 2 <= j) :
  (2*j-1)*(b+1)*(b+j+1)-((2*j-1)*b+4*j+1)*(2*b+j+2) < 0 := by
  rw [derivative_identity]
  have hb2 : 0 <= b^2 := by
    rw [show b^2 = b*b by grind]
    exact Int.mul_nonneg hb hb
  have hj0 : 0 <= j := by omega
  have hj2 : 0 <= j^2 := by
    rw [show j^2 = j*j by grind]
    exact Int.mul_nonneg hj0 hj0
  have ha : 0 <= (2*j-1)*b^2 := Int.mul_nonneg (by omega) hb2
  have hc : 0 <= (2*(4*j+1))*b := Int.mul_nonneg (by omega) hb
  omega

-- b>=64 implies 3 sqrt(2(b+1))/(2b) <= 2/7 by squaring.
theorem outer_tail_square (b : Int) (hb : 64 <= b) : 882*(b+1) <= 16*b^2 := by
  have h0 : 0 <= b-64 := by omega
  have h2 : 0 <= (b-64)^2 := by
    rw [show (b-64)^2 = (b-64)*(b-64) by grind]
    exact Int.mul_nonneg h0 h0
  have he : 16*b^2-882*(b+1) = 16*(b-64)^2+1166*(b-64)+8206 := by grind
  omega

-- Clear denominators of the scalar tail estimates and beta bound.
theorem p_lower_large : (2:Int)*7-2*3 = 8 := by decide
theorem p_lower_small : ((2:Int)*4-3)*4*3 = 3*4*5 := by decide
theorem p_lower_large_floor : (8:Int)*7*3 = 21*8 := by decide
theorem sqrt_two_bound : (7:Int)^2 < 2*5^2 := by decide
theorem ratio_large : (56+(2*65+1)*5 : Int)*9 < 2*65*56 := by decide
theorem ratio_middle : (16+3*65 : Int)*9 < 2*65*16 := by decide
theorem ratio_small : (34:Int)*9 < 2*195 := by decide

-- (x-2/9)(5/4+2x)+(49/100)(1+x)
-- has coefficients 2, 583/450, 191/900; its discriminant is negative.
theorem beta_coefficient : (5:Int)*225-4*100+49*9 = 2*583 := by decide
theorem beta_constant : (49:Int)*18-5*100 = 2*191 := by decide
theorem beta_discriminant : (583:Int)^2-8*191*225 = -3911 := by decide

#print axioms pair34
#print axioms pair56
#print axioms pair78
#print axioms pair_sum
#print axioms derivative_identity
#print axioms derivative_negative
#print axioms outer_tail_square
#print axioms p_lower_large
#print axioms p_lower_small
#print axioms p_lower_large_floor
#print axioms sqrt_two_bound
#print axioms ratio_large
#print axioms ratio_middle
#print axioms ratio_small
#print axioms beta_coefficient
#print axioms beta_constant
#print axioms beta_discriminant
end ScherbakLongGap125
