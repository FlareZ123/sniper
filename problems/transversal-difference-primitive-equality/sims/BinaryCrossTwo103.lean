import Std

namespace BinaryCrossTwo103

def f (a : Fin 4) (x : Nat) : Nat := if x=3 then a.val else 0

def g (a : Fin 4) (b : Fin 8) (x : Nat) : Nat :=
  f a x ^^^ (if x=0 then 0 else (b.val >>> (x-1)) &&& 1)

def supp (a : Fin 4) (b : Fin 8) (u : Nat) : Nat :=
  (((List.range 4).map fun x => f a (x ^^^ u) ^^^ g a b x ^^^ (x &&& u)).eraseDups).length

def score (a : Fin 4) (b : Fin 8) : Nat := ((List.range 4).map (supp a b)).sum

theorem exact32 : ∀ a : Fin 4, ∀ b : Fin 8,
    9 ≤ score a b ∧ (score a b = 9 → ∃ u : Fin 4, supp a b u.val=1) := by decide

#print axioms exact32
end BinaryCrossTwo103
