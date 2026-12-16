import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace SigmaSubcubicFull105

abbrev expCheck (a b num den : Nat) : Prop :=
  a < b ∧ den * (2*b*b-a*a) < num * 2*b*(b-a)

theorem exp11 : expCheck 48896329397824078752177349
  2192695312500000000000000000 1023 1000 := by decide

theorem exp22 : expCheck 30885812525375239838169931000871
  4386538657617187500000000000000000 10071 10000 := by decide

-- Both alternatives in the minimum defining C4 must exceed one.
theorem c4Both :
  9*(237*20)^2*(237*76)^2*(237*10000)^2 >
    8*(236*21)^2*(236*77)^2*(236*10071)^2 ∧
  9*(237*20)^2*(237*1000)*(237*10000)^2 >
    8*(236*21)^2*(236*1023)*(236*10071)^2 := by decide

theorem c6LessOne :
  33^2*(237*76)^6*(237*10000)^3 <
    32^2*(236*77)^6*(236*10071)^3 := by decide

theorem effectiveRate :
  25^2*(256*236^3)^2*33^2*(237*76)^6*(237*10000)^3 >
    26^2*(243*237^3)^2*32^2*(236*77)^6*(236*10071)^3 := by decide

theorem deficiencyFactor : 3*(27*237) > 5*(16*236) := by decide

theorem cubicThreshold : 26^22*100^2 > 25^22*151^2 := by decide

theorem cubicP3 : 8^7 > 906*3^7 := by decide

theorem coefficientThreshold : 5436*(24*151-36*100) = 36*24*151 := by decide

#print axioms exp11
#print axioms exp22
#print axioms c4Both
#print axioms c6LessOne
#print axioms effectiveRate
#print axioms deficiencyFactor
#print axioms cubicThreshold
#print axioms cubicP3
#print axioms coefficientThreshold

end SigmaSubcubicFull105
