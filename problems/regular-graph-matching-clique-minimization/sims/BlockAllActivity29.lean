import Std
namespace BlockAllActivity29

-- Algebra of the positive-saddle L coefficient after integration.
theorem offset_coefficient (b v : Rat) (h : (1+b)*v=1) :
    b*b*v-b*(1+3*b)*v/2+b*b/4 = -b/2+b*b/4 := by grind

theorem offset_square_cancels (b v : Rat) (h : (1+b)*v=1) :
    -(1+b)/2+(1+b)*(1+b)*v/2=0 := by grind

theorem cut_coefficient (b v : Rat) (h : (1+b)*v=1) :
    b*b*(1-v)=b*b*b*v := by grind

theorem capacity_decomposition (c a l r j : Rat) :
    c*l+a*(r+j/2)=c*(l+2*r)+(a-2*c)*r+a*j/2 := by grind

theorem capacity_positive (c a l r j : Rat) (hc : 0 < c) (ha : 2*c < a)
    (hl : 0 <= l+2*r) (hr : 0 <= r) (hj : 0 <= j) :
    0 <= c*l+a*(r+j/2) := by
  have h1 : 0 <= c*(l+2*r) := Rat.mul_nonneg (by grind) hl
  have h2 : 0 <= (a-2*c)*r := Rat.mul_nonneg (by grind) hr
  have h3 : 0 <= a*j := Rat.mul_nonneg (by grind) hj
  have he := capacity_decomposition c a l r j
  grind

theorem small_activity_tail :
    (64:Rat)^4*(1/2^24)/(16*(1-64/2^24)) < 1/8 := by decide +kernel

theorem tail_positive_gap : (1:Rat)/6-(1/2)*(1/8)>0 := by decide +kernel

theorem signed_cut (r : Rat) (h : r < 1) :
    -2*(2*(1/(1-r))*(-r/(1-r)))=4*r/((1-r)*(1-r)) := by grind

#print axioms offset_coefficient
#print axioms offset_square_cancels
#print axioms cut_coefficient
#print axioms capacity_decomposition
#print axioms capacity_positive
#print axioms small_activity_tail
#print axioms tail_positive_gap
#print axioms signed_cut
end BlockAllActivity29
