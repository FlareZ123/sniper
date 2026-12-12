import Std

namespace PairedPath99

def samePair {A : Type} [DecidableEq A] (a b c d : A) : Bool :=
  ((a == c) && (b == d)) || ((a == d) && (b == c))

def parity (a b c d i : Fin 4) : Bool :=
  Bool.xor (Bool.xor (a == i) (b == i)) (Bool.xor (c == i) (d == i))

def good4 (a b c d : Fin 4) : Bool :=
  parity a b c d 0 || parity a b c d 1 || parity a b c d 2 || parity a b c d 3

theorem pairParity : ∀ a b c d : Fin 4, a ≠ b → c ≠ d →
    (good4 a b c d = true ↔ samePair a b c d = false) := by decide

def firstBit (s : Fin 3) (a : Fin 4) : Bool :=
  if s = 0 then a = 0 || a = 1
  else if s = 1 then a = 0 || a = 2
  else a = 0 || a = 3

theorem twoPairsSplit : ∀ a b c d : Fin 4, a ≠ b → c ≠ d →
    ∃ s : Fin 3, firstBit s a ≠ firstBit s b ∧ firstBit s c ≠ firstBit s d := by decide

theorem splitBalanced : ∀ s : Fin 3,
    ((List.finRange 4).filter (firstBit s)).length = 2 := by decide

theorem crossPairComparison : ∀ a b c d : Bool,
    samePair (false,a) (true,b) (false,c) (true,d) = false ↔ a ≠ c ∨ b ≠ d := by decide

theorem specialCrossComparison : ∀ h a b c d : Bool,
    samePair (h,a) (h,b) (false,c) (true,d) = false := by decide

def xorList : List Bool → Bool
  | [] => false
  | x :: xs => Bool.xor x (xorList xs)

def walkBits (x : Bool) : List Bool → List Bool
  | [] => [x]
  | d :: ds => x :: walkBits (Bool.xor x d) ds

theorem walkLast (x : Bool) (ds : List Bool) :
    (walkBits x ds).getLast? = some (Bool.xor x (xorList ds)) := by
  induction ds generalizing x with
  | nil => cases x <;> rfl
  | cons d ds ih =>
    rw [walkBits, List.getLast?_cons, ih, xorList]
    cases x <;> cases d <;> cases xorList ds <;> rfl

#print axioms pairParity
#print axioms twoPairsSplit
#print axioms splitBalanced
#print axioms crossPairComparison
#print axioms specialCrossComparison
#print axioms walkLast
end PairedPath99
