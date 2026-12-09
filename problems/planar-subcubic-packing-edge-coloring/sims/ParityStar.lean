import Std

/-! Finite certificate for the three-arm parity-star shortcut.
    Use length 3 on majority-offset arms, length 4 on the possible minority.
    All three bad exterior states force a contradiction at the central cubic vertex.
    This checks the local relation only; embedding and girth are proved analytically. -/
namespace ParityStar

def ok3 (b p c x : Bool) : Bool :=
  if b && c then p != x else if b || c then p == x else true

def ok4 (b p c x : Bool) : Bool :=
  if b && c then p == x else true

def maj (a b c : Bool) : Bool := if a == b then a else c

def arm (a m b y z x : Bool) : Bool :=
  if a == m then ok3 b y z x else ok4 b y z x

def bit (r : Fin 3) (i : Nat) : Bool := r.val == i

def bad (a p b y : Bool) : Bool := b && (y == p.xor a)

def fits (a b c u v w y z t x : Bool) (r : Fin 3) : Bool :=
  let m := maj a b c
  arm a m u y (bit r 0) x &&
  arm b m v z (bit r 1) x &&
  arm c m w t (bit r 2) x

-- All three bad exterior states are excluded for either T-piece phase.
theorem noAllBad : ∀ a b c p x : Bool, ∀ r : Fin 3,
    fits a b c true true true (p.xor a) (p.xor b) (p.xor c) x r = false := by decide

-- Every valid center assignment supplies at least one usable ordinary root.
theorem atLeastOneGood : ∀ a b c p x u v w y z t : Bool, ∀ r : Fin 3,
    fits a b c u v w y z t x r = true →
      (bad a p u y && bad b p v z && bad c p w t) = false := by decide

-- Two controlled incoming signed values can merge into either one that is requested.
-- Useful when a color has two attachment ports on one H piece.
theorem junction21 : ∀ r s t b c : Bool, r = s ∨ r = t →
    ∃ root : Fin 3, ∃ x : Bool,
      ok3 b (b.xor s) (bit root 0) x = true ∧
      ok3 c (c.xor t) (bit root 1) x = true ∧
      x.xor (bit root 2) = r := by decide

#print axioms noAllBad
#print axioms atLeastOneGood
#print axioms junction21
end ParityStar
