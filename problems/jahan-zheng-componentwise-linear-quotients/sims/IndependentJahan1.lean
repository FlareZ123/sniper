import Std

namespace IndependentJahan1
abbrev Mon := List Nat
-- Ordinary exponent vectors, not only squarefree support sets.
def quotient (a b : Mon) : Mon := List.zipWith Nat.sub a b
def divides (a b : Mon) : Bool := (List.zipWith (fun x y => decide (x <= y)) a b).all id
def degree (a : Mon) : Nat := a.sum
def qlinear (a b : Mon) : Bool := degree (quotient a b) == 1
def appendOK (p : List Mon) (b : Mon) : Bool :=
  p.all (fun a => p.any (fun c => qlinear c b && divides (quotient c b) (quotient a b)))
def admissibleAux : List Mon → List Mon → Bool
  | _, [] => true
  | p, a :: as => appendOK p a && admissibleAux (a :: p) as
def admissible (xs : List Mon) : Bool := admissibleAux [] xs

def squarefree (s : List Nat) : Mon := (List.range 7).map (fun i => if s.contains (i+1) then 1 else 0)
def cubics : List Mon := [[1,4,6],[4,5,6],[1,2,6],[1,3,4]].map squarefree
def quartics : List Mon := [[2,3,4,7],[2,3,6,7],[3,5,6,7],[2,3,5,7],[1,3,5,7]].map squarefree
def firstBlock : List Mon := [[2,3,4,7],[2,3,6,7],[3,5,6,7],[4,5,6,7],[2,3,5,7],[1,3,5,7],[1,3,4,7],[1,4,6,7],[1,2,6,7]].map squarefree

def unit (i : Nat) : Mon := (List.range 7).map (fun j => if i == j then 1 else 0)
def timesVar (a : Mon) (i : Nat) : Mon := List.zipWith Nat.add a (unit i)
def allShadow (xs : List Mon) (n : Nat) : List Mon := xs.flatMap (fun a => (List.range n).map (timesVar a))
-- Deduplicate by first occurrence, preserving block order.
def dedup (xs : List Mon) : List Mon := xs.foldl (fun p a => if p.contains a then p else p ++ [a]) []
def secondBlock : List Mon := dedup (allShadow cubics 6)
def order4 : List Mon := firstBlock ++ secondBlock
def generated4 : List Mon := dedup (allShadow cubics 7 ++ quartics)
def allContained (xs ys : List Mon) : Bool := xs.all (fun x => ys.contains x)
def antichain (xs : List Mon) : Bool := xs.all (fun a => xs.all (fun b => a == b || !(divides a b)))

-- Verify literal ordinary degree-4 component, including nonsquarefree monomials.
theorem literal_degree3 : admissible cubics = true := by decide
theorem literal_degree4 : admissible order4 = true := by decide
theorem degree4_complete : allContained order4 generated4 && allContained generated4 order4 = true := by decide
theorem degree4_distinct : (dedup order4).length = order4.length := by decide
theorem degree4_count : order4.length = 30 := by decide
theorem minimal_antichain : antichain (cubics ++ quartics) = true := by decide
theorem first_quartic_blocked : quartics.all (fun b => !(appendOK cubics b)) = true := by decide

#print axioms literal_degree3
#print axioms literal_degree4
#print axioms degree4_complete
#print axioms degree4_distinct
#print axioms degree4_count
#print axioms minimal_antichain
#print axioms first_quartic_blocked
end IndependentJahan1
