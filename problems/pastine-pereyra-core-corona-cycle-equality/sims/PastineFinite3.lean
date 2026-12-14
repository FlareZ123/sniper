import Std

namespace PastineFinite3

-- All finite simple graphs on 0,...,n-1, with one bit per unordered pair.
def pairs (n : Nat) : List (Nat × Nat) :=
  (List.range n).flatMap fun i => ((List.range n).filter (i < ·)).map fun j => (i,j)
def edges (n g : Nat) : List (Nat × Nat) :=
  ((pairs n).zipIdx).filterMap fun (p,i) => if g.testBit i then some p else none
def adj (es : List (Nat × Nat)) (u v : Nat) : Bool :=
  es.contains (min u v, max u v)
def vertices (n s : Nat) : List Nat := (List.range n).filter s.testBit
def independent (es : List (Nat × Nat)) (s : List Nat) : Bool :=
  es.all fun (u,v) => !(s.contains u && s.contains v)
def indSets (n : Nat) (es : List (Nat × Nat)) : List (List Nat) :=
  ((List.range (2^n)).map (vertices n)).filter (independent es)
def maxSize (ss : List (List Nat)) : Nat := ss.foldl (fun a s => max a s.length) 0
def maximums (ss : List (List Nat)) : List (List Nat) := ss.filter (fun s => s.length == maxSize ss)
def unionSize (n : Nat) (ss : List (List Nat)) : Nat :=
  ((List.range n).filter fun v => ss.any (·.contains v)).length
def interSize (n : Nat) (ss : List (List Nat)) : Nat :=
  ((List.range n).filter fun v => ss.all (·.contains v)).length
def diff (n : Nat) (es : List (Nat × Nat)) (s : List Nat) : Int :=
  (s.length : Int) - (((List.range n).filter fun v => s.any (adj es v)).length : Int)
def crit (n : Nat) (es : List (Nat × Nat)) (ss : List (List Nat)) : List (List Nat) :=
  ss.filter fun s => ss.all fun t => diff n es t <= diff n es s

-- Remove a chosen next vertex from the unused set and continue a simple cycle.
-- fuel is the number of unvisited vertices; all callers pass exactly that number.
def closePath (es : List (Nat × Nat)) (start prev : Nat) (unused : List Nat) (fuel : Nat) : Bool :=
  match fuel with
  | 0 => unused.isEmpty && adj es prev start
  | k+1 => unused.any fun v => adj es prev v && closePath es start v (unused.filter (· != v)) k
def oddCycleSet (es : List (Nat × Nat)) (s : List Nat) : Bool :=
  match s with
  | [] => false
  | start::rest => s.length >= 3 && s.length % 2 == 1 && closePath es start start rest rest.length

def kCount (n : Nat) (es : List (Nat × Nat)) : Nat :=
  ((List.range (2^n)).map (vertices n) |>.filter (oddCycleSet es)).length

def invariants (n g : Nat) : Nat × Nat × Nat × Nat :=
  let es := edges n g
  let ss := indSets n es
  let ms := maximums ss
  let cs := crit n es ss
  (interSize n (maximums cs) + unionSize n cs, 2 * maxSize ss,
    interSize n ms + unionSize n ms, kCount n es)
def allStrict (n g : Nat) : Bool :=
  let (p,a,c,k) := invariants n g
  p < a && a < c && c < a+k

def graphMasks (n : Nat) : List Nat := List.range (2^(pairs n).length)
def minStrictEdges (n : Nat) : Nat :=
  (graphMasks n).foldl (fun best g => if allStrict n g then min best (edges n g).length else best) ((pairs n).length+1)

-- All 64 labeled graphs on four vertices: strictness only for K4.
theorem four_exact : (graphMasks 4).filter (allStrict 4) = [63] := by decide
-- With a fifth isolated vertex K4 remains strict; exact bit mask uses
-- pairs (0,1),(0,2),(0,3),(1,2),(1,3),(2,3).
theorem five_k4_witness : invariants 5 183 = (1+1, 4, 6, 4) := by decide
-- Pentagon with chord, vertices 0,1,2,3,4 in cyclic order plus edge 0--2.
def maskFor (n : Nat) (es : List (Nat × Nat)) : Nat :=
  ((pairs n).zipIdx).foldl (fun m (p,i) => if es.contains p then m + 2^i else m) 0

def pentagonChord : Nat := maskFor 5 [(0,1),(1,2),(2,3),(3,4),(0,4),(0,2)]
def diamondLeaf : Nat := maskFor 5 [(0,1),(0,2),(0,3),(1,2),(1,3),(2,4)]
theorem pentagon_witness : invariants 5 pentagonChord = (0,4,5,2) := by decide
theorem diamond_witness : invariants 5 diamondLeaf = (2,4,5,2) := by decide


#eval (List.range 6).map fun n => (n, (graphMasks n).length, ((graphMasks n).filter (allStrict n)).length, minStrictEdges n)
#print axioms four_exact
#print axioms five_k4_witness
#print axioms pentagon_witness
#print axioms diamond_witness

end PastineFinite3
