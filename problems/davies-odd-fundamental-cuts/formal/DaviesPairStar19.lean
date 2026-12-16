import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace DaviesPairStar19

/-- The fifteen BC rows of the exact A10 state table, in the same order
    and canonical tuple coordinates as BranchPortState10.lean. -/
def states : List (List (List Nat)) := [
 [[1],[1],[65,129],[65,16385],[513]], [[1],[2049,16385],[1],[65,16385],[513]],
 [[1],[2049,16385],[65,129],[1],[513]],
 [[1],[129,513,2049],[129,2049,8193],[1],[8721,17025]],
 [[1],[65,8193,16385],[1],[2049,8193,16385],[2565,17025]],
 [[1],[1],[65,513,16385],[65,129,513],[17025,33345]],
 [[1],[1],[65,513,2049],[65,513,8193],[2565,8721]],
 [[1],[129,8193,16385],[1],[513,8193,16385],[8721,33345]],
 [[1],[129,2049,8193],[129,513,2049],[1],[2565,33345]],
 [[1],[129,2049,16385],[65,129,2049],[1],[8721,17025]],
 [[1],[65,129,2049],[129,2049,16385],[1],[2565,8721,33345]],
 [[1],[2049,8193,16385],[1],[65,8193,16385],[2565,17025]],
 [[1],[513,8193,16385],[1],[129,8193,16385],[2565,8721,33345]],
 [[1],[1],[65,129,513],[65,513,16385],[17025,33345]],
 [[1],[1],[65,513,8193],[65,513,2049],[2565,8721,33345]]]

def lineMasks : List Nat := [65,129,513,2049,8193,16385]

def rowCoord (m i : Nat) : Nat :=
  let r := ((List.range 16).find? fun r => m == 1 + 2^r).getD 0
  let x := r % 4; let y := r / 4
  if i == 0 then x else if i == 1 then y else x ^^^ y

-- canonical exact shapes 112,121,122: singleton coordinates 2,1,0.
def single (i : Nat) : Nat := if i=1 then 2 else if i=2 then 1 else 0

def actualSingleton (i : Nat) : Nat := if i=3 then 1 else 2

def zeroPromise (s : List (List Nat)) (i : Nat) : Bool := (s[i]!).contains 1

def singletonMismatch (s : List (List Nat)) : Bool :=
  [1,2,3].all fun i => zeroPromise s i ||
    (s[i]!).any fun m => lineMasks.contains m && rowCoord m (single i) != actualSingleton i

/-- New finite state fact: even at a singleton coordinate, a nonpreferred
    exact BC tuple permits a line whose value differs from the actual
    tuple label there. Repeated coordinates use the earlier variation. -/
theorem singleton_mismatch : states.all singletonMismatch = true := by decide

def repeated (i : Nat) : List Nat := if i=1 then [0,1] else if i=2 then [0,2] else [1,2]

def repeatedVariation (s : List (List Nat)) : Bool :=
  [1,2,3].all fun i => zeroPromise s i || (repeated i).all fun c =>
    (s[i]!).any fun a => lineMasks.contains a &&
      (s[i]!).any fun b => lineMasks.contains b && rowCoord a c != rowCoord b c

theorem repeated_variation : states.all repeatedVariation = true := by decide

/-- Two lists obtained by forbidding at most one colour intersect. -/
theorem lists_intersect : ∀ a b : Fin 3, ∃ x : Fin 3, x ≠ a ∧ x ≠ b := by decide

/-- A star centre's inequality between two variables with at most one
    forbidden colour each always extends. -/
theorem two_lists_distinct : ∀ a b : Fin 3, ∃ x y : Fin 3, x ≠ a ∧ y ≠ b ∧ x ≠ y := by decide

/-- Two BC leaves with fixed other labels, even if the labels are equal,
    have a common pair colour making neither tuple all distinct. -/
abbrev notD (a b c : Fin 3) : Prop := a=b ∨ a=c ∨ b=c

theorem two_bc_exact : ∀ a b c d : Fin 3, ∃ x : Fin 3, notD a b x ∧ notD c d x := by decide

/-- Strict eleven-port atom: all ten children BC, preferred endpoints are
    both high, all high nonparent occurrences preferred. Every child has
    a true internal pair in the unused coordinate. -/
def ports : List (List Nat) := [[0,1,2],[0,1,5],[0,2,6],[0,3,7],[0,4,8],
 [1,2,9],[1,3,8],[1,4,6],[2,3,5],[2,4,7],[3,4,9]]

def groupMultiplicity (g : Nat) : Nat := (ports.filter (fun p => p.contains g)).length

theorem group_multiplicities : (List.range 10).map groupMultiplicity = [5,5,5,4,4,2,2,2,2,2] := by decide

def inMask (mask i : Nat) : Bool := mask.testBit i

def groupMasks : List Nat := [31, 227, 805, 1352, 1680, 258, 132, 520, 80, 1056]

def computedMasks : List Nat := (List.range 10).map fun g =>
  ((ports.zipIdx).filter (fun (p,_) => p.contains g)).foldl (fun m (_,i) => m + 2^i) 0

theorem exact_masks : computedMasks = groupMasks := by decide

def cutWidth (mask : Nat) : Nat := (groupMasks.filter fun gm =>
  let part := mask &&& gm
  part != 0 && part != gm).length

def pop (mask : Nat) : Nat := ((List.range 11).filter (inMask mask)).length

theorem irreducible_example : (List.range 2048).all (fun mask =>
  !(2 ≤ pop mask && pop mask ≤ 9) || decide (4 ≤ cutWidth mask)) = true := by decide

def tD : List (List Nat) := [[1,2,3],[1,1,1],[1,1,1],[2,1,1],[3,1,1],[1,1,1],
 [1,1,1],[3,1,1],[1,1,1],[2,1,1],[1,1,1]]
def t112 : List (List Nat) := [[1,1,2],[1,1,1],[1,1,1],[2,1,1],[3,1,1],[1,1,1],
 [2,1,1],[3,1,1],[1,1,1],[3,1,1],[1,1,1]]
def t121 : List (List Nat) := [[1,2,1],[1,1,1],[1,1,1],[2,1,1],[3,1,1],[1,1,1],
 [1,1,1],[3,1,1],[2,1,1],[3,1,1],[1,1,1]]
def t122 : List (List Nat) := [[1,2,2],[1,1,1],[1,1,1],[2,1,1],[3,1,1],[1,1,1],
 [1,1,1],[3,1,1],[1,1,1],[3,1,1],[1,1,1]]

def groupLabels (ts : List (List Nat)) (g : Nat) : List Nat :=
  (ports.zip ts).flatMap fun (p,t) => (p.zip t).filterMap fun (x,v) => if x = g then some v else none

def goodGroup (ls : List Nat) : Bool :=
  ls.all (fun a => decide (1 ≤ a ∧ a ≤ 3)) && (ls.foldl (· ^^^ ·) 0 == 0)

def nonD (t : List Nat) : Bool := match t with
  | [a,b,c] => decide (a=b ∨ a=c ∨ b=c)
  | _ => false

def goodWitness (ts : List (List Nat)) : Bool :=
  (List.range 10).all (fun g => goodGroup (groupLabels ts g)) && (ts.drop 1).all nonD

theorem all_shape_witnesses : ([tD,t112,t121,t122].all goodWitness) = true ∧
  tD[0]? = some [1,2,3] ∧ t112[0]? = some [1,1,2] ∧
  t121[0]? = some [1,2,1] ∧ t122[0]? = some [1,2,2] := by decide

#print axioms singleton_mismatch
#print axioms repeated_variation
#print axioms lists_intersect
#print axioms two_lists_distinct
#print axioms two_bc_exact
#print axioms group_multiplicities
#print axioms exact_masks
#print axioms irreducible_example
#print axioms all_shape_witnesses

end DaviesPairStar19
