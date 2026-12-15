import Std

namespace HighCategory14

-- Parity of v_p(n) for positive n <= 20; six divisions are more than enough.
def parity (p : Nat) : Nat → Nat → Bool
  | 0, _ => false
  | fuel + 1, n =>
    if n > 0 && n % p == 0 then !(parity p fuel (n / p)) else false

def normGate (a b : Nat) : Bool :=
  ([2, 5, 11, 17] : List Nat).all (fun p => parity p 6 a == parity p 6 b)

theorem gap15 : ∀ i : Fin 14,
    normGate (i.val + 1) (14 - i.val) = true → i.val = 2 ∨ i.val = 11 := by decide

theorem gap21 : ∀ i : Fin 20,
    normGate (i.val + 1) (20 - i.val) = true → i.val = 8 ∨ i.val = 11 := by decide

theorem nonzeroPairShift : ∀ h : Fin 3,
    ∃ x : Fin 3, x.val ≠ 0 ∧ (x.val + h.val) % 3 ≠ 0 := by decide

theorem commonOppositeResidue : ∀ a b : Fin 3,
    ∃ x : Fin 3, (a.val + x.val) % 3 ≠ 0 ∧ (b.val + x.val) % 3 ≠ 0 := by decide

theorem gap21Residues : (9 : Nat) % 5 ≠ 12 % 5 := by decide

#print axioms gap15
#print axioms gap21
#print axioms nonzeroPairShift
#print axioms commonOppositeResidue
#print axioms gap21Residues

end HighCategory14
