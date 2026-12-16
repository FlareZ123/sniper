import Std

namespace Decycling46
abbrev Edge := Nat × Nat

def disjoint (e f : Edge) : Bool :=
  e.1 != f.1 && e.1 != f.2 && e.2 != f.1 && e.2 != f.2

def matchings : List Edge → List (List Edge)
  | [] => [[]]
  | e::es =>
    let ms := matchings es
    ms ++ ((ms.filter fun m => m.all (disjoint e)).map fun m => e::m)

theorem matchingEnumeration_complete (es m : List Edge)
    (hs : m.Sublist es) (hm : m.Pairwise fun e f => disjoint e f = true) :
    m ∈ matchings es := by
  induction hs with
  | slnil => simp [matchings]
  | cons e h ih =>
    exact List.mem_append.mpr (Or.inl (ih hm))
  | cons_cons e h ih =>
    simp only [List.pairwise_cons] at hm
    apply List.mem_append.mpr
    right
    apply List.mem_map.mpr
    refine ⟨_, ?_, rfl⟩
    apply List.mem_filter.mpr
    exact ⟨ih hm.2, List.all_eq_true.mpr hm.1⟩

def block : List Edge :=
  [(0,3),(1,3),(2,3),(0,4),(1,7),(2,8),(4,5),(5,6),(6,7),
   (8,10),(9,11),(10,12),(11,8),(12,9),(4,9),(5,10),(6,11),(7,12)]

def rest (es m : List Edge) : List Edge := es.filter (fun e => !m.contains e)

def step (es : List Edge) (s : List Nat) : List Nat :=
  s ++ (es.filterMap fun e => if s.contains e.1 then some e.2 else if s.contains e.2 then some e.1 else none)

def reach (es : List Edge) (n : Nat) : List Nat :=
  (List.range n).foldl (fun s _ => (step es s).eraseDups) [0]

def noCross (es : List Edge) (s : List Nat) : Bool :=
  es.all fun e => s.contains e.1 == s.contains e.2

def connected13 (es : List Edge) : Bool :=
  (List.range 13).all (fun i => (reach es 13).contains i)

def badCut (es : List Edge) : Bool :=
  let s := reach es 13
  s.contains 0 && !(List.range 13).all (fun v => s.contains v) && noCross es s

def sixMatchings := (matchings block).filter (fun m => m.length == 6)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem six_matching_count : sixMatchings.length = 38 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem all_six_cut : sixMatchings.all (fun m => badCut (rest block m)) = true := by decide

theorem no_decycling_six (m : List Edge) (hs : m.Sublist block)
    (hm : m.Pairwise fun e f => disjoint e f = true) (hlen : m.length = 6) :
    badCut (rest block m) = true := by
  apply List.all_eq_true.mp all_six_cut m
  apply List.mem_filter.mpr
  exact ⟨matchingEnumeration_complete block m hs hm, by simp [hlen]⟩

def dropIndex (es : List Edge) (i : Nat) : List Edge := (es.zipIdx.filter fun p => p.2 != i).map Prod.fst

def removalWitnesses : List (List Nat) :=
  [[1,6,8,9,10],[0,6,8,9,10],[0,6,8,9,10],[1,6,8,9,10],
   [0,6,8,9,10],[0,6,8,9,10],[0,4,7,9,10],[0,4,6,9,10],
   [0,4,6,9,10],[0,4,6,10,11],[0,4,6,11,12],[0,4,6,9,10],
   [0,4,6,10,11],[0,4,6,11,12],[0,4,7,9,10],[0,4,6,9,10],
   [0,4,6,10,11],[0,4,6,9,10]]

def byIndices (is : List Nat) : List Edge := is.filterMap (fun i => block[i]?)

def validDeletion (i : Nat) (is : List Nat) : Bool :=
  let m := byIndices is
  m.length == 5 && !is.contains i &&
  decide (m.Pairwise (fun e f => disjoint e f = true)) && connected13 (rest (dropIndex block i) m)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem all_edge_removals : (removalWitnesses.zipIdx).all (fun p => validDeletion p.2 p.1) = true := by decide

-- Upper construction: the mask of active outside incidences is 1 through 7.
def upWitnesses : List (List Nat) :=
  [[0,6,8,9,10],[1,6,8,9,10],[0,4,6,9,10],[2,6,8,9,10],
   [0,5,6,8,10],[1,5,6,8,10],[0,4,6,9,10]]

def deg (es : List Edge) (v : Nat) : Nat :=
  (es.filter (fun e => e.1 == v || e.2 == v)).length

def augmented (es : List Edge) (mask v : Nat) : Nat :=
  deg es v + if v < 3 && mask.testBit v then 1 else 0

def upperValid (is : List Nat) (mask : Nat) : Bool :=
  let m := byIndices is
  let es := rest block m
  es.length == 13 && connected13 es &&
  (List.range 13).all (fun v => let d := augmented es mask v; d == 2 || d == 3)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem seven_upper_witnesses : (upWitnesses.zipIdx).all (fun p => upperValid p.1 (p.2+1)) = true := by decide

-- The general obstruction cost identity is arithmetic once degrees/edge counts are supplied.
theorem obstructionCost_identity (m p q deleted c t odd beta : Int)
    (hp : p = 3*m - 2*q) (ht : t=m-odd) (hb : beta=q-deleted-m+c) :
    t+2*c-p=2*deleted-odd+2*beta := by omega

theorem obstructionCost_lower (m p q deleted c t odd beta : Int)
    (hp : p = 3*m - 2*q) (ht : t=m-odd) (hb : beta=q-deleted-m+c)
    (hdeg : odd ≤ 2*deleted) (hforest : 0 ≤ beta)
    (h : odd < 2*deleted ∨ 0 < beta) (hpar : (2*deleted-odd)%2=0) :
    t+2*c ≥ p+2 := by omega

theorem sumCost_bound (k components edges odd : Int)
    (hquot : components ≤ edges+1)
    (hlocal : odd+2*components ≥ 2*edges+2*k) : odd ≥ 2*k-2 := by omega

theorem matching_bound (n k t matching : Int) (h : n=t+2*matching)
    (ht : 2*k-2≤t) : 2*matching≤n-2*k+2 := by omega

theorem counterexample104 : (7*104+8)/16 > 45 ∧ (104+8+15)/16 < 8 := by decide

#print axioms matchingEnumeration_complete
#print axioms six_matching_count
#print axioms all_six_cut
#print axioms no_decycling_six
#print axioms all_edge_removals
#print axioms seven_upper_witnesses
#print axioms obstructionCost_identity
#print axioms obstructionCost_lower
#print axioms sumCost_bound
#print axioms matching_bound
#print axioms counterexample104
end Decycling46
