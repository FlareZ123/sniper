import Std

namespace CodeBlock112

/-! Finite algebra for the quadratic-form-preserving six-coordinate
randomization. The probabilistic mixing and Jensen/decoupling argument
are in the accompanying manuscript, not asserted as Lean theorems. -/

def indices : List Nat := [0,1,2,3,4,5]
def sumN (f : Nat → Nat) : Nat := (indices.map f).sum
def sumI (f : Nat → Int) : Int := (indices.map f).sum

def wt (x : Fin 64) : Nat := sumN (fun j => if x.val.testBit j then 1 else 0)
def flip6 (x : Fin 64) : Fin 64 :=
  if wt x % 2 = 0 then x else ⟨63-x.val, by omega⟩

theorem weight_mod_four : ∀ x : Fin 64, wt (flip6 x) % 4 = wt x % 4 := by decide

theorem flip_involution : ∀ x : Fin 64, flip6 (flip6 x) = x := by decide

theorem flip_coordinates : ∀ (x : Fin 64) (j : Fin 6),
    (flip6 x).val.testBit j.val = Bool.xor (x.val.testBit j.val) (wt x % 2 == 1) := by decide

-- A Z/4 quadratic form q satisfies q(x+y)=q(x)+q(y)+2B(x,y).
-- For a_j=q(x_j), b_ij=B(x_i,x_j), the displayed data are q(sum x_j)
-- and q(x_i+sum x_j). The diagonal is q(x_i) modulo two.
def qsum (a : Nat → Nat) (b : Nat → Nat → Nat) : Nat :=
  (sumN a + 2 * sumN (fun i => sumN (fun j => if i < j then b i j else 0))) % 4

def qAfter (a : Nat → Nat) (b : Nat → Nat → Nat) (i : Nat) : Nat :=
  (a i + qsum a b + 2 * (a i + sumN (fun j => if i = j then 0 else b i j))) % 4

def rePhase (a : Nat) : Int := if a % 4 = 0 then 1 else if a % 4 = 2 then -1 else 0
def imPhase (a : Nat) : Int := if a % 4 = 1 then -1 else if a % 4 = 3 then 1 else 0

def phaseChange (a : Nat → Nat) (b : Nat → Nat → Nat) : Int × Int :=
  (sumI (fun i => rePhase (qAfter a b i) - rePhase (a i)),
   sumI (fun i => imPhase (qAfter a b i) - imPhase (a i)))

def onePair (i j : Nat) : Nat := if (i = 0 ∧ j = 1) ∨ (i = 1 ∧ j = 0) then 1 else 0

theorem real_block : phaseChange (fun _ => 0) onePair = (-8,0) := by decide

theorem imaginary_block : phaseChange (fun _ => 1) onePair = (0,8) := by decide

theorem neutral_block : ∀ i : Fin 6, qAfter (fun _ => 0) (fun _ _ => 0) i.val = 0 := by decide

theorem neutral_first : phaseChange (fun _ => 0) (fun _ _ => 0) = (0,0) := by decide

-- Column and row additions in the off-diagonal 6 by 6 Gram block.
def crossShift (m : Nat → Nat → Nat) (a b : Bool) (i j : Nat) : Nat :=
  (m i j + (if a then sumN (fun s => m s j) else 0) +
   (if b then sumN (fun t => m i t) else 0) +
   (if a && b then sumN (fun s => sumN (m s)) else 0)) % 2

def signSum (m : Nat → Nat → Nat) (a b : Bool) : Int :=
  sumI (fun i => sumI (fun j => if crossShift m a b i j = 0 then 1 else -1))

def mixedDifference (m : Nat → Nat → Nat) : Int :=
  signSum m true true - signSum m true false - signSum m false true + signSum m false false

theorem zero_cross : mixedDifference (fun _ _ => 0) = 0 := by decide

theorem singleton_cross : ∀ (s t : Fin 6),
    mixedDifference (fun i j => if i = s.val ∧ j = t.val then 1 else 0) = -32 := by decide

-- The radical projection of all six columns is the same. Their sum
-- has zero projection over F_2, hence the transformation preserves it.
theorem radical_projection (d : Nat) : 6*d % 2 = 0 := by omega


end CodeBlock112

#print axioms CodeBlock112.weight_mod_four
#print axioms CodeBlock112.flip_involution
#print axioms CodeBlock112.flip_coordinates
#print axioms CodeBlock112.real_block
#print axioms CodeBlock112.imaginary_block
#print axioms CodeBlock112.neutral_block
#print axioms CodeBlock112.neutral_first
#print axioms CodeBlock112.zero_cross
#print axioms CodeBlock112.singleton_cross
#print axioms CodeBlock112.radical_projection
