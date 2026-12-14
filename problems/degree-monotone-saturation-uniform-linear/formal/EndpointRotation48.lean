import Std

namespace EndpointRotation48

abbrev Edge := Nat × Nat
abbrev Graph := List Edge

def hasEdge (g : Graph) (a b : Nat) : Bool :=
  g.any fun e => (e.1 == a && e.2 == b) || (e.1 == b && e.2 == a)

def neighbors (g : Graph) (n a : Nat) : List Nat :=
  (List.range n).filter (hasEdge g a)

def deg (g : Graph) (n a : Nat) : Nat := (neighbors g n a).length

def pathsEdges : List Nat → Graph
  | a :: b :: xs => (a,b) :: pathsEdges (b :: xs)
  | _ => []

def gaps : Nat → List (List Nat)
  | 0 => [[]]
  | k+1 => (gaps k).flatMap fun gs => [0,1,2].map fun x => x :: gs

def makePrefix : List Nat → Nat → Nat → List Nat
  | [], r, _ => [r]
  | x :: xs, r, p => r :: ((List.range x).map (· + p)) ++ makePrefix xs (r+1) (p+x)

def fixedPath (gs : List Nat) : List Nat :=
  let p := 4 + gs.foldl (· + ·) 0
  makePrefix gs 0 4 ++ [p,p+1]

def initialOK (p : List Nat) (r v : Nat) : Bool :=
  if r != 0 then true else
    let j := p.idxOf v
    j > 0 && j+1 < p.length && p[j-1]! < 4

def triangleOK (g : Graph) (n r v : Nat) : Bool :=
  !(List.range n).any (fun w => hasEdge g r w && hasEdge g v w && (v < 4 || w < 4))

def addFor (p : List Nat) (r : Nat) (g : Graph) : Nat → Nat → List Graph
  | 0, _ => [g]
  | need+1, lower =>
    let n := p.length
    ((List.range n).filter fun v =>
      lower ≤ v && r < v && v+1 < n && !(hasEdge g r v) && deg g n v < 3 &&
      initialOK p r v && triangleOK g n r v).flatMap fun v =>
        addFor p r ((r,v)::g) need (v+1)

def complete (p : List Nat) : Nat → Nat → Graph → List Graph
  | 0, _, g => [g]
  | k+1, r, g =>
    (addFor p r g (3 - deg g p.length r) (r+1)).flatMap (complete p k (r+1))

def cases (gs : List Nat) : List (List Nat × Graph) :=
  let p := fixedPath gs
  (complete p 4 0 (pathsEdges p)).map fun g => (p,g)

def cases4 : List (List Nat × Graph) := (gaps 3).flatMap cases

def rotate (p : List Nat) (j : Nat) : List Nat :=
  (p.take j).reverse ++ p.drop j

def badWithin (g : Graph) : Nat → List Nat → Bool
  | 0, p => p.head! ≥ 4 || hasEdge g p.head! p.getLast!
  | k+1, p => p.head! ≥ 4 || hasEdge g p.head! p.getLast! ||
    (List.range p.length).any (fun j =>
      2 ≤ j && j+1 < p.length && hasEdge g p.head! p[j]! && badWithin g k (rotate p j))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem fixedRoot222Count : (cases [2,2,2]).length = 108 := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem fixedRoot222Escape : (cases [2,2,2]).all (fun c => badWithin c.2 7 c.1) = true := by decide
#print axioms fixedRoot222Count
#print axioms fixedRoot222Escape
-- Executable independent check of all 27 patterns (not an axiom-based proof).
#eval cases4.length
#eval cases4.all (fun c => badWithin c.2 7 c.1)

-- A finite cardinality form of the saturated-pivot contradiction.
theorem four_neighbors_impossible (l : List Nat) (_h : l.Nodup) (hlen : l.length = 3)
    (a b c d : Nat) (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d)
    (hbc : b ≠ c) (hbd : b ≠ d) (hcd : c ≠ d)
    (ha : a ∈ l) (hb : b ∈ l) (hc : c ∈ l) (hd : d ∈ l) : False := by
  have hn : [a,b,c,d].Nodup := by simp [hab,hac,had,hbc,hbd,hcd]
  have hs : [a,b,c,d] ⊆ l := by
    intro x hx
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
    rcases hx with rfl | rfl | rfl | rfl <;> assumption
  have hle := List.Nodup.length_le_of_subset hn hs
  simp at hle
  omega

-- Attachment, separator and density arithmetic; graph hypotheses analytic.
theorem fiveRoots (r s : Nat) (hr : 10 ≤ r) (h : r ≤ 2*s) : 5 ≤ s := by omega

theorem sevenUnattached (b s u : Nat) (hb : 14 ≤ b) (hs : 5 ≤ s)
    (h : (s+2 ≤ u) ∨ (b = s+u ∧ s ≤ u)) : 7 ≤ u := by omega

theorem twoLevelGap (c u : Nat) (hu : 7 ≤ u) : 14 ≤ c+2*u := by omega

theorem fewHigherGap (a b z D : Nat) (hn : 140 ≤ a+b+z) (ha : a ≤ 2*b)
    (hz : z ≤ 2) (hD : b ≤ D+6) : 14+a+13*z ≤ 2*b+3*D := by omega

theorem manyHigherGap (a b z D : Nat) (ha : a ≤ 2*b)
    (hz : 3 ≤ z) (hD : 6*z ≤ D) : 14+a+13*z ≤ 2*b+3*D := by omega

#print axioms four_neighbors_impossible
#print axioms fiveRoots
#print axioms sevenUnattached
#print axioms twoLevelGap
#print axioms fewHigherGap
#print axioms manyHigherGap

end EndpointRotation48
