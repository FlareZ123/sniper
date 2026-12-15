import Lean

namespace EhrenborgBalanced25
set_option maxRecDepth 10000
set_option maxHeartbeats 0

def alphabet : List Nat := [0, 1, 2, 3]
def words : Nat -> List (List Nat)
  | 0 => [[]]
  | n + 1 => (words n).flatMap fun w => alphabet.map fun a => a :: w
def occurrences (a : Nat) (w : List Nat) : Nat :=
  (w.filter fun b => b == a).length
def balanced (w : List Nat) : Bool :=
  occurrences 0 w == occurrences 1 w
def wordCount (n : Nat) : Nat :=
  ((words n).filter balanced).length
def rotate (w : List Nat) (k : Nat) : List Nat := (w.drop k) ++ (w.take k)
def primitive (w : List Nat) : Bool :=
  (List.range w.length).all fun k => k == 0 || rotate w k != w
def primitiveBalancedWordCount (n : Nat) : Nat :=
  ((words n).filter fun w => balanced w && primitive w).length
def factorial : Nat -> Nat
  | 0 => 1
  | n + 1 => (n + 1) * factorial n
def central (n : Nat) : Nat := factorial (2*n) / (factorial n * factorial n)
def divisors (n : Nat) : List Nat :=
  (List.range (n+1)).filter fun e => e > 0 && n % e == 0
def mobiusSmall : Nat -> Int
  | 0 => 0 | 1 => 1 | 2 => -1 | 3 => -1 | 4 => 0 | 5 => -1 | 6 => 1 | _ => 0
def mobiusNumerator (n : Nat) : Int :=
  (divisors n).foldl (fun s e => s + mobiusSmall (n/e) * Int.ofNat (central e)) 0
def necklaceFormula (n : Nat) : Int := mobiusNumerator n / Int.ofNat n

-- Exact kernel-checked finite regressions; the unrestricted argument is in the review.
theorem wordCount_1 : wordCount 1 = central 1 := by decide
theorem wordCount_2 : wordCount 2 = central 2 := by decide
theorem wordCount_3 : wordCount 3 = central 3 := by decide
theorem wordCount_4 : wordCount 4 = central 4 := by decide
theorem wordCount_5 : wordCount 5 = central 5 := by decide
theorem wordCount_6 : wordCount 6 = central 6 := by decide
theorem primitive_formula_1 : primitiveBalancedWordCount 1 = 1 * necklaceFormula 1 := by decide
theorem primitive_formula_2 : primitiveBalancedWordCount 2 = 2 * necklaceFormula 2 := by decide
theorem primitive_formula_3 : primitiveBalancedWordCount 3 = 3 * necklaceFormula 3 := by decide
theorem primitive_formula_4 : primitiveBalancedWordCount 4 = 4 * necklaceFormula 4 := by decide
theorem primitive_formula_5 : primitiveBalancedWordCount 5 = 5 * necklaceFormula 5 := by decide
theorem primitive_formula_6 : primitiveBalancedWordCount 6 = 6 * necklaceFormula 6 := by decide

end EhrenborgBalanced25
