import Std

namespace PaletteFourPort85

-- A mask encodes four *distinct edge slots*, not four distinct columns.
-- An arbitrary functional on column parity induces one of the 16 masks `a`.
def pop4 (m : Nat) : Nat :=
  (List.range 4).foldl (fun s i => s + if m.testBit i then 1 else 0) 0

def opts (r : Fin 4) : List Nat :=
  (List.range 16).filter (fun m => pop4 m % 4 == r.val)

def value (a m : Nat) : Bool := pop4 (a &&& m) % 2 == 1

def xorValues (a : Nat) (ms : List Nat) : Bool :=
  ms.foldl (fun b m => b != value a m) false

-- Every residue has a realization and an even number of realizations.
theorem nonemptyOptions : ∀ r : Fin 4, (opts r).length > 0 := by decide
theorem evenOptions : ∀ r : Fin 4, (opts r).length % 2 = 0 := by decide

-- Each edge slot appears an odd number of times, for every residue.
theorem oddIncidence : ∀ r i : Fin 4,
    ((opts r).filter (fun m => m.testBit i.val)).length % 2 = 1 := by decide

-- The XOR of option values equals the value of the four-slot signature.
-- This handles arbitrary duplicate column incidences as well as distinct ones.
theorem functionalSum : ∀ (r : Fin 4) (a : Fin 16),
    xorValues a.val (opts r) = value a.val 15 := by decide

-- If the signature is outside the span of the other basis vectors, apply a
-- separating linear functional. This local theorem provides two legal options
-- on opposite sides, so their difference can replace the signature in a basis.
theorem oppositeOptions : ∀ (r : Fin 4) (a : Fin 16),
    value a.val 15 = true →
      (opts r).any (fun m => value a.val m) = true ∧
      (opts r).any (fun m => !value a.val m) = true := by decide

-- Exhaustive finite arithmetic for the residue to high-bit conversion.
theorem residueToggle : ∀ (d r : Fin 8),
    ((d.val + 2 * (r.val + 2)) % 8) = ((d.val + 2 * r.val) % 8 + 4) % 8 := by decide

#print axioms nonemptyOptions
#print axioms evenOptions
#print axioms oddIncidence
#print axioms functionalSum
#print axioms oppositeOptions
#print axioms residueToggle

end PaletteFourPort85
