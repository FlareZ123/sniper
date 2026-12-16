import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace LiteralSharp32

abbrev Graph (n : Nat) := Fin n → Fin n → Bool

def vs (n : Nat) : List (Fin n) := List.finRange n

def edges {n : Nat} (es : List (Fin n × Fin n)) : Graph n := fun u v =>
  es.any (fun (a,b) => (u == a && v == b) || (u == b && v == a))

def simple {n : Nat} (G : Graph n) : Prop :=
  (∀ v, G v v = false) ∧ (∀ u v, G u v = G v u)

def atMost {n : Nat} (G : Graph n) (u v : Fin n) : Nat → Bool
  | 0 => u == v
  | k+1 => (u == v) || (vs n).any (fun w => G u w && atMost G w v k)

def atDist {n : Nat} (G : Graph n) (u v : Fin n) : Nat → Bool
  | 0 => u == v
  | k+1 => atMost G u v (k+1) && !(atMost G u v k)

def dds {n : Nat} (G : Graph n) (u : Fin n) : List Nat :=
  [1,2,3].map (fun d => ((vs n).filter (fun v => atDist G u v d)).length)

def diameter {n : Nat} (G : Graph n) (d : Nat) : Prop :=
  ∀ u v, atMost G u v d = true

def clique5 {n : Nat} (G : Graph n) (C : List (Fin n)) : Prop :=
  C.Nodup ∧ C.length = 5 ∧ ∀ u v, u ∈ C → v ∈ C → u ≠ v → G u v = true

-- A pentagonal bipyramid with one equatorial edge replaced by a planar patch.
def P9 : Graph 9 := edges
  [(0,1),(0,2),(0,3),(0,4),(0,5),(0,7),(1,2),(1,6),(1,7),(1,8),
   (2,3),(2,8),(3,4),(3,8),(4,5),(4,8),(5,6),(5,7),(5,8),(6,7),(6,8)]

def N9 : Graph 9 := edges
  [(0,1),(0,2),(0,3),(0,4),(1,2),(1,3),(1,4),(1,5),(2,3),(2,4),(2,6),
   (3,4),(3,6),(3,8),(4,7),(4,8),(5,6),(5,7),(5,8),(6,7),(7,8)]

-- A planar triangulation of order 15. The manuscript supplies the explicit
-- sphere construction, independent of the search that found these edges.
def P15 : Graph 15 := edges
  [(0,1),(0,7),(0,12),(0,13),(0,14),(1,2),(1,5),(1,7),(1,14),(2,3),
   (2,4),(2,5),(2,14),(3,4),(3,9),(3,12),(3,14),(4,5),(4,6),(4,9),
   (4,10),(5,6),(5,7),(6,7),(6,8),(6,10),(7,8),(7,13),(8,10),(8,11),
   (8,13),(9,10),(9,11),(9,12),(10,11),(11,12),(11,13),(12,13),(12,14)]

def N15 : Graph 15 := edges
  [(0,1),(0,2),(0,3),(0,4),(0,5),(0,11),(1,2),(1,3),(1,4),(1,11),(1,14),
   (2,3),(2,4),(2,6),(2,8),(3,4),(3,10),(4,6),(5,7),(5,10),(5,12),(5,14),
   (6,8),(6,9),(6,11),(7,9),(7,11),(7,13),(7,14),(8,9),(8,11),(8,13),
   (9,12),(9,13),(10,12),(10,13),(10,14),(12,13),(12,14)]

theorem simple9 : simple P9 ∧ simple N9 := by unfold simple; decide

theorem simple15 : simple P15 ∧ simple N15 := by unfold simple; decide

theorem diameter9 : diameter P9 2 ∧ diameter N9 2 := by unfold diameter; decide

theorem diameter15 : diameter P15 3 ∧ diameter N15 3 := by unfold diameter; decide

def phi9 (v : Fin 9) : Fin 9 := ([3, 1, 0, 5, 6, 2, 7, 8, 4] : List (Fin 9))[v.val]!

theorem bij9 : (∀ u v, phi9 u = phi9 v → u = v) ∧ (∀ v, ∃ u, phi9 u = v) := by decide

theorem profiles9 : ∀ u, dds P9 u = dds N9 (phi9 u) := by decide

def phi15 (v : Fin 15) : Fin 15 := ([3, 4, 6, 5, 0, 8, 10, 1, 7, 11, 9, 12, 2, 14, 13] : List (Fin 15))[v.val]!

theorem bij15 : (∀ u v, phi15 u = phi15 v → u = v) ∧ (∀ v, ∃ u, phi15 u = v) := by decide

theorem profiles15 : ∀ u, dds P15 u = dds N15 (phi15 u) := by decide

theorem clique9 : clique5 N9 [0,1,2,3,4] := by unfold clique5; decide

theorem clique15 : clique5 N15 [0,1,2,3,4] := by unfold clique5; decide

-- Mask encoding derived from literal adjacency. No precomputed graph
-- invariant is trusted. OR accumulates the entire union of neighborhoods.
def mask {n : Nat} (G : Graph n) (u : Fin n) : Nat :=
  (vs n).foldl (fun x v => if G u v then x ||| (1 <<< v.val) else x) 0

def masks {n : Nat} (G : Graph n) : List (Nat × Nat) :=
  (vs n).map (fun u => (1 <<< u.val,mask G u))

def pop : Nat → Nat → Nat
  | 0, _ => 0
  | k+1, x => x % 2 + pop k (x / 2)

-- Enumerate every subset of at most 'left' more vertices.  A nonempty
-- selected subset with exterior boundary < k would make this false.
def checkSubsets (n k : Nat) : List (Nat × Nat) → Nat → Nat → Nat → Bool
  | [], _, S, nb => S == 0 || pop n (nb ^^^ (nb &&& S)) ≥ k
  | _, 0, S, nb => S == 0 || pop n (nb ^^^ (nb &&& S)) ≥ k
  | (u,nu)::tail, left+1, S, nb =>
      checkSubsets n k tail (left+1) S nb &&
      checkSubsets n k tail left (S ||| u) (nb ||| nu)

def boundaryCheck {n : Nat} (G : Graph n) (k : Nat) : Bool :=
  checkSubsets n k (masks G) ((n-k+1)/2) 0 0

-- A separating deletion of fewer than k vertices can be extended to a
-- deletion of exactly k-1 while retaining vertices in two components.
-- A smallest remaining component then has at most floor((n-k+1)/2)
-- vertices and exterior boundary at most k-1. Thus this sufficient
-- certificate implies k-connectivity for these n >= k+1.
theorem connP9 : boundaryCheck P9 4 = true := by decide

theorem connN9 : boundaryCheck N9 4 = true := by decide

theorem connP15 : boundaryCheck P15 5 = true := by decide

theorem connN15 : boundaryCheck N15 5 = true := by decide

-- A two-page embedding on a circle: the Hamiltonian cycle is on the
-- equator of the sphere; the two chord lists are drawn in opposite disks.
-- Chord endpoints are positions in the cycle, not original vertex labels.
def page9 : List (Fin 9) := [0,1,2,3,4,5,8,6,7]
def in9 : List (Fin 9 × Fin 9) := [(1,6),(1,7),(1,8),(2,6),(3,6),(4,6)]
def out9 : List (Fin 9 × Fin 9) := [(0,2),(0,3),(0,4),(0,5),(5,7),(5,8)]

def page15 : List (Fin 15) := [0,1,2,3,4,5,6,7,8,10,9,11,13,12,14]
def in15 : List (Fin 15 × Fin 15) := [(1,14),(2,14),(3,10),(3,13),(3,14),(4,6),(4,9),(4,10),(6,8),(6,9),(10,13),(11,13)]
def out15 : List (Fin 15 × Fin 15) := [(0,7),(0,12),(0,13),(1,5),(1,7),(2,4),(2,5),(5,7),(7,12),(8,11),(8,12),(9,11)]

def interleaves {n : Nat} (p q : Fin n × Fin n) : Bool :=
  let (a,b) := p; let (c,d) := q
  (a.val < c.val && c.val < b.val && b.val < d.val) ||
    (c.val < a.val && a.val < d.val && d.val < b.val)

def pageCheck {n : Nat} (ch : List (Fin n × Fin n)) : Bool :=
  ch.all (fun (a,b) => a.val < b.val) &&
    ch.all (fun p => ch.all (fun q => !(interleaves p q)))

def twoPage {n : Nat} (C : List (Fin n)) (a b : List (Fin n × Fin n)) : Graph n :=
  edges (((vs n).map (fun i => ((C[i.val]?).getD i,(C[(i.val+1)%n]?).getD i))) ++
    ((a++b).map (fun (i,j) => ((C[i.val]?).getD i,(C[j.val]?).getD j))))

def embeddingCheck {n : Nat} (G : Graph n) (C : List (Fin n)) (a b : List (Fin n × Fin n)) : Prop :=
  C.Nodup ∧ C.length = n ∧ pageCheck a = true ∧ pageCheck b = true ∧
  ∀ u v, G u v = twoPage C a b u v

theorem planarCert9 : embeddingCheck P9 page9 in9 out9 := by unfold embeddingCheck; decide

theorem planarCert15 : embeddingCheck P15 page15 in15 out15 := by unfold embeddingCheck; decide

#print axioms simple9
#print axioms simple15
#print axioms diameter9
#print axioms diameter15
#print axioms bij9
#print axioms profiles9
#print axioms bij15
#print axioms profiles15
#print axioms clique9
#print axioms clique15
#print axioms connP9
#print axioms connN9
#print axioms connP15
#print axioms connN15
#print axioms planarCert9
#print axioms planarCert15

end LiteralSharp32
