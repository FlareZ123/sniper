import Std
namespace TriplePlane24Agent89

theorem tripleBudget (P U E : Nat) (hP : 38 <= P) (hU : U <= 17)
    (hE : P <= U+E) : 21 <= E := by omega

theorem foreignPairBudget (P U E eW eOther s : Nat)
    (hP : 38 <= P) (_hU : U <= 17) (hE : E <= 24)
    (hW : P = U+eW) (hS : U+s <= 17) (h : eOther+eW <= E+s) :
    eOther <= 3 := by omega

theorem profileTwo (r l h : Nat) (h1 : r+l+h=17) (h2 : l+2*h=11) :
    6<=r ∧ r<=11 ∧ l=23-2*r := by omega
theorem profileTwoEmpty (r l h : Nat) (h1 : r+l+h+1=17)
    (h2 : l+2*h+3=11) : 8<=r ∧ r<=12 ∧ l=24-2*r := by omega
theorem profileThree (r l h : Nat) (h1 : r+l+h=17) (h2 : l+2*h=10) :
    7<=r ∧ r<=12 ∧ l=24-2*r := by omega

def plus (a d : Fin 17) : Nat := (a.val+d.val)%17
def minus (a d : Fin 17) : Nat := (a.val+17-d.val)%17
def total (a d : Fin 17) : Nat := a.val+8*plus a d+8*minus a d

theorem tripleHeavyResidues : ∀ a d : Fin 17,
    total a d = 68 ∨ total a d = 85 →
    a.val <= 13 ∧ plus a d <= 13 ∧ minus a d <= 13 := by decide

theorem tripleHeavyCount : ∀ a d : Fin 17,
    total a d = 51 → a.val <= 11 ∧ plus a d <= 11 ∧ minus a d <= 11 := by decide

theorem orbitMass (k : Int) (z : Int) (hlo : -2 <= z) (hhi : z <= 1) :
    8*k+z ≠ 51 := by omega

#print axioms tripleBudget
#print axioms foreignPairBudget
#print axioms profileTwo
#print axioms profileTwoEmpty
#print axioms profileThree
#print axioms tripleHeavyResidues
#print axioms tripleHeavyCount
#print axioms orbitMass
end TriplePlane24Agent89
