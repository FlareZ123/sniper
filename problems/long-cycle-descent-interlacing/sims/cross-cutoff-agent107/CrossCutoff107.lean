import Std
namespace CrossCutoff107
-- Unreduced positive-denominator fractions. Every asserted comparison also
-- tests denominator positivity; no floating or native decision procedure.
structure Q where
  num : Int
  den : Int
  deriving Repr

def q (n d : Int) : Q := ⟨n,d⟩
def plus (a b : Q) : Q := q (a.num*b.den+b.num*a.den) (a.den*b.den)
def neg (a : Q) : Q := q (-a.num) a.den
def minus (a b : Q) : Q := plus a (neg b)
def mul (a b : Q) : Q := q (a.num*b.num) (a.den*b.den)
def div (a b : Q) : Q := q (a.num*b.den) (a.den*b.num)
def pow (a : Q) : Nat → Q | 0 => q 1 1 | n+1 => mul a (pow a n)
def lt (a b : Q) : Bool := decide (0 < a.den ∧ 0 < b.den ∧ a.num*b.den < b.num*a.den)
def le (a b : Q) : Bool := decide (0 < a.den ∧ 0 < b.den ∧ a.num*b.den ≤ b.num*a.den)
infixl:65 " +q " => plus
infixl:65 " -q " => minus
infixl:70 " *q " => mul
infixl:70 " /q " => div

def one : Q := q 1 1
def smLo (j : Nat) : Q := q (if j=2 then 83 else if j=3 then 93 else if j=4 then 96 else 97) 100
def smHi (_ : Nat) : Q := q 101 100
def delta (j : Nat) : Q := pow (q 5 (4*(Int.ofNat j))) 5
def lo (large : Bool) (j : Nat) : Q := if large then one -q delta j else smLo j
def hi (large : Bool) (j : Nat) : Q := if large then one +q delta j else smHi j
def incLo (a b : Bool) (j : Nat) : Q :=
  q (Int.ofNat (j+1)) 1 *q lo a (j+1) /q hi b (j+1) -q q (Int.ofNat j) 1 *q hi a j /q lo b j
def incHi (a b : Bool) (j : Nat) : Q :=
  q (Int.ofNat (j+1)) 1 *q hi a (j+1) /q lo b (j+1) -q q (Int.ofNat j) 1 *q lo a j /q hi b j

def checkInc (a b : Bool) (j : Nat) : Bool :=
  lt (q 1 4) (incLo a b j) && le (incLo a b j) (incHi a b j) && lt (incHi a b j) (q 5 3)

def checkFar (a b : Bool) : Bool :=
  lt (q 7 12) (incLo a b 4) && lt (incHi a b 4) (q 3 2)

theorem increments23 : [false,true].all (fun a => [false,true].all (fun b => checkInc a b 2)) = true := by decide
theorem increments34 : [false,true].all (fun a => [false,true].all (fun b => checkInc a b 3)) = true := by decide
theorem increments45 : [false,true].all (fun a => [false,true].all (fun b => checkInc a b 4 && checkFar a b)) = true := by decide

theorem derivativeLower : lt (q 7 12) ((one -q q 5 16) /q (one +q q 1 16)) = true := by decide
theorem derivativeUpper : lt (((one +q q 1 16) /q (one -q q 1 16)) *q (one +q q 4 16 /q (one -q q 1 16))) (q 3 2) = true := by decide

def a : Q := q 1 50
def adverse : Q := (a *q (one +q pow a 2) +q q 2 1 *q pow a 2 *q (q 2 1 -q pow a 2)) /q pow (one -q pow a 2) 2

theorem adverseUpper : lt adverse (q 11 500) = true := by decide
theorem smallModeMargin : lt (q 11 10 *q q 5 3 *q (q 2 50 +q q 11 500)) (q 83 100 *q q 1 4) = true := by decide
theorem largeModeMargin : lt (q 11 10 *q (q 3 2 *q q 2 7 +q q 5 3 *q q 11 500)) (q 15 16 *q q 7 12) = true := by decide

-- The Cauchy tail bound 54 * 4 * 3^21 * (3/4)^129 < 1/1000.
-- Integer cross multiplication is the literal statement of the inequality.
theorem cauchyTail : 216 * (3:Int)^21 * 3^129 * 1000 < 4^129 := by decide

#print axioms increments23
#print axioms increments34
#print axioms increments45
#print axioms derivativeLower
#print axioms derivativeUpper
#print axioms adverseUpper
#print axioms smallModeMargin
#print axioms largeModeMargin
#print axioms cauchyTail
end CrossCutoff107
