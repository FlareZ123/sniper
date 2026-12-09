import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace TerminalBinarySchurAgent18

/-- Insert an item at each position, then enumerate permutations. -/
def insertions (a : Nat) : List Nat → List (List Nat)
  | [] => [[a]]
  | b :: bs => (a :: b :: bs) :: (insertions a bs).map (fun xs => b :: xs)

def permutations : List Nat → List (List Nat)
  | [] => [[]]
  | a :: as => (permutations as).flatMap (insertions a)

def bitMask (rows cols : List Nat) : Nat :=
  (rows.zip cols).foldl (fun s ij => Nat.lor s (Nat.shiftLeft 1 (4 * ij.1 + ij.2))) 0

def minorMasks (rows cols : List Nat) : List Nat :=
  (permutations cols).map (bitMask rows)

def f1 : List Nat := minorMasks [1,3] [1,3]
def f2 : List Nat := minorMasks [0,1,3] [0,2,3]
def f3 : List Nat := minorMasks [0,1,2,3] [0,1,2,3]
def f4 : List Nat := minorMasks [1,2] [0,1]
def f5 : List Nat := minorMasks [0,2,3] [0,1,2]

/-- The extra quadratic is x_(1,3) x_(3,4), in one-based indices.
    The five minor degrees sum to 14, so a term survives the binary
    summation precisely when the union mask is all sixteen entries. -/
def extraMask : Nat := Nat.lor (Nat.shiftLeft 1 2) (Nat.shiftLeft 1 11)

def countPair (a b : Nat) : Nat :=
  (f3.flatMap fun c => f4.flatMap fun d => f5.map fun e =>
    Nat.lor extraMask (Nat.lor a (Nat.lor b (Nat.lor c (Nat.lor d e)))))
  |>.countP (fun m => m == 65535)

def completionCounts : List (List Nat) := f1.map (fun a => f2.map (countPair a))

-- The enumeration uses insert-at-each-position rather than lexicographic
-- permutation order, so the certificate records only the row totals.
theorem four_by_four_completion_counts : completionCounts.map List.sum = [3,6] := by
  decide

theorem four_by_four_cross_moment_odd : (completionCounts.map List.sum).sum % 2 = 1 := by
  decide

/-- The elementary exterior-square / quadratic-cubic shear rules, modeled
    on coordinate subsets. Bits 0..3 stand for four distinct columns. -/
def shear (s a b : Nat) : Option Nat :=
  if !s.testBit a then none
  else if s.testBit b then
    if (List.range 4).countP (fun i => s.testBit i) == 3 then
      some (s - Nat.shiftLeft 1 a)
    else none
  else some (s - Nat.shiftLeft 1 a + Nat.shiftLeft 1 b)

def project (s a b : Nat) : Option Nat :=
  (shear s a b).bind (fun t => shear t b a)

def tripleProject (s : Nat) : Option Nat :=
  (project s 0 3).bind (fun t =>
    (project t 1 3).bind (fun u => project u 2 3))

def degree (s : Nat) : Nat := (List.range 4).countP (fun i => s.testBit i)

theorem triple_projection_local :
    ((List.range 16).filter (fun s => degree s == 2 || degree s == 3)).all
      (fun s => tripleProject s == (if s == 7 then some 7 else none)) = true := by
  decide

theorem within_triple_lowers : shear 7 0 1 = some 6 := by decide

#print axioms four_by_four_completion_counts
#print axioms four_by_four_cross_moment_odd
#print axioms triple_projection_local
#print axioms within_triple_lowers
end TerminalBinarySchurAgent18
