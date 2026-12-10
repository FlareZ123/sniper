import Std
set_option maxHeartbeats 0
set_option maxRecDepth 1000000
namespace PlanarRadius40

-- Literal 12-vertex quotient graph. See qmap and original triangular grid below.
def vertices : List Nat := List.range 12
def adjMasks : List Nat := [2334,2085,107,213,393,3654,684,1880,3217,1248,2976,1315]
def adjMask (u : Nat) : Nat := adjMasks[u]!
def edge (u v : Nat) : Bool := u < 12 && v < 12 && (adjMask u).testBit v

theorem adj_correct {u v : Nat} (hu : u∈vertices) (hv : v∈vertices) : (adjMask u).testBit v = edge u v := by
  have hu' : u<12 := by simpa [vertices] using hu
  have hv' : v<12 := by simpa [vertices] using hv
  simp [edge,hu',hv']

-- Exact quotient of the planar triangular lattice disk and its exterior apex.
def triples : List (Nat × Nat × Nat) := (List.range 6).flatMap fun i =>
  (List.range (6-i)).map fun j => (i,j,5-i-j)
def original : List Nat := List.range 22
def ad (x y : Nat) := x-y+(y-x)
def boundary (u : Nat) : Bool :=
  let (i,j,k) := triples[u]!
  i==0 || j==0 || k==0
def originalEdge (u v : Nat) : Bool :=
  if u>=22 || v>=22 then false else
  if u==21 then v<21 && boundary v else
  if v==21 then u<21 && boundary u else
  let (i,j,k) := triples[u]!
  let (a,b,c) := triples[v]!
  ad i a + ad j b + ad k c == 2

def qmap : List Nat := [0,0,0,0,0,0,1,2,3,4,0,5,6,7,8,5,9,10,5,5,5,11]
def q (u : Nat) : Nat := qmap[u]!
def qedge (u v : Nat) : Bool := u != v && original.any (fun x =>
    q x == u && original.any (fun y => q y == v && originalEdge x y))

theorem qmap_valid : original.all (fun v => q v < 12) = true := by decide
theorem qmap_surj : vertices.all (fun u => original.any (fun v => q v == u)) = true := by decide
theorem quotient_literal : vertices.all (fun u => vertices.all (fun v => edge u v == qedge u v)) = true := by decide
-- Nontrivial fibers are connected via these paths. Other fibers are singletons.
def fiber0path : List Nat := [0,1,2,3,4,5,10]
def fiber5path : List Nat := [11,15,18,19,20]
def consecutive : List Nat → Bool
  | [] => true
  | [_] => true
  | x::y::xs => originalEdge x y && consecutive (y::xs)
theorem connected_fiber0 : consecutive fiber0path = true := by decide
theorem connected_fiber5 : consecutive fiber5path = true := by decide
theorem fiber0_exact : original.filter (fun v => q v == 0) = fiber0path := by decide
theorem fiber5_exact : original.filter (fun v => q v == 5) = fiber5path := by decide
theorem other_fibers_single : (vertices.filter (fun u => u != 0 && u != 5)).all
    (fun u => (original.filter (fun v => q v == u)).length == 1) = true := by decide

def maskOf : List Nat → Nat
  | [] => 0
  | v::vs => 2^v ||| maskOf vs

theorem maskOf_bit (s : List Nat) (v : Nat) : (maskOf s).testBit v = true ↔ v∈s := by
  induction s with
  | nil => simp [maskOf]
  | cons u us ih =>
    simp only [maskOf, Nat.testBit_or, Nat.testBit_two_pow, Bool.or_eq_true, decide_eq_true_eq, ih, List.mem_cons]
    rw [eq_comm (a:=u) (b:=v)]

def aliveMask (s : List Nat) : Nat := maskOf vertices ^^^ maskOf s

theorem alive_correct {s : List Nat} {v : Nat} (hv : v∈vertices) : (aliveMask s).testBit v = true ↔ v∉s := by
  rw [aliveMask,Nat.testBit_xor,(maskOf_bit vertices v).mpr hv]
  cases h : (maskOf s).testBit v with
  | false => simp [show v∉s from fun hm => by have := (maskOf_bit s v).mpr hm; simp_all]
  | true => simp [(maskOf_bit s v).mp h]

def expand (reached : Nat) : List Nat → Nat
  | [] => 0
  | u::us => (if reached.testBit u then adjMask u else 0) ||| expand reached us

theorem expand_bit (reached v : Nat) (us : List Nat) : (expand reached us).testBit v = true ↔
    ∃ u∈us, reached.testBit u = true ∧ (adjMask u).testBit v = true := by
  induction us with
  | nil => simp [expand]
  | cons u us ih =>
    simp only [expand, Nat.testBit_or, Bool.or_eq_true, ih, List.mem_cons]
    by_cases h : reached.testBit u = true
    · simp [h]
    · have h' : reached.testBit u = false := Bool.eq_false_iff.mpr h
      simp [h']

def grow (alive reached : Nat) : Nat := (reached ||| expand reached vertices) &&& alive
def reach (alive root : Nat) : Nat → Nat
  | 0 => if alive.testBit root then 2^root else 0
  | k+1 => grow alive (reach alive root k)

inductive AliveReach (s : List Nat) (root : Nat) : Nat → Prop where
  | start (h : root∉s) (hv : root∈vertices) : AliveReach s root root
  | step {u v : Nat} (hu : AliveReach s root u) (hv : v∈vertices) (ha : v∉s)
      (he : edge u v = true) : AliveReach s root v

theorem reach_sound (s : List Nat) (root : Nat) (hr : root∈vertices) (k v : Nat) (hv : v∈vertices)
    (h : (reach (aliveMask s) root k).testBit v = true) : AliveReach s root v := by
  induction k generalizing v with
  | zero =>
    by_cases ha : (aliveMask s).testBit root = true
    · simp [reach,ha,Nat.testBit_two_pow] at h
      subst v
      exact .start ((alive_correct hr).mp ha) hr
    · simp [reach,ha] at h
  | succ k ih =>
    simp only [reach,grow,Nat.testBit_and,Nat.testBit_or,Bool.and_eq_true,Bool.or_eq_true] at h
    rcases h with ⟨h|h,ha⟩
    · exact ih v hv h
    · obtain ⟨u,hu,hu',he⟩ := (expand_bit _ _ _).mp h
      exact .step (ih u hu hu') hv ((alive_correct hv).mp ha) ((adj_correct hu hv) ▸ he)

def reachedList (s : List Nat) (root : Nat) : List Nat :=
  vertices.filter fun v => (reach (aliveMask s) root 2).testBit v

def good (s : List Nat) : Bool :=
  vertices.any fun root => !(s.contains root) &&
      decide ((vertices.length-s.length+1)/2 < (reachedList s root).length)

-- Every sublist of length at most k occurs; duplicates/order never encode a set twice.
def subsetsLE : Nat → List Nat → List (List Nat)
  | _, [] => [[]]
  | 0, _::_ => [[]]
  | k+1, x::xs => subsetsLE (k+1) xs ++ (subsetsLE k xs).map (x::·)

theorem subsetsLE_complete {s vs : List Nat} (h : s.Sublist vs) (k : Nat) (hk : s.length≤k) : s∈subsetsLE k vs := by
  induction h generalizing k with
  | slnil => simp [subsetsLE]
  | @cons l₁ l₂ x h ih =>
    cases k with
    | zero => have hh : l₁=[] := List.length_eq_zero_iff.mp (by omega); subst l₁; simp [subsetsLE]
    | succ k => simp [subsetsLE,ih (k+1) hk]
  | cons_cons x h ih =>
    cases k with
    | zero => simp at hk
    | succ k =>
      have hh := ih k (by simpa using hk)
      simp [subsetsLE,hh]


-- All 1586 subsets of cardinality 0,...,5. Ordinary kernel reduction.
def tailFrom (i : Nat) : List Nat := List.range' i (12-i)
theorem certTail12 : (subsetsLE 5 (tailFrom 12)).all good = true := by decide
theorem certHead11 : (subsetsLE 4 (tailFrom 12)).all (fun t => good (11::t)) = true := by decide
theorem certTail11 : (subsetsLE 5 (tailFrom 11)).all good = true := by
  rw [show tailFrom 11 = 11 :: tailFrom 12 by decide, subsetsLE, List.all_append, List.all_map, certTail12]
  simp only [Function.comp_def, certHead11, Bool.and_self]
theorem certHead10 : (subsetsLE 4 (tailFrom 11)).all (fun t => good (10::t)) = true := by decide
theorem certTail10 : (subsetsLE 5 (tailFrom 10)).all good = true := by
  rw [show tailFrom 10 = 10 :: tailFrom 11 by decide, subsetsLE, List.all_append, List.all_map, certTail11]
  simp only [Function.comp_def, certHead10, Bool.and_self]
theorem certHead9 : (subsetsLE 4 (tailFrom 10)).all (fun t => good (9::t)) = true := by decide
theorem certTail9 : (subsetsLE 5 (tailFrom 9)).all good = true := by
  rw [show tailFrom 9 = 9 :: tailFrom 10 by decide, subsetsLE, List.all_append, List.all_map, certTail10]
  simp only [Function.comp_def, certHead9, Bool.and_self]
theorem certHead8 : (subsetsLE 4 (tailFrom 9)).all (fun t => good (8::t)) = true := by decide
theorem certTail8 : (subsetsLE 5 (tailFrom 8)).all good = true := by
  rw [show tailFrom 8 = 8 :: tailFrom 9 by decide, subsetsLE, List.all_append, List.all_map, certTail9]
  simp only [Function.comp_def, certHead8, Bool.and_self]
theorem certHead7 : (subsetsLE 4 (tailFrom 8)).all (fun t => good (7::t)) = true := by decide
theorem certTail7 : (subsetsLE 5 (tailFrom 7)).all good = true := by
  rw [show tailFrom 7 = 7 :: tailFrom 8 by decide, subsetsLE, List.all_append, List.all_map, certTail8]
  simp only [Function.comp_def, certHead7, Bool.and_self]
theorem certHead6 : (subsetsLE 4 (tailFrom 7)).all (fun t => good (6::t)) = true := by decide
theorem certTail6 : (subsetsLE 5 (tailFrom 6)).all good = true := by
  rw [show tailFrom 6 = 6 :: tailFrom 7 by decide, subsetsLE, List.all_append, List.all_map, certTail7]
  simp only [Function.comp_def, certHead6, Bool.and_self]
theorem certHead5 : (subsetsLE 4 (tailFrom 6)).all (fun t => good (5::t)) = true := by decide
theorem certTail5 : (subsetsLE 5 (tailFrom 5)).all good = true := by
  rw [show tailFrom 5 = 5 :: tailFrom 6 by decide, subsetsLE, List.all_append, List.all_map, certTail6]
  simp only [Function.comp_def, certHead5, Bool.and_self]
theorem certHead4 : (subsetsLE 4 (tailFrom 5)).all (fun t => good (4::t)) = true := by decide
theorem certTail4 : (subsetsLE 5 (tailFrom 4)).all good = true := by
  rw [show tailFrom 4 = 4 :: tailFrom 5 by decide, subsetsLE, List.all_append, List.all_map, certTail5]
  simp only [Function.comp_def, certHead4, Bool.and_self]
theorem certHead3 : (subsetsLE 4 (tailFrom 4)).all (fun t => good (3::t)) = true := by decide
theorem certTail3 : (subsetsLE 5 (tailFrom 3)).all good = true := by
  rw [show tailFrom 3 = 3 :: tailFrom 4 by decide, subsetsLE, List.all_append, List.all_map, certTail4]
  simp only [Function.comp_def, certHead3, Bool.and_self]
theorem certHead2 : (subsetsLE 4 (tailFrom 3)).all (fun t => good (2::t)) = true := by decide
theorem certTail2 : (subsetsLE 5 (tailFrom 2)).all good = true := by
  rw [show tailFrom 2 = 2 :: tailFrom 3 by decide, subsetsLE, List.all_append, List.all_map, certTail3]
  simp only [Function.comp_def, certHead2, Bool.and_self]
theorem certHead1 : (subsetsLE 4 (tailFrom 2)).all (fun t => good (1::t)) = true := by decide
theorem certTail1 : (subsetsLE 5 (tailFrom 1)).all good = true := by
  rw [show tailFrom 1 = 1 :: tailFrom 2 by decide, subsetsLE, List.all_append, List.all_map, certTail2]
  simp only [Function.comp_def, certHead1, Bool.and_self]
theorem certHead0 : (subsetsLE 4 (tailFrom 1)).all (fun t => good (0::t)) = true := by decide
theorem certTail0 : (subsetsLE 5 (tailFrom 0)).all good = true := by
  rw [show tailFrom 0 = 0 :: tailFrom 1 by decide, subsetsLE, List.all_append, List.all_map, certTail1]
  simp only [Function.comp_def, certHead0, Bool.and_self]
theorem literal_small_deletions : (subsetsLE 5 vertices).all good = true := by
  rw [show vertices = tailFrom 0 by decide]
  exact certTail0

-- Finite graph semantic condition, equivalent to each surviving connected
-- component having size at most ceil((12-|S|)/2).
def WellSplitting (s : List Nat) : Prop :=
  ∀ root∈vertices, root∉s → ∀ t : List Nat, t.Sublist vertices →
    (∀ v∈t, AliveReach s root v) → t.length ≤ (vertices.length-s.length+1)/2

theorem vertices_nodup : vertices.Nodup := by decide
noncomputable def componentList (s : List Nat) (root : Nat) : List Nat := by
  classical
  exact vertices.filter fun v => decide (AliveReach s root v)

theorem componentList_spec (s : List Nat) (root v : Nat) : v∈componentList s root ↔ v∈vertices ∧ AliveReach s root v := by
  classical
  simp [componentList]

theorem wellSplitting_iff_components (s : List Nat) : WellSplitting s ↔
    ∀ root∈vertices, root∉s → (componentList s root).length ≤ (vertices.length-s.length+1)/2 := by
  classical
  constructor
  · intro h root hr ha
    apply h root hr ha (componentList s root)
    · unfold componentList; exact List.filter_sublist
    · intro v hv; exact ((componentList_spec s root v).mp hv).2
  · intro h root hr ha t ht hc
    have hl : t.length ≤ (componentList s root).length :=
      (ht.nodup vertices_nodup).length_le_of_subset (fun v hv => (componentList_spec s root v).mpr ⟨ht.mem hv,hc v hv⟩)
    exact Nat.le_trans hl (h root hr ha)

theorem no_small_well_splitting {s : List Nat} (hs : s.Sublist vertices) (hk : s.length≤5) : ¬WellSplitting s := by
  intro h
  have hg := List.all_eq_true.mp literal_small_deletions s (subsetsLE_complete hs 5 hk)
  obtain ⟨root,hr,hg⟩ := List.any_eq_true.mp hg
  simp only [Bool.and_eq_true] at hg
  obtain ⟨ha,hlarge⟩ := hg
  have hn : root∉s := by simpa using ha
  have hlt : (vertices.length-s.length+1)/2 < (reachedList s root).length := of_decide_eq_true hlarge
  have hsub : (reachedList s root).Sublist vertices := List.filter_sublist
  have hall : ∀ v∈reachedList s root, AliveReach s root v := by
    intro v hv
    have hh := List.mem_filter.mp hv
    exact reach_sound s root hr 2 v hh.1 hh.2
  exact Nat.not_lt_of_ge (h root hr hn _ hsub hall) hlt

-- Upper certificate: remove six vertices, leaving two anticomplete 3-sets.
def cut : List Nat := [0,1,3,5,7,10]
def left : List Nat := [2, 6, 9]
def right : List Nat := [4, 8, 11]
theorem cut_sublist : cut.Sublist vertices := by decide
theorem literal_partition : vertices.all (fun v => cut.contains v || left.contains v || right.contains v) = true := by decide
theorem literal_no_cross : left.all (fun u => right.all (fun v => !edge u v && !edge v u)) = true := by decide
theorem survivor_side (v : Nat) (hv : v∈vertices) (ha : v∉cut) : v∈left ∨ v∈right := by
  have hh := List.all_eq_true.mp literal_partition v hv
  simp [ha] at hh
  exact hh

theorem sideReach (s : List Nat) (root v : Nat) (hr : AliveReach s root v)
    (hroot : root∈left) (hpartition : ∀ u∈vertices, u∉s → u∈left ∨ u∈right) : v∈left := by
  induction hr with
  | start => exact hroot
  | @step u v hu hv ha he ih =>
    rcases hpartition v hv ha with hl|hr
    · exact hl
    · have hc := List.all_eq_true.mp (List.all_eq_true.mp literal_no_cross u ih) v hr
      simp [he] at hc

theorem sideReachRight (s : List Nat) (root v : Nat) (hr : AliveReach s root v)
    (hroot : root∈right) (hpartition : ∀ u∈vertices, u∉s → u∈left ∨ u∈right) : v∈right := by
  induction hr with
  | start => exact hroot
  | @step u v hu hv ha he ih =>
    rcases hpartition v hv ha with hl|hr
    · have hc := List.all_eq_true.mp (List.all_eq_true.mp literal_no_cross v hl) u ih
      simp [he] at hc
    · exact hr

theorem wellSplitting_cut : WellSplitting cut := by
  intro root hr ha t ht hc
  rcases survivor_side root hr ha with hl|hr'
  · have hh : t.length≤left.length := (ht.nodup vertices_nodup).length_le_of_subset
      (fun v hv => sideReach cut root v (hc v hv) hl survivor_side)
    exact Nat.le_trans hh (by decide)
  · have hh : t.length≤right.length := (ht.nodup vertices_nodup).length_le_of_subset
      (fun v hv => sideReachRight cut root v (hc v hv) hr' survivor_side)
    exact Nat.le_trans hh (by decide)

-- Direct semantic radius bound, not a graph distance guessed from coordinates.
def path2 (u v : Nat) : Bool := u==v || edge u v || vertices.any (fun w => edge u w && edge w v)
theorem literal_radius : vertices.all (path2 2) = true := by decide
theorem radius_le_two : ∀ v∈vertices, v=2 ∨ edge 2 v=true ∨ ∃ w∈vertices, edge 2 w=true ∧ edge w v=true := by
  intro v hv
  have hh := List.all_eq_true.mp literal_radius v hv
  simp only [path2, Bool.or_eq_true, beq_iff_eq,List.any_eq_true,Bool.and_eq_true] at hh
  rcases hh with (he|he)|hw
  · exact Or.inl he.symm
  · exact Or.inr (Or.inl he)
  · exact Or.inr (Or.inr hw)

theorem literal_no_universal : vertices.all (fun u => vertices.any (fun v => u != v && !edge u v)) = true := by decide
theorem radius_not_one : ∀ u∈vertices, ∃ v∈vertices, u≠v ∧ edge u v=false := by
  intro u hu
  have hh := List.all_eq_true.mp literal_no_universal u hu
  simpa [List.any_eq_true] using hh

theorem no_loops : vertices.all (fun u => !edge u u) = true := by decide
theorem symmetric_edges : vertices.all (fun u => vertices.all (fun v => edge u v == edge v u)) = true := by decide


-- Every edge deletion admits an explicit five-vertex cut whose surviving
-- vertices split into two anticomplete sets of size at most four.
abbrev EdgeCut := Nat × Nat × List Nat × List Nat × List Nat
def edgeCuts : List EdgeCut := [
  (0, 1, [2, 3, 7, 10, 11], [0, 4, 8], [1, 5, 6, 9]),
  (0, 2, [1, 3, 5, 7, 10], [0, 4, 8, 11], [2, 6, 9]),
  (0, 3, [2, 4, 5, 7, 10], [0, 1, 8, 11], [3, 6, 9]),
  (0, 4, [2, 3, 5, 8, 10], [0, 1, 11], [4, 6, 7, 9]),
  (0, 8, [3, 4, 5, 6, 11], [0, 1, 2], [7, 8, 9, 10]),
  (0, 11, [1, 2, 6, 7, 8], [0, 3, 4], [5, 9, 10, 11]),
  (1, 2, [0, 3, 5, 7, 10], [1, 4, 8, 11], [2, 6, 9]),
  (1, 5, [2, 3, 7, 8, 11], [0, 1, 4], [5, 6, 9, 10]),
  (1, 11, [0, 3, 5, 7, 9], [1, 2, 6], [4, 8, 10, 11]),
  (2, 3, [0, 5, 6, 8, 10], [1, 2, 11], [3, 4, 7, 9]),
  (2, 5, [0, 1, 6, 7, 8], [2, 3, 4], [5, 9, 10, 11]),
  (2, 6, [0, 3, 5, 8, 10], [1, 2, 11], [4, 6, 7, 9]),
  (3, 4, [0, 1, 5, 7, 9], [2, 3, 6], [4, 8, 10, 11]),
  (3, 6, [0, 2, 7, 10, 11], [1, 5, 6, 9], [3, 4, 8]),
  (3, 7, [0, 4, 5, 6, 11], [1, 2, 3], [7, 8, 9, 10]),
  (4, 7, [2, 3, 5, 8, 10], [0, 1, 4, 11], [6, 7, 9]),
  (4, 8, [0, 1, 5, 6, 7], [2, 3, 4], [8, 9, 10, 11]),
  (5, 6, [0, 2, 7, 8, 9], [1, 5, 10, 11], [3, 4, 6]),
  (5, 9, [0, 2, 6, 8, 10], [1, 5, 11], [3, 4, 7, 9]),
  (5, 10, [0, 3, 6, 9, 11], [1, 2, 5], [4, 7, 8, 10]),
  (5, 11, [0, 1, 3, 7, 10], [2, 5, 6, 9], [4, 8, 11]),
  (6, 7, [0, 3, 5, 9, 11], [1, 2, 6], [4, 7, 8, 10]),
  (6, 9, [0, 1, 4, 5, 7], [2, 3, 6], [8, 9, 10, 11]),
  (7, 8, [0, 2, 4, 5, 10], [1, 8, 11], [3, 6, 7, 9]),
  (7, 9, [0, 2, 6, 8, 10], [1, 5, 9, 11], [3, 4, 7]),
  (7, 10, [0, 2, 5, 8, 9], [1, 10, 11], [3, 4, 6, 7]),
  (8, 10, [0, 2, 6, 7, 11], [1, 5, 9, 10], [3, 4, 8]),
  (8, 11, [0, 2, 6, 7, 10], [1, 5, 9, 11], [3, 4, 8]),
  (9, 10, [0, 1, 3, 5, 7], [2, 6, 9], [4, 8, 10, 11]),
  (10, 11, [0, 3, 5, 6, 8], [1, 2, 11], [4, 7, 9, 10])
]
def afterEdgeRemoval (x y u v : Nat) : Bool :=
  edge u v && !((u==x && v==y) || (u==y && v==x))
def validEdgeCut (c : EdgeCut) : Bool :=
  let (x,y,S,A,B) := c
  x<y && edge x y && S.length==5 && A.length≤4 && B.length≤4 &&
  vertices.all (fun v => S.contains v || A.contains v || B.contains v) &&
  (S.all fun v => vertices.contains v) &&
  decide S.Nodup &&
  A.all (fun u => B.all (fun v => !afterEdgeRemoval x y u v && !afterEdgeRemoval x y v u))
theorem literal_edge_minimality : vertices.all (fun x => vertices.all (fun y =>
  !(x<y && edge x y) || edgeCuts.any (fun c => c.1==x && c.2.1==y && validEdgeCut c))) = true := by decide

#print axioms literal_edge_minimality
#print axioms quotient_literal
#print axioms connected_fiber0
#print axioms connected_fiber5
#print axioms literal_small_deletions
#print axioms reach_sound
#print axioms subsetsLE_complete
#print axioms wellSplitting_iff_components
#print axioms no_small_well_splitting
#print axioms wellSplitting_cut
#print axioms radius_le_two
#print axioms radius_not_one
end PlanarRadius40
