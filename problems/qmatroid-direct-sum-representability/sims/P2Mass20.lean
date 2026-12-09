import Std

def p2Mass20 (q : Int) : Int :=
  q^2 * (q-1) * (q+1) *
  (53*q^8 - 53*q^7 - 18*q^6 + 4*q^5 - 18*q^4 + 16*q^3 - 5*q^2 - 9*q + 18) / 144

theorem p2MassSmall20 : p2Mass20 2 = 465 ∧ p2Mass20 3 = 109296 ∧
  p2Mass20 4 = 4219570 ∧ p2Mass20 5 = 67851450 ∧
  p2Mass20 7 = 4243370600 := by decide

theorem p2MassPartition20 : (31000000 : Nat) + 21114750 + 10378800 + 376200 + 3089900 + 1741800 + 150000 = 67851450 := by decide

theorem p2FieldCoverage20 : (543260 : Nat) + 2712440 + 13169720 + 51426030 = 67851450 ∧
  (81328496 : Nat) + 405801140 + 1970488613 + 7698470490 = 10156088739 := by decide

#print axioms p2MassSmall20
#print axioms p2MassPartition20
#print axioms p2FieldCoverage20
