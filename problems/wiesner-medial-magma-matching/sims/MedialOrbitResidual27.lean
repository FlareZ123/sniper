import Std

namespace MedialOrbitResidual27

def p (y : Rat) : Rat := 1 - (5/2)*y + y^3
def F (y : Rat) : Rat := 2/y + y^2*(p y)^2
def minY6 (g k : Rat) : Rat := (1+1/g)^3 / (k/g)^2

theorem bb3 : minY6 3 1 > (5/2 : Rat)^3 := by decide +kernel
theorem bb7 : minY6 7 2 > (5/2 : Rat)^3 := by decide +kernel
theorem bb8 : minY6 8 2 > (5/2 : Rat)^3 := by decide +kernel
theorem bb11 : minY6 11 3 > (5/2 : Rat)^3 := by decide +kernel
theorem bb12 : minY6 12 3 > (5/2 : Rat)^3 := by decide +kernel
theorem bb13 : minY6 13 3 > (5/2 : Rat)^3 := by decide +kernel
theorem bb14 : minY6 14 3 > (5/2 : Rat)^3 := by decide +kernel
theorem bb15 : minY6 15 3 > (5/2 : Rat)^3 := by decide +kernel
theorem bbLarge : (4 : Rat)^2 > (5/2 : Rat)^3 := by decide +kernel

theorem y2 : minY6 2 1 > (77/50 : Rat)^6 := by decide +kernel
theorem y6 : minY6 6 2 > (77/50 : Rat)^6 := by decide +kernel
theorem y10 : minY6 10 3 > (77/50 : Rat)^6 := by decide +kernel
theorem scalar77 : F (77/50) > 5/2 := by decide +kernel

theorem y9 : minY6 9 3 > (38/25 : Rat)^6 := by decide +kernel
theorem scalar1521 : F (1521/1000) > 5/2 := by decide +kernel
theorem owner9 : (200/27 : Rat)/(1521/1000)^4 + (38/25)^2*(p (38/25))^2 > 5/2 := by decide +kernel

theorem monotoneFDerivativeMargin : (3 : Rat)*(5/8)^2 > 8/9 := by decide +kernel

#print axioms bb3
#print axioms bb7
#print axioms bb8
#print axioms bb11
#print axioms bb12
#print axioms bb13
#print axioms bb14
#print axioms bb15
#print axioms bbLarge
#print axioms y2
#print axioms y6
#print axioms y10
#print axioms scalar77
#print axioms y9
#print axioms scalar1521
#print axioms owner9
#print axioms monotoneFDerivativeMargin
end MedialOrbitResidual27
