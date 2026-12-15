import Std

theorem weighted_margin :
  (2*4.488 : Rat)-4.56-(2*3.141593*4.48801+39.51)*(0.2342)^2
    -39.51*1.04*(0.2342)^2/(4.56-1.04) > 0.06 := by grind

theorem two_block_margin :
  ((4.56 : Rat)-4.36)*(4.56-1.5)>0.54 := by grind

theorem corner_ratio_identity (a b c : Rat) (h : c*c=a*a+b*b) :
  (a+b-c)*(a+b+c)=2*a*b := by grind

#print axioms weighted_margin
#print axioms two_block_margin
#print axioms corner_ratio_identity
