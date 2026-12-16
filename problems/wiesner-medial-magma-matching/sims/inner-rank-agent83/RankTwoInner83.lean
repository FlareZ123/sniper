import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace RankTwoInner83

-- Bit order: low bit is the first coordinate.
def bit0 (u : Fin 4) : Nat := u.val % 2
def bit1 (u : Fin 4) : Nat := u.val / 2

def H (mode : Fin 5) (u v : Fin 4) : Nat :=
  let a := bit0 u; let b := bit1 u
  let c := bit0 v; let d := bit1 v
  if mode.val == 4 then a*c
  else if mode.val == 0 then (a*d+b*c)%2
  else (a*c+b*d)%2

def F (mode : Fin 5) (u v : Fin 4) : Fin 4 :=
  let a := bit0 u; let b := bit1 u
  let c := bit0 v; let d := bit1 v
  let x := a*c; let y := b*d; let z := (a*d+b*c)%2
  Fin.ofNat 4 (if mode.val == 4 then x else
    if mode.val == 0 then x+2*z else
    if mode.val == 1 then (x+z)%2+2*z else
    if mode.val == 2 then x+2*y else (x+z)%2+2*((y+z)%2))

theorem symmetric_form : ∀ (mode : Fin 5) (a b : Fin 4), F mode a b = F mode b a := by decide

theorem medial_forms : ∀ (mode : Fin 5) (a b c d : Fin 4),
    H mode (F mode a b) (F mode c d) = H mode (F mode a c) (F mode b d) := by decide

#print axioms symmetric_form
#print axioms medial_forms
end RankTwoInner83
