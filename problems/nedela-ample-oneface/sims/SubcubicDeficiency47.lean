import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace SubcubicDeficiency47

-- A graph is a vertex list and a list of edge occurrences; two occurrences
-- with the same endpoints are distinct edges. Loops are allowed.
abbrev Edge := Nat × Nat
abbrev Graph := List Edge

def samePair (e f : Edge) : Bool :=
  (e.1 == f.1 && e.2 == f.2) || (e.1 == f.2 && e.2 == f.1)

def degree (es : Graph) (v : Nat) : Nat :=
  (es.map fun e => (if e.1 == v then 1 else 0) +
                   (if e.2 == v then 1 else 0)).sum

-- One pass of edge propagation, repeated |V| times. This gives exactly
-- the undirected reachable set, since a shortest path has < |V| edges.
def pass (es : Graph) (s : Nat) : Nat :=
  es.foldl (fun r e =>
    if r.testBit e.1 || r.testBit e.2
    then r ||| (1 <<< e.1) ||| (1 <<< e.2)
    else r) s

def reach (vs : List Nat) (es : Graph) (v : Nat) : Nat :=
  (List.range vs.length).foldl (fun r _ => pass es r) (1 <<< v)

def connected (vs : List Nat) (es : Graph) : Bool :=
  match vs with
  | [] => false
  | v :: _ => vs.all fun w => (reach vs es v).testBit w

def chosen (es : Graph) (mask : Nat) : Graph :=
  ((es.zipIdx).filter fun p => mask.testBit p.2).map Prod.fst

def omitted (es : Graph) (mask : Nat) : Graph :=
  ((es.zipIdx).filter fun p => !(mask.testBit p.2)).map Prod.fst

def treeMasks (vs : List Nat) (es : Graph) : List Nat :=
  (List.range (2 ^ es.length)).filter fun m =>
    let t := chosen es m
    t.length == vs.length - 1 && connected vs t

-- Each nonempty cotree component is counted at its least vertex.
def profile (vs : List Nat) (es : Graph) : List Nat :=
  ((vs.filter fun v =>
     let r := reach vs es v
     !(vs.any fun w => w < v && r.testBit w)).map fun v =>
     let r := reach vs es v
     (es.filter fun e => r.testBit e.1).length).filter (· != 0)

def oddCount (p : List Nat) : Nat :=
  (p.filter fun k => k % 2 == 1).length

def heavyOdd (p : List Nat) : Bool :=
  p.any fun k => 3 ≤ k && k % 2 == 1

def deficiency (vs : List Nat) (es : Graph) : Nat :=
  (treeMasks vs es).foldl
    (fun d m => min d (oddCount (profile vs (omitted es m)))) es.length

def removePair (vs : List Nat) (es : Graph) (e : Edge) :
    List Nat × Graph :=
  (vs.filter fun v => v != e.1 && v != e.2,
   es.filter fun f => f.1 != e.1 && f.1 != e.2 &&
                      f.2 != e.1 && f.2 != e.2)

def goodPairs (vs : List Nat) (es : Graph) : List Edge :=
  es.filter fun e =>
    e.1 != e.2 && (es.filter (samePair e)).length == 1 &&
    degree es e.1 == 3 && degree es e.2 == 3 &&
    connected vs (es.filter fun f => !(samePair e f)) &&
    let h := removePair vs es e
    connected h.1 h.2

-- Expanded dipole (three parallel core edges, each replaced by a digon arm).
def witnessVertices : List Nat := List.range 8
def witness : Graph :=
  [(0,2),(2,3),(2,3),(3,1),
   (0,4),(4,5),(4,5),(5,1),
   (0,6),(6,7),(6,7),(7,1)]

theorem witnessCubic :
    witnessVertices.all (fun v => degree witness v == 3) = true := by decide +kernel

theorem witnessConnected : connected witnessVertices witness = true := by decide +kernel

def witnessProfiles : List (List Nat) :=
  (treeMasks witnessVertices witness).map fun m =>
    profile witnessVertices (omitted witness m)

theorem exactProfileCounts :
    witnessProfiles.length = 150 ∧
    (witnessProfiles.filter fun p => p.length == 2 && p.contains 1 && p.contains 4).length = 48 ∧
    (witnessProfiles.filter fun p => p.length == 3 && p.contains 1 &&
       (p.filter (· == 2)).length == 2).length = 102 := by decide +kernel

theorem witnessNoHeavyOdd :
    witnessProfiles.all (fun p => !(heavyOdd p)) = true := by decide +kernel

theorem witnessDeficiency : deficiency witnessVertices witness = 1 := by decide +kernel

theorem witnessGoodPairs :
    (goodPairs witnessVertices witness).length = 6 ∧
    (goodPairs witnessVertices witness).all (fun e =>
      let h := removePair witnessVertices witness e
      deficiency h.1 h.2 == 2) = true := by decide +kernel

-- Local arithmetic of extending a spanning tree after deletion of a good pair.
-- k is the number of old odd components hit by the three-edge connector.
theorem connectorBound (d k : Nat) (hk : k ≤ 2) (hd : k ≤ d) :
    let d' := d-k+(k+3)%2
    if (k+3)%2 = 1 then d'-1 ≤ d else d'+1 = d := by
  by_cases h0 : k = 0
  · subst k; simp
  by_cases h1 : k = 1
  · subst k; simp; omega
  have h2 : k = 2 := by omega
  subst k; simp

-- One new edge joins (possibly equal) components with k odd members.
-- Adding the edge changes the odd-component count by at most one.
theorem mergeBound (d k : Nat) (hk : k ≤ 2) (hd : k ≤ d) :
    d-k+(k+1)%2 ≤ d+1 := by omega

-- The two alternatives have the right genus parity. If no heavy odd
-- component exists but a good pair does, the conversion lemma excludes
-- beta <= 4, and the degree bound forces at least eight vertices.
theorem minimumOrder (n m : Nat) (hdegree : 2*m ≤ 3*n)
    (hbeta : 5 ≤ m+1-n) : 8 ≤ n := by omega

#print axioms exactProfileCounts
#print axioms witnessNoHeavyOdd
#print axioms witnessDeficiency
#print axioms witnessGoodPairs
#print axioms connectorBound
#print axioms mergeBound
#print axioms minimumOrder

end SubcubicDeficiency47
