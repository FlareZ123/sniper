import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace SigmaSubcubic105

abbrev expCheck (a b num den : Nat) : Prop :=
  a < b ∧ den * (2*b*b-a*a) < num * 2*b*(b-a)

abbrev rateCheck (num den n d p q : Nat) : Prop :=
  q * (256*den^3)^n * (27*num)^d > p * (243*num^3)^n * (16*den)^d

abbrev treeRateCheck (n d : Nat) : Prop :=
  -- c = (3/4)/(7606/10000) = 3750/3803.
  3750^2 * (256*3750)^n * (27*3803)^d >
    9 * 3803^2 * (243*3803)^n * (16*3750)^d

theorem exp4 : expCheck 37183385769293960479426189
  797343750000000000000000000 21 20 := by decide

theorem exp6 : expCheck 21861199960726465650549979493
  1674023203125000000000000000000 77 76 := by decide

theorem exp8 : expCheck 94925998346242142127149428679012396311
  22578913377811202343750000000000000000000 237 236 := by decide

theorem g6Ordinary : rateCheck 77 76 80 0 25 9 ∧
  rateCheck 77 76 6 2 25 9 := by decide

theorem g6Strong : rateCheck 77 76 171 0 9 1 ∧
  rateCheck 77 76 5 4 9 1 := by decide

theorem g6Labeled : rateCheck 77 76 108 0 4 1 ∧
  rateCheck 77 76 25 2 4 1 := by decide

theorem g8Ordinary : rateCheck 237 236 30 0 25 9 ∧
  rateCheck 237 236 8 2 25 9 := by decide

theorem g8Labeled : rateCheck 237 236 36 0 4 1 ∧
  rateCheck 237 236 9 2 4 1 := by decide

theorem g8Strong : rateCheck 237 236 56 0 9 1 ∧
  rateCheck 237 236 29 2 9 1 := by decide

theorem g10Strong : treeRateCheck 62 0 ∧ treeRateCheck 55 1 ∧
  treeRateCheck 48 2 ∧ treeRateCheck 41 3 ∧ treeRateCheck 10 4 := by decide

theorem mixedRate : (256*76^3)^10 * (77*20)^2 >
  (243*77^3)^10 * (76*21)^2 := by decide

theorem threeColorLower : 8^9 > 3600*3^9 := by decide

#print axioms exp4
#print axioms exp6
#print axioms exp8
#print axioms g6Ordinary
#print axioms g6Strong
#print axioms g6Labeled
#print axioms g8Ordinary
#print axioms g8Labeled
#print axioms g8Strong
#print axioms g10Strong
#print axioms mixedRate
#print axioms threeColorLower

end SigmaSubcubic105
