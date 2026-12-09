import Std

namespace ScalarCarryConic35

def H (x : Int) : Int := (x+23)%47-23
def raw (x : Nat) : Int :=
  H (22*(x:Int)+2) - 2*H (21*(x:Int)+2) + H (20*(x:Int)+2)
def P : List Nat := [8,10,15,17,19,22,24,26,28,33,35,37]
def N : List Nat := [1,12,14,16,21,23,25,27,30,32,34,39]
def sign (x : Nat) : Int :=
  (if P.contains x then 1 else 0) - (if N.contains x then 1 else 0)

theorem signed_row : ∀ x : Fin 47, raw x.val = 47*sign x.val := by decide
theorem support : (P++N).Nodup ∧ (P++N).all (fun x => 0<x && x<47)=true := by decide
theorem balance : P.length=12 ∧ N.length=12 ∧ P.sum%47=N.sum%47 := by decide
theorem padding : P.length≤22 ∧ P.length≤49-22 := by decide
theorem conic : (12*2^2 : Nat)%47=1 := by decide

#print axioms signed_row
#print axioms support
#print axioms balance
#print axioms padding
#print axioms conic
end ScalarCarryConic35
