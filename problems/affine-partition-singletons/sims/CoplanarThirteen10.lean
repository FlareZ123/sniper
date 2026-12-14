import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace Coplanar10

def residues : List Nat := List.range 17
def isSquare (x : Nat) : Bool := [0,1,2,4,8,9,13,15,16].contains (x%17)
def eval (b c d x : Nat) : Nat := (((x*x+b)*x+c)*x+d)%17
def isMonicSquare (b c d : Nat) : Bool := c == 0 && d == (9*b%17)^2%17
def quarticCheck : Bool := residues.all fun b => residues.all fun c =>
  residues.all fun d =>
    isMonicSquare b c d || !(residues.all fun x => isSquare (eval b c d x))

theorem depressed_quartic_checked : quarticCheck = true := by decide +kernel
theorem k7_capacity : 3*8 > 7*6/2 ∧ 17*7-(4*17+9)=7*6 ∧ 64>7*8 := by decide +kernel

#print axioms depressed_quartic_checked
#print axioms k7_capacity
end Coplanar10
