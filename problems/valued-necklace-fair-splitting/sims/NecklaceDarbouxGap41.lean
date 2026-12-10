import Std

namespace NecklaceDarbouxGap41

/-- The twelve weights are two repetitions of (0,0,1,3,3,2). -/
def w (i : Fin 12) : Nat := #[0,0,1,3,3,2,0,0,1,3,3,2][i]

def arc (i : Fin 12) : List (Fin 12) :=
  (List.range 4).map fun j => ⟨(i.val + j) % 12, Nat.mod_lt _ (by decide)⟩

def total (b : List (Fin 12)) : Nat := (b.map w).sum

def trimmed (b : List (Fin 12)) : Nat := total b - (b.map w).foldl max 0

def good (q2 : Nat) (b : List (Fin 12)) : Bool :=
  decide (2 * trimmed b ≤ q2 ∧ q2 ≤ 2 * total b)

def disjoint (a b : List (Fin 12)) : Bool := a.all fun i => !(b.contains i)

def remainder (a b : List (Fin 12)) : List (Fin 12) :=
  (List.finRange 12).filter fun i => !(a.contains i || b.contains i)

def partitionGood (q2 : Nat) (i j : Fin 12) : Bool :=
  disjoint (arc i) (arc j) && good q2 (arc i) && good q2 (arc j) &&
  good q2 (remainder (arc i) (arc j))

-- All circular length-four arcs at the midpoint 9/2.
theorem neutralArcs : (List.finRange 12).filter (fun i => good 9 (arc i)) =
    [1,4,7,10] := by decide

-- The only unordered disjoint neutral arc pairs.
theorem neutralPairs : ((List.finRange 12).flatMap fun i =>
    ((List.finRange 12).filter fun j => decide (i < j) &&
      disjoint (arc i) (arc j) && good 9 (arc i) && good 9 (arc j)).map
        fun j => (i,j)) = [(1,7),(4,10)] := by decide

theorem noMidpoint : (List.finRange 12).all (fun i =>
    (List.finRange 12).all fun j => !(partitionGood 9 i j)) = true := by decide

theorem witness4 : partitionGood 8 1 7 = true := by decide
theorem witness5 : partitionGood 10 4 10 = true := by decide

theorem exactRemainders :
    (trimmed (remainder (arc 1) (arc 7)), total (remainder (arc 1) (arc 7))) = (2,4) ∧
    (trimmed (remainder (arc 4) (arc 10)), total (remainder (arc 4) (arc 10))) = (5,8) := by decide

-- Stronger integer bounds: every disjoint arc pair has max trimmed >= 4
-- and min total <= 5, so the complete feasible-level set is {4,5}
-- after the analytic observation that all interval endpoints are integers.
def lower (i j : Fin 12) : Nat :=
  max (trimmed (arc i)) (max (trimmed (arc j)) (trimmed (remainder (arc i) (arc j))))
def upper (i j : Fin 12) : Nat :=
  min (total (arc i)) (min (total (arc j)) (total (remainder (arc i) (arc j))))

theorem extremalBounds : (List.finRange 12).all (fun i =>
    (List.finRange 12).all fun j => !(disjoint (arc i) (arc j)) ||
      decide (4 ≤ lower i j ∧ upper i j ≤ 5)) = true := by decide

#print axioms neutralArcs
#print axioms neutralPairs
#print axioms noMidpoint
#print axioms witness4
#print axioms witness5
#print axioms exactRemainders
#print axioms extremalBounds
end NecklaceDarbouxGap41
