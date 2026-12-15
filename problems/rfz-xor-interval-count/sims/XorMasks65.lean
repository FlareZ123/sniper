import Std

namespace XorMasks65

inductive Missing where
  | a | b | c
  deriving DecidableEq, Repr

def mask (xs : List (Missing × Nat)) (m : Missing) : Nat :=
  match xs with
  | [] => 0
  | (n,w)::ys => (if n=m then w else 0)+mask ys m

def remainder (m : Missing) (a b c : Nat) : Nat :=
  match m with
  | .a => a
  | .b => b
  | .c => c

def otherMask (xs : List (Missing × Nat)) (m : Missing) : Nat :=
  match m with
  | .a => mask xs .b + mask xs .c
  | .b => mask xs .a + mask xs .c
  | .c => mask xs .a + mask xs .b

/-- The nonterminal terms of the top-down even-parity bit decomposition. -/
def highContribution (xs : List (Missing × Nat)) (a b c : Nat) : Nat :=
  match xs with
  | [] => 0
  | (m,w)::ys => w*(remainder m a b c + otherMask ys m) + highContribution ys a b c

/-- All even-parity bit terms collapse to six products. -/
theorem highContribution_closed (xs : List (Missing × Nat)) (a b c : Nat) :
  let x := mask xs .a
  let y := mask xs .b
  let z := mask xs .c
  highContribution xs a b c = x*y + y*z + z*x + x*a + y*b + z*c := by
  induction xs with
  | nil => simp [mask, highContribution]
  | cons h t ih =>
    obtain ⟨m,w⟩ := h
    cases m <;> simp [mask, highContribution, remainder, otherMask, ih] <;> grind

/-- At every even-parity bit, pairwise AND is precisely the missing-index mask. -/
theorem even_bit_masks (a b c : Bool) (h : (a.xor b).xor c = false) :
  ((b && c) = (!a && b && c)) ∧ ((a && c) = (a && !b && c)) ∧
  ((a && b) = (a && b && !c)) := by
  revert h
  cases a <;> cases b <;> cases c <;> decide

#print axioms highContribution_closed
#print axioms even_bit_masks

end XorMasks65
