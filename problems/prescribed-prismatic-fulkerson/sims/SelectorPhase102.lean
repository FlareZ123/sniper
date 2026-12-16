import Std

namespace SelectorPhase102

-- A, B, C, D are numbered 0,1,2,3. True has boundary pairing Y.
def mate (v : Bool) (x : Nat) : Nat :=
  if v then (if x = 0 then 3 else if x = 3 then 0 else if x = 1 then 2 else 1)
  else (if x = 0 then 1 else if x = 1 then 0 else if x = 2 then 3 else 2)

def childMate (a b : Bool) (x : Nat) : Nat :=
  if x < 4 then mate a x else 4 + mate b (x - 4)

-- AND gluing: C1-C2, D1-D2; external terminals A1,B1,B2,A2.
def wire (x : Nat) : Option Nat :=
  if x = 2 then some 6 else if x = 6 then some 2
  else if x = 3 then some 7 else if x = 7 then some 3 else none

def trace (a b : Bool) (fuel x : Nat) : Nat :=
  match fuel with
  | 0 => 8
  | n+1 => let y := childMate a b x
           match wire y with
           | none => y
           | some z => trace a b n z

theorem andA (a b : Bool) : trace a b 8 0 = (if a && b then 4 else 1) := by
  cases a <;> cases b <;> decide

theorem andB (a b : Bool) : trace a b 8 1 = (if a && b then 5 else 0) := by
  cases a <;> cases b <;> decide

theorem andC (a b : Bool) : trace a b 8 5 = (if a && b then 1 else 4) := by
  cases a <;> cases b <;> decide

theorem andD (a b : Bool) : trace a b 8 4 = (if a && b then 0 else 5) := by
  cases a <;> cases b <;> decide

-- NOT by exchanging external terminal names B and D.
def swapBD (x : Nat) : Nat := if x = 1 then 3 else if x = 3 then 1 else x

theorem notTrace (a : Bool) (x : Fin 4) :
    swapBD (mate a (swapBD x.val)) = mate (!a) x.val := by
  cases a <;> decide +revert

-- At most S/2 selector components, since each component has >=2 labels.
theorem linearBudget (L k S c : Nat)
    (hk : k <= 2*L) (hc : 1 <= c) (hS : S <= 8*L+4) (hcs : 2*c <= S) :
    4*L+S+4*(2*L-k)+4*(c-1) <= 36*L-4*k+8 := by omega

theorem andLinearBudget (k S c : Nat)
    (hc : 1 <= c) (hS : S <= 8*k+4) (hcs : 2*c <= S) :
    4*k+S+4*k+4*(c-1) <= 32*k+8 := by omega

-- The three neutral dummy cycles multiply the number of crossing unions by 8.
theorem threeBits (a b c : Nat) : ((a+b)+c) * 8 = 8*a+8*b+8*c := by omega

#print axioms andA
#print axioms andB
#print axioms andC
#print axioms andD
#print axioms notTrace
#print axioms linearBudget
#print axioms andLinearBudget
#print axioms threeBits
end SelectorPhase102
