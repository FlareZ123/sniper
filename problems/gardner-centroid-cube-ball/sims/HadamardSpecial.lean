import Std
set_option exponentiation.threshold 512
set_option maxRecDepth 10000
namespace GardnerHadamardSpecial
theorem h4Base : (37/25 : Rat)^4 < (157/50)^2 / 2 := by grind
theorem h4Radical : 2^73 * 7^5 * 25^168 < 36^168 := by decide
theorem h4Final : 36*64*112 < 37*63*111 := by decide
theorem h8Base : (42/25 : Rat)^8 < 2*(157/50)^4/3 := by grind
theorem h8Radical : 2^141 * 7^9 * 100^240 < 163^240 := by decide
theorem h8Final : 25*64*112*163 < 42*63*111*100 := by decide
#print axioms h4Base
#print axioms h4Radical
#print axioms h4Final
#print axioms h8Base
#print axioms h8Radical
#print axioms h8Final
end GardnerHadamardSpecial
