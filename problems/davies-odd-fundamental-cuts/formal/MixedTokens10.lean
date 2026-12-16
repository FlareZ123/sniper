import Std

namespace MixedTokens10
abbrev Color := Nat
abbrev Pair := Nat × Nat
abbrev Case := List Bool × Option Pair × List Nat

def colors : List Color := [1,2,3]

def vectors (alphabet : List α) : Nat → List (List α)
  | 0 => [[]]
  | n+1 => alphabet.flatMap fun a => (vectors alphabet n).map (a :: ·)

def pairs (w : Nat) : List Pair :=
  (List.range w).flatMap fun i => (List.range w).filterMap fun j =>
    if i < j then some (i,j) else none

def shapes (w : Nat) : List (List Color) :=
  if w == 1 then [[1]] else if w == 2 then [[1,2]]
  else [[1,1,2],[1,2,1],[1,2,2],[1,2,3]]

def links (fixed : List Bool) : List (Option Pair) :=
  none :: ((pairs fixed.length).filter fun (i,j) => !fixed[i]! && !fixed[j]!).map some

def constraints (w : Nat) : List (List Nat) :=
  [[]] ++ ((pairs w).map fun (i,j) => [i,j]) ++ (if w == 3 then [[0,1,2]] else [])

def cases (w : Nat) : List Case :=
  (vectors [false,true] w).flatMap fun fixed => (links fixed).flatMap fun link =>
    (constraints w).map fun con => (fixed,link,con)

def accepts (c : Case) (p t : List Color) : Bool :=
  ((List.range p.length).all fun i => (t[i]! == p[i]!) == c.1[i]!) &&
  (match c.2.1 with
   | none => true
   | some (i,j) => (p[i]! ^^^ t[i]!) == (p[j]! ^^^ t[j]!)) &&
  (match c.2.2 with
   | [] => true
   | i::is => is.any fun j => t[i]! != t[j]!)

def goodShapes (w : Nat) (c : Case) : List (List Color) :=
  (shapes w).filter fun p => (vectors colors w).any (accepts c p)

def goodCase (w : Nat) (c : Case) : Bool :=
  let good := goodShapes w c
  if w == 3 then good.contains [1,2,3] && good.length >= 3
  else good == shapes w

-- The exact small token problem: one token per parent slot, fixed or
-- excluding its parent label, at most one linked pair, and at most one
-- pair-inequality or three-token nonmonochromatic constraint.
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem token_closure :
  (([1,2,3] : List Nat).all fun w => (cases w).all (goodCase w)) = true := by decide

theorem case_counts : ([1,2,3] : List Nat).map (fun w => (cases w).length) = [2,10,70] := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem width_three_counts :
  (((cases 3).filter fun c => (goodShapes 3 c).length == 4).length,
   ((cases 3).filter fun c => (goodShapes 3 c).length == 3).length) = (52,18) := by decide

-- A forbid of zero denotes no forbidden nonzero colour.
def forbids : List Color := [0,1,2,3]

def ordinaryLeaf (f g x : Color) : Bool :=
  colors.any fun y => colors.any fun z =>
    x != y && y != z && z != x && y != f && z != g

def specialLeaf (h f x : Color) : Bool :=
  x != h && colors.any (fun y => y != h && y != x && y != f)

def ordinaryRoot (f g h : Color) : Bool :=
  colors.any fun x => colors.any fun y => colors.any fun z =>
    x != y && y != z && z != x && x != f && y != g && z != h

def specialRoot (h f g : Color) : Bool :=
  colors.any fun x => colors.any fun y => x != h && y != h && x != y && x != f && y != g

-- These are the exact bottom-up rules in a tree of triangle blocks
-- and two-vertex blocks with common excluded colour h.
theorem ordinary_leaf_rule :
  (forbids.all fun f => forbids.all fun g => colors.all fun x =>
    ordinaryLeaf f g x == (!(f != 0 && f == g) || x == f)) = true := by decide

theorem special_leaf_rule :
  (colors.all fun h => forbids.all fun f => colors.all fun x =>
    specialLeaf h f x == (x != h && (!(f != 0 && f != h) || x == f))) = true := by decide

theorem ordinary_root_rule :
  (forbids.all fun f => forbids.all fun g => forbids.all fun h =>
    ordinaryRoot f g h == !(f != 0 && f == g && g == h)) = true := by decide

theorem special_root_rule :
  (colors.all fun h => forbids.all fun f => forbids.all fun g =>
    specialRoot h f g == !(f != 0 && f != h && f == g)) = true := by decide

-- Nonzero group labels form F_2^2 without zero. The third label is
-- the xor of the two others, and a flexible token determines the
-- required common preferred-pair colour.
theorem complement_rule : forall a b : Fin 4,
  a.val != 0 -> b.val != 0 -> a != b ->
  a.val ^^^ b.val != 0 /\ a.val ^^^ b.val != a.val /\ a.val ^^^ b.val != b.val := by decide

end MixedTokens10
#print axioms MixedTokens10.token_closure
#print axioms MixedTokens10.case_counts
#print axioms MixedTokens10.width_three_counts
#print axioms MixedTokens10.ordinary_leaf_rule
#print axioms MixedTokens10.special_leaf_rule
#print axioms MixedTokens10.ordinary_root_rule
#print axioms MixedTokens10.special_root_rule
#print axioms MixedTokens10.complement_rule
