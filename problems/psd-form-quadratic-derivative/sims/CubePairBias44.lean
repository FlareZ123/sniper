import Std
set_option maxHeartbeats 0
namespace CubePairBias44

theorem triangleIdentity (a b c : Rat) :
  c*(a*a+b*b-c*c)+b*(a*a+c*c-b*b)+a*(b*b+c*c-a*a)-2*a*b*c =
  (a+b-c)*(a+c-b)*(b+c-a) := by grind

theorem rowBounds : (2:Rat)*2*2 < 9 ∧ (1:Rat)+2=3 ∧ (1:Rat)-3 = -2 := by decide +kernel

theorem budgets : (32:Rat)-27-3=2 ∧ (16:Rat)*27/29+1<16 ∧ (16:Rat)*24/29+2<16 ∧ (16:Rat)*21/29+4<16 := by decide +kernel

#print axioms triangleIdentity
#print axioms rowBounds
#print axioms budgets
end CubePairBias44
