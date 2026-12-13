import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace RankThreeForms83

-- Order of coefficients: (00,01,02,11,12,22). Two-dimensional
-- representatives are padded by a radical third input coordinate.
def forms : Array (Array Nat) := #[
  #[1,2,0,5,0,0], #[1,2,0,7,0,0], #[3,1,0,5,0,0], #[3,1,0,6,0,0],
  #[0,0,3,3,4,1], #[0,0,3,3,4,5], #[0,0,3,4,0,1], #[0,0,3,7,0,5],
  #[1,0,0,2,0,4], #[1,0,0,2,4,6], #[1,2,4,5,6,7]]

def bit (x : Nat) (i : Nat) : Nat := (x / 2^i) % 2

def H (x y : Fin 8) : Nat :=
  (bit x.val 0 * bit y.val 0 + bit x.val 1 * bit y.val 1 + bit x.val 2 * bit y.val 2) % 2

def F (mode : Fin 11) (x y : Fin 8) : Fin 8 :=
  let a := forms[mode.val]!
  let t (i j : Nat) := (bit x.val i * bit y.val j + bit x.val j * bit y.val i) % 2
  Fin.ofNat 8 ((a[0]! * bit x.val 0 * bit y.val 0) ^^^
    (a[1]! * t 0 1) ^^^ (a[2]! * t 0 2) ^^^
    (a[3]! * bit x.val 1 * bit y.val 1) ^^^
    (a[4]! * t 1 2) ^^^ (a[5]! * bit x.val 2 * bit y.val 2))

theorem symmetric_form : ∀ (mode : Fin 11) (a b : Fin 8), F mode a b = F mode b a := by decide

theorem medial_forms : ∀ (mode : Fin 11) (a b c d : Fin 8),
    H (F mode a b) (F mode c d) = H (F mode a c) (F mode b d) := by decide

#print axioms symmetric_form
#print axioms medial_forms
end RankThreeForms83
