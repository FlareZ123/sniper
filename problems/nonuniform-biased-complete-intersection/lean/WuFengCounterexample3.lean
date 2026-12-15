import Std

namespace WuFengCounterexample3

abbrev Mask := Fin 32

def bit (x : Mask) (i : Nat) : Bool := x.val.testBit i
def all : List Mask := List.finRange 32
def card (x : Mask) : Nat := (List.range 5).countP (bit x)
def interCard (x y : Mask) : Nat := (List.range 5).countP (fun i => bit x i && bit y i)
def coreCount (x : Mask) : Nat := (List.range 2).countP (bit x)
def tailCount (x : Mask) : Nat := ([2,3,4] : List Nat).countP (bit x)
def exampleFamily (x : Mask) : Bool :=
  (coreCount x == 2 && tailCount x >= 1) || (coreCount x == 1 && tailCount x == 3)
def f0 (x : Mask) : Bool := coreCount x == 2
def f1 (x : Mask) : Bool := (List.range 4).countP (bit x) >= 3
-- For p=(4/5,4/5,3/5,3/5,3/5), numerator with denominator 5^5.
def weight (x : Mask) : Nat :=
  (List.range 5).foldl (fun w i => w * (if i < 2 then (if bit x i then 4 else 1)
                                           else (if bit x i then 3 else 2))) 1
def mass (F : Mask -> Bool) : Nat := ((all.filter F).map weight).sum

theorem example_is_two_intersecting :
    ∀ x y : Mask, exampleFamily x = true -> exampleFamily y = true -> interCard x y >= 2 := by
  decide

theorem exact_measures :
    mass exampleFamily = 2088 ∧ mass f0 = 2000 ∧ mass f1 = 2040 := by
  decide

theorem strict_failure : mass exampleFamily > max (mass f0) (mass f1) := by
  decide

#print axioms example_is_two_intersecting
#print axioms exact_measures
#print axioms strict_failure

end WuFengCounterexample3
