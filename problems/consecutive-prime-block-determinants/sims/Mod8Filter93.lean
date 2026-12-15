import Std

namespace Mod8Filter93

def qr2 (n : Nat) : Bool := n % 8 == 1 || n % 8 == 7

def plusOK (e k : Nat) : Bool :=
  (qr2 (1 + 2 * e * k) == (k % 2 == 0)) && qr2 (1 + 2 * e * (k + 1))

def minusOK (e k : Nat) : Bool :=
  qr2 (1 + 2 * e * k) &&
    (qr2 (1 + 2 * e * (k + 1)) == (k % 2 == 1))

theorem plus_e1_none : ∀ k : Fin 4, plusOK 1 k.val = false := by decide

theorem plus_e3_exact : ∀ k : Fin 4,
    plusOK 3 k.val = (k.val == 0 || k.val == 3) := by decide

theorem minus_e1_exact : ∀ k : Fin 4,
    minusOK 1 k.val = (k.val == 0 || k.val == 3) := by decide

theorem minus_e3_none : ∀ k : Fin 4, minusOK 3 k.val = false := by decide

#print axioms plus_e1_none
#print axioms plus_e3_exact
#print axioms minus_e1_exact
#print axioms minus_e3_none

end Mod8Filter93
