import Std
/-! Finite algebraic checks for the rotation-specific pivot gap. The real
matrix estimates and permutation rectangles are proved in the manuscript. -/
def eta : Rat := 1/256
def eps : Rat := eta^4/11
def gap : Rat := 3*eps/8
def rectErr : Rat := 1/32 + 25*eta/2
def quasiLoss : Rat := (3/4+3*rectErr/2+2*eta^2)/(1-eta)-1/8

theorem constants : eta = 1/256 ∧ eps = 1/47244640256 ∧
    gap = 3/377957122048 ∧ rectErr = 41/512 ∧
    quasiLoss = 24433/32640 := by decide +kernel

theorem strictGap : 0 < gap ∧ quasiLoss < 3/4-gap ∧
    (183/83 : Rat) < 9/4-gap := by decide +kernel

theorem transferScalars : (3/4-gap : Rat)+7/8+3 < 5 ∧
    (2* (7/8 : Rat)+3) < 5 := by decide +kernel

def badCount (a b c : Bool) : Nat := a.toNat+b.toNat+c.toNat
theorem inversionParity (a b c : Bool) :
    (badCount a b c % 2 = 0) → (badCount a b c = 0 ∨ badCount a b c = 2) := by
  cases a <;> cases b <;> cases c <;> decide

def switch (a x y : Bool) : Bool := a ^^ x ^^ y
def path2 (a b c : Bool) : Nat := if badCount a b c == 2 then 1 else 0
def countSwitched (a b c : Bool) : Nat :=
  ([false,true].flatMap fun x => [false,true].flatMap fun y => [false,true].map fun z =>
    path2 (switch a x y) (switch b x z) (switch c y z)).foldl (·+·) 0
theorem switchThreeQuarters (a b c : Bool) :
    badCount a b c % 2 = 0 → countSwitched a b c = 6 := by
  cases a <;> cases b <;> cases c <;> decide

#print axioms constants
#print axioms strictGap
#print axioms transferScalars
#print axioms inversionParity
#print axioms switchThreeQuarters
