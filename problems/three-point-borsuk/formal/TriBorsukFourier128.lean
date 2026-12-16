import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 0

def chooseFast (n k : Nat) : Nat :=
  (List.range k).foldl (fun c j => c * (n-j) / (j+1)) 1

def B92 : Nat := 2 * chooseFast 91 22
def D92 : Nat := chooseFast 92 46
def W92 : Nat := 91*89*87

theorem B92value : B92 = 1405832534930541053700 := by decide
theorem D92value : D92 = 410795449442059149332177040 := by decide
theorem quarticShift (y : Int) :
  (y+16)^4-8*(y+16)^3-344*(y+16)^2+16*(y+16)+64796 =
  y^2*((y+28)^2+24)-752*y+9756 := by grind

theorem quarticSquare (y : Int) :
  3232*(y^4+56*y^3+808*y^2-752*y+9756-9580) =
  3232*(y^4+56*y^3)+(1616*y-752)^2+3328 := by grind

theorem quarticConstant : 9580*1000 >= 147*64792 := by decide
theorem smallCorrelation : 1000*(2*91-25) > 147*2*91 := by decide
theorem colorBound92 : 5948*1000*(15*D92+B92*W92) < 147*D92*W92 := by decide
theorem dim92 : 92*(92-1)/2 = 4186 ∧ 4186+1<5949 := by decide

#print axioms B92value
#print axioms D92value
#print axioms quarticShift
#print axioms quarticSquare
#print axioms quarticConstant
#print axioms smallCorrelation
#print axioms colorBound92
#print axioms dim92
