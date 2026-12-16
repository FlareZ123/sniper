import Std

namespace Mass204DirectIncidence14

def totalOnePoints (e : Nat) : Nat := 12 + 18 * e

def upperDoubleLines (e : Nat) : Nat :=
  (307 + 13 * totalOnePoints e) / 18

def pairUpper (e : Nat) : Nat :=
  upperDoubleLines e * (upperDoubleLines e - 1) / 2

def pairLower (e : Nat) : Nat := 55 * totalOnePoints e

def allLowExcessContradictions : Bool :=
  (List.range 9).all fun e => decide (pairUpper e < pairLower e)

theorem all_e_le_eight_contradictions :
    allLowExcessContradictions = true := by
  decide

def rows : List (Nat × Nat × Nat × Nat × Nat) :=
  (List.range 9).map fun e =>
    (e, totalOnePoints e, upperDoubleLines e, pairUpper e, pairLower e)

theorem exact_table : rows = [
    (0,12,25,300,660),
    (1,30,38,703,1650),
    (2,48,51,1275,2640),
    (3,66,64,2016,3630),
    (4,84,77,2926,4620),
    (5,102,90,4005,5610),
    (6,120,103,5253,6600),
    (7,138,116,6670,7590),
    (8,156,129,8256,8580)
  ] := by
  decide

#print axioms all_e_le_eight_contradictions
#print axioms exact_table

end Mass204DirectIncidence14
