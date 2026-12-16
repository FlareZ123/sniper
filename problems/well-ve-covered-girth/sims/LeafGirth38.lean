import Std

/- Finite attachment lemma for the 14-vertex W core. All decisions use kernel
   reduction (decide), not native_decide. The all-order graph interface is
   given in the accompanying manuscript. -/
namespace LeafGirth38
abbrev Edge := Nat × Nat
abbrev Contact := Nat × Nat

def core : List Edge := [(0,1),(0,2),(3,4),(3,5),(6,7),(6,8),(6,9),
  (10,11),(10,12),(10,13),(1,4),(2,7),(2,11),(5,8),(5,12),(9,13)]

def adjacent (edges : List Edge) (u v : Nat) : Bool :=
  edges.any fun e => (e.1 == u && e.2 == v) || (e.1 == v && e.2 == u)

def neigh (u : Nat) : List Nat :=
  core.filterMap fun e => if e.1 == u then some e.2 else if e.2 == u then some e.1 else none

-- At most k edges; repetition allowed, which does not weaken the necessary
-- exclusion: erasing repeated vertices gives a simple path of no greater length.
def near : Nat → Nat → Nat → Bool
  | 0, u, v => u == v
  | k+1, u, v => u == v || (neigh u).any (fun w => near k w v)

def pairOK (a b : Contact) : Bool :=
  !near (if a.2 == b.2 then 4 else 2) a.1 b.1

def admissible : List Contact → Bool
  | [] => true
  | a::r => r.all (pairOK a) && admissible r

-- One contact per core block. The choices are in a fixed order; nonempty
-- lists get ports relabelled by first occurrence (restricted growth strings).
def positions : List (List Nat) :=
  ([none,some 1,some 2] : List (Option Nat)).flatMap fun a =>
  ([none,some 4,some 5] : List (Option Nat)).flatMap fun b =>
  ([none,some 7,some 8,some 9] : List (Option Nat)).flatMap fun c =>
  ([none,some 11,some 12,some 13] : List (Option Nat)).map fun d =>
  [a,b,c,d].filterMap id

-- Generate all restricted growth strings, starting with no ports used.
def partitions : Nat → Nat → List (List Nat)
  | 0, _ => [[]]
  | k+1, used => (List.range (used+1)).flatMap fun p =>
    (partitions k (max used (p+1))).map (fun r => p::r)

def casesFor (vs : List Nat) : List (List Contact) :=
  if vs.isEmpty then [] else (partitions vs.length 0).map (List.zip vs)

def patterns : List (List Contact) := positions.flatMap casesFor

def extEdges (cs : List Contact) : List Edge :=
  core ++ [(14,15)] ++
  ((cs.map Prod.snd).eraseDups.map (fun p => (14,16+p))) ++
  (cs.map fun c => (c.1,16+c.2))

def covered (es : List Edge) (s : List Nat) (v : Nat) : Bool :=
  s.any fun u => u == v || adjacent es u v

def isolating (es : List Edge) (s : List Nat) : Bool :=
  es.all fun e => covered es s e.1 || covered es s e.2

def independent (es : List Edge) (s : List Nat) : Bool :=
  es.all fun e => !(s.contains e.1 && s.contains e.2)

def triples : List (List Nat) :=
  [[0,5,9],[0,5,13],[0,6,12],[0,8,10],[1,6,10],[1,6,11],
   [1,6,12],[1,7,10],[1,7,12],[1,8,10],[1,8,11],[2,3,9],
   [2,3,13],[2,5,6],[2,5,9],[2,5,10]]

def validWitness (cs : List Contact) (s : List Nat) : Bool :=
  s.length == 4 && s.eraseDups.length == 4 &&
  s.all (fun v => v < 14 || ((cs.map Prod.snd).any fun p => v == 16+p)) &&
  (s.any fun v => v >= 16) && independent (extEdges cs) s && isolating (extEdges cs) s

def hasWitness (cs : List Contact) : Bool :=
  triples.any fun t => (cs.map Prod.snd).eraseDups.any fun p =>
    validWitness cs (t ++ [16+p])

def test (cs : List Contact) : Bool := !admissible cs || hasWitness cs

def goodPositions (vs : List Nat) : Bool := (casesFor vs).all test

set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem all_positions : positions.all goodPositions = true := by decide

-- These are independently useful exact cardinality checks.
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem admissible_count : (patterns.filter admissible).length = 89 := by decide

-- List.all semantic bridge: every actual listed pattern that passes the
-- necessary distance test has a genuine independent four-vertex isolator.
theorem pattern_complete (vs : List Nat) (cs : List Contact)
    (hv : vs ∈ positions) (hc : cs ∈ casesFor vs) (ha : admissible cs = true) :
    hasWitness cs = true := by
  have h := List.all_eq_true.mp all_positions vs hv
  have h' := List.all_eq_true.mp h cs hc
  simpa [test, ha] using h'

theorem explicit_witness (cs : List Contact) (h : hasWitness cs = true) :
    ∃ s : List Nat, validWitness cs s = true := by
  simp only [hasWitness, List.any_eq_true] at h
  obtain ⟨t, _, p, _, hp⟩ := h
  exact ⟨t ++ [16+p], hp⟩

#print axioms all_positions
#print axioms admissible_count
#print axioms pattern_complete
#print axioms explicit_witness
end LeafGirth38
