import Std

namespace MixedPacking81

def bit (b : Bool) : Nat := if b then 1 else 0

def trueCount : List Bool → Nat
  | [] => 0
  | b :: bs => bit b + trueCount bs

def adjCount (a : Bool) : List Bool → Nat
  | [] => 0
  | b :: bs => bit (a && b) + adjCount b bs

/-- The selected induced edges of a path are at most the selected internal
vertices, plus one if both end vertices are selected. -/
theorem pathInternalBound (middle : List Bool) (a b : Bool) :
    adjCount a (middle ++ [b]) ≤ trueCount middle + bit (a && b) := by
  induction middle generalizing a with
  | nil => simp [adjCount, trueCount]
  | cons c cs ih =>
    have h := ih c
    cases a <;> cases b <;> cases c <;>
      simp [adjCount, trueCount, bit] at h ⊢ <;> omega

/-- The selected induced edges of a cycle are at most its selected vertices. -/
theorem cycleBound (tail : List Bool) (a : Bool) :
    adjCount a (tail ++ [a]) ≤ trueCount (a :: tail) := by
  have h := pathInternalBound tail a a
  cases a <;> simp [trueCount, bit] at h ⊢ <;> omega

/-- Removing a vertex of degree at most two from the cut subset cannot reduce
its deficiency. Here t is the number of outside components joined by that
vertex, and i counts its neighbors still in the cut subset. -/
theorem dropLowDegree (oldE oldC oldX i t : Int)
    (hdeg : i + t ≤ 2) :
    (oldE + i) + (oldC + t - 1) - (oldX + 1) - 1 ≤
      oldE + oldC - oldX - 1 := by omega

/-- Cancellation for restoring a path/cycle. The vertices newly included in
X were leaves before restoration. Each old neighbor in Z contributes one
extra induced edge and removes one isolated component. Other restored edges
can only decrease the number of outside components. -/
theorem restoreCutBound (e c z y a newEdges loss extra : Int)
    (hnew : newEdges ≤ y + extra) (hloss : 0 ≤ loss) :
    (e + a + newEdges) + (c - a - loss) - (z + y) - 1 ≤
      e + c - z - 1 + extra := by omega

/-- Restoring a deleted path with two marked/cap endpoints improves the
mismatch count by two, paying for a possible one-unit deficiency increase. -/
theorem restoreTwoCaps (s q q' d d' : Int)
    (hq : q' = q - 2) (hd : d' ≤ d + 1) :
    s + q' + 2*d' ≤ s + q + 2*d := by omega

/-- Restoring a deleted path with exactly one cap endpoint leaves the mismatch
unchanged and does not increase the deficiency. The same arithmetic applies
to restoring a cycle. -/
theorem restoreNoIncrease (s q q' d d' : Int)
    (hq : q' = q) (hd : d' ≤ d) :
    s + q' + 2*d' ≤ s + q + 2*d := by omega

/-- The doubled special-count objective simplifies to the path-packing form. -/
theorem packingArithmetic (N s u q k d : Int)
    (hn : N = s+u) (hq : q = u-2*k) :
    s+q+2*d = N-2*k+2*d := by omega

end MixedPacking81

#print axioms MixedPacking81.pathInternalBound
#print axioms MixedPacking81.cycleBound
#print axioms MixedPacking81.dropLowDegree
#print axioms MixedPacking81.restoreCutBound
#print axioms MixedPacking81.restoreTwoCaps
#print axioms MixedPacking81.restoreNoIncrease
#print axioms MixedPacking81.packingArithmetic
