import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 0
namespace ConvexSeven148

inductive S where | neg | zero | pos deriving DecidableEq, BEq, Repr

def val : S → Int | .neg => -1 | .zero => 0 | .pos => 1
def nn (x : S) : Prop := x ≠ .neg
def np (x : S) : Prop := x ≠ .pos
instance (x : S) : Decidable (nn x) := inferInstanceAs (Decidable (x ≠ .neg))
instance (x : S) : Decidable (np x) := inferInstanceAs (Decidable (x ≠ .pos))
-- A necessary sign condition for three real summands whose sum is zero.
def ok (a b c : Int) : Prop := (a = 0 ∧ b = 0 ∧ c = 0) ∨ (min a (min b c) < 0 ∧ max a (max b c) > 0)
instance (a b c : Int) : Decidable (ok a b c) := inferInstanceAs (Decidable ((a = 0 ∧ b = 0 ∧ c = 0) ∨ (min a (min b c) < 0 ∧ max a (max b c) > 0)))

-- A: Plucker relation with core 02, extra 1345 forces D0234 < 0.
theorem a1 : ∀ a b c : S, nn a → nn b → np c → ok (-1) (-val a) (-val b * val c) → c = .neg := by
  intro a b c
  cases a <;> cases b <;> cases c <;> decide
-- A: core 03, extra 1256 forces D0236 < 0.
theorem a2 : ∀ a b c : S, np a → np b → np c → ok 1 (-val a * val b) (-val c) → b = .neg := by
  intro a b c
  cases a <;> cases b <;> cases c <;> decide
-- A: core 23, extra 0456 then has no admissible signs.
theorem a3 : ∀ a b : S, nn a → np b → ¬ ok (-val a) (val b) (-1) := by
  intro a b
  cases a <;> cases b <;> decide
-- B: core 01, extra 2345 forces D0124 > 0.
theorem b1 : ∀ a b c : S, nn a → nn b → np c → ok (-val a) (-val b * val c) (-1) → b = .pos := by
  intro a b c
  cases a <;> cases b <;> cases c <;> decide
-- B: core 01, extra 2456 forces D0146 = 0 (also D0156 = D0126 = 0).
theorem b2 : ∀ a b c : S, np a → nn b → nn c → ok (val a) (-val b) (-val c) → b = .zero := by
  intro a b c
  cases a <;> cases b <;> cases c <;> decide
-- B: core 04, extra 1236 gives a strictly negative sum.
theorem b3 : ∀ a : S, nn a → ¬ ok (-1) (-val a) 0 := by
  intro a
  cases a <;> decide
#print axioms a1
#print axioms a2
#print axioms a3
#print axioms b1
#print axioms b2
#print axioms b3
end ConvexSeven148
