import Std.Tactic

namespace PrismAppell32

theorem series_constant : (81:Int)*256 = 27*12*64 := by decide
-- The coefficient of the negative-c square can lose at most 11q/16
-- since Q=q+1.
theorem negative_c_coefficient (q : Int) : 16*(q+1)-27*q = 16-11*q := by omega

theorem negative_c_square_identity (k Q q a C : Int) :
  64*(k+Q*a)*(k+Q*a)-27*q*(4*Q*a*a+3*C) =
  64*k*k-81*q*C+128*k*Q*a+4*Q*(16*Q-27*q)*a*a := by grind

theorem radius_constant : (36:Int)^2 > 2*25^2 := by decide
-- k>=32, q<=k/8 gives Q<=5k/32. The two criteria then follow.
theorem first_linear_constant : (49:Int)*5 < 16*16 := by decide

theorem second_linear_constant : (27:Int)^2*4 > 27*101 := by decide

#print axioms series_constant
#print axioms negative_c_coefficient
#print axioms negative_c_square_identity
#print axioms radius_constant
#print axioms first_linear_constant
#print axioms second_linear_constant
end PrismAppell32
