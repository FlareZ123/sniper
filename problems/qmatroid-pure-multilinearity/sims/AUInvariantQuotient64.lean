import Std

namespace AUInvariantQuotient64
set_option maxRecDepth 100000
set_option maxHeartbeats 0

/- All vectors are encoded as 9*x + 3*y + z, with ternary digits.
   Matrices are stored by columns. No external library or native_decide. -/
structure Mat where
  a : Nat
  b : Nat
  c : Nat
  deriving DecidableEq, BEq, Repr

def x (v : Nat) := v / 9 % 3
def y (v : Nat) := v / 3 % 3
def z (v : Nat) := v % 3
def vec (a b c : Nat) := 9 * (a % 3) + 3 * (b % 3) + c % 3
def add (u v : Nat) := vec (x u + x v) (y u + y v) (z u + z v)
def smul (t v : Nat) := vec (t * x v) (t * y v) (t * z v)
def mv (M : Mat) (v : Nat) :=
  vec (x v*x M.a + y v*x M.b + z v*x M.c)
      (x v*y M.a + y v*y M.b + z v*y M.c)
      (x v*z M.a + y v*z M.b + z v*z M.c)
def comp (M N : Mat) : Mat := ⟨mv M N.a, mv M N.b, mv M N.c⟩
def det (u v w : Nat) :=
  (x u * y v * z w + y u * z v * x w + z u * x v * y w +
   2 * (z u * y v * x w + y u * x v * z w + x u * z v * y w)) % 3

def I : Mat := ⟨9,3,1⟩
def companion (c : Nat) : Mat := ⟨3,1,c⟩
def A0 : Mat := companion 19
def B0 : Mat := ⟨1,12,5⟩
def projective : List Nat := [1,3,4,5,9,10,11,12,13,14,15,16,17]
def vectors : List Nat := List.range 27
def nonzero : List Nat := (List.range 27).drop 1

def valid (A B : Mat) : Bool := projective.all fun v => det v (mv A v) (mv B v) != 0

def combination (r : Nat) : Mat :=
  ⟨add (add (smul (x r) I.a) (smul (y r) A0.a)) (smul (z r) B0.a),
   add (add (smul (x r) I.b) (smul (y r) A0.b)) (smul (z r) B0.b),
   add (add (smul (x r) I.c) (smul (y r) A0.c)) (smul (z r) B0.c)⟩

-- A cubic companion is irreducible exactly when it has no base-field root.
def irreducible (c : Nat) : Bool := (List.range 3).all fun t =>
  (t*t*t + 2*(z c*t*t + y c*t + x c)) % 3 != 0

theorem companion_types : (vectors.filter irreducible) = [11,12,13,17,19,21,23,25] := by decide

theorem canonical_division : valid A0 B0 = true := by decide

theorem canonical_noncommuting : comp A0 B0 ≠ comp B0 A0 := by decide

-- Every listed witness explicitly conjugates the canonical noncommuting
-- pencil, with a change of its two nonidentity basis members.
def witnessTable : List (Nat × Nat × Nat × Nat × Nat × Nat) := [
  (11, 11, 21, 6, 1, 17),
  (11, 12, 8, 6, 11, 11),
  (11, 12, 16, 6, 16, 5),
  (11, 13, 6, 6, 13, 12),
  (11, 13, 21, 6, 23, 1),
  (11, 17, 14, 6, 14, 3),
  (11, 17, 25, 6, 1, 13),
  (11, 21, 8, 6, 1, 9),
  (11, 21, 25, 6, 8, 15),
  (11, 23, 6, 6, 5, 14),
  (11, 23, 14, 6, 10, 16),
  (11, 25, 16, 6, 20, 10),
  (11, 25, 22, 6, 1, 4),
  (12, 11, 8, 1, 24, 15),
  (12, 11, 16, 1, 21, 10),
  (12, 12, 22, 1, 24, 17),
  (12, 13, 16, 1, 25, 4),
  (12, 13, 21, 1, 23, 12),
  (12, 17, 5, 1, 4, 3),
  (12, 17, 6, 1, 24, 1),
  (12, 19, 5, 1, 7, 14),
  (12, 19, 22, 1, 22, 13),
  (12, 23, 4, 1, 24, 16),
  (12, 23, 6, 1, 5, 9),
  (12, 25, 8, 1, 12, 11),
  (12, 25, 21, 1, 16, 5),
  (13, 11, 6, 4, 20, 15),
  (13, 11, 21, 4, 1, 13),
  (13, 12, 16, 4, 6, 3),
  (13, 12, 21, 4, 21, 16),
  (13, 13, 4, 4, 6, 17),
  (13, 19, 3, 4, 11, 10),
  (13, 19, 17, 4, 6, 11),
  (13, 21, 3, 4, 23, 4),
  (13, 21, 7, 4, 25, 12),
  (13, 23, 4, 4, 7, 9),
  (13, 23, 7, 4, 6, 14),
  (13, 25, 6, 4, 15, 1),
  (13, 25, 16, 4, 2, 5),
  (17, 11, 14, 15, 17, 14),
  (17, 11, 25, 15, 22, 16),
  (17, 12, 5, 15, 19, 5),
  (17, 12, 6, 15, 23, 11),
  (17, 17, 14, 15, 13, 17),
  (17, 19, 13, 15, 13, 4),
  (17, 19, 25, 15, 5, 10),
  (17, 21, 5, 15, 11, 15),
  (17, 21, 24, 15, 13, 9),
  (17, 23, 3, 15, 13, 13),
  (17, 23, 13, 15, 26, 3),
  (17, 25, 3, 15, 8, 1),
  (17, 25, 6, 15, 25, 12),
  (19, 12, 5, 3, 1, 9),
  (19, 12, 22, 3, 8, 15),
  (19, 13, 3, 3, 5, 14),
  (19, 13, 17, 3, 10, 16),
  (19, 17, 13, 3, 20, 10),
  (19, 17, 25, 3, 1, 4),
  (19, 19, 24, 3, 1, 17),
  (19, 21, 5, 3, 11, 11),
  (19, 21, 13, 3, 16, 5),
  (19, 23, 3, 3, 13, 12),
  (19, 23, 24, 3, 23, 1),
  (19, 25, 17, 3, 14, 3),
  (19, 25, 22, 3, 1, 13),
  (21, 11, 8, 2, 7, 14),
  (21, 11, 25, 2, 22, 13),
  (21, 13, 3, 2, 5, 9),
  (21, 13, 7, 2, 24, 16),
  (21, 17, 5, 2, 12, 11),
  (21, 17, 24, 2, 16, 5),
  (21, 19, 5, 2, 24, 15),
  (21, 19, 13, 2, 21, 10),
  (21, 21, 25, 2, 24, 17),
  (21, 23, 13, 2, 25, 4),
  (21, 23, 24, 2, 23, 12),
  (21, 25, 3, 2, 24, 1),
  (21, 25, 8, 2, 4, 3),
  (23, 11, 6, 7, 2, 9),
  (23, 11, 14, 7, 17, 12),
  (23, 12, 4, 7, 15, 13),
  (23, 12, 6, 7, 3, 14),
  (23, 13, 4, 7, 17, 5),
  (23, 13, 7, 7, 24, 3),
  (23, 17, 3, 7, 26, 15),
  (23, 17, 13, 7, 20, 4),
  (23, 19, 3, 7, 11, 16),
  (23, 19, 24, 7, 10, 11),
  (23, 21, 13, 7, 17, 10),
  (23, 21, 24, 7, 13, 1),
  (23, 23, 7, 7, 17, 17),
  (25, 11, 16, 13, 14, 14),
  (25, 11, 22, 13, 12, 9),
  (25, 12, 8, 13, 2, 16),
  (25, 12, 21, 13, 14, 3),
  (25, 13, 6, 13, 14, 11),
  (25, 13, 16, 13, 25, 10),
  (25, 17, 3, 13, 15, 13),
  (25, 17, 6, 13, 7, 15),
  (25, 19, 17, 13, 16, 5),
  (25, 19, 22, 13, 23, 1),
  (25, 21, 3, 13, 3, 12),
  (25, 21, 8, 13, 1, 4),
  (25, 25, 17, 13, 14, 17)
]

def witnessOK (w : Nat × Nat × Nat × Nat × Nat × Nat) : Bool :=
  let (c,b,d,t,s,v) := w
  let T := combination t
  let S := combination s
  let C : Mat := ⟨v,mv T v,mv T (mv T v)⟩
  let B : Mat := ⟨1,b,d⟩
  det C.a C.b C.c != 0 && det 9 t s != 0 &&
    comp T C == comp C (companion c) && comp S C == comp C B

def witnesses (c : Nat) : List Mat := (witnessTable.filter fun w => w.1 == c).map fun w =>
  ⟨1,w.2.1,w.2.2.1⟩

def normalizedCandidates : List Mat := vectors.flatMap fun b => vectors.map fun c => ⟨1,b,c⟩

def covered (c : Nat) : Bool :=
  let A := companion c
  let W := witnesses c
  normalizedCandidates.all fun B => !valid A B || B == comp A A || W.contains B

theorem witnesses_correct : witnessTable.all witnessOK = true := by decide
theorem cover11 : covered 11 = true := by decide
theorem cover12 : covered 12 = true := by decide
theorem cover13 : covered 13 = true := by decide
theorem cover17 : covered 17 = true := by decide
theorem cover19 : covered 19 = true := by decide
theorem cover21 : covered 21 = true := by decide
theorem cover23 : covered 23 = true := by decide
theorem cover25 : covered 25 = true := by decide

-- The forbidden family is {(r1 z-r0 A0 z, r2 z-r0 B0 z)} for [r0:r1:r2].
def badYs (u : Nat) : List Nat := projective.flatMap fun r => nonzero.filterMap fun w =>
  if u == add (smul (y r) w) (smul (2*x r) (mv A0 w)) then
    some (add (smul (z r) w) (smul (2*x r) (mv B0 w)))
  else none

def allowedTable : List (Nat × List Nat) := [
  (1,[3,4,5,8,10,13,16,17,19,20,21,23,24,25,26]),
  (3,[2,4,5,9,12,13,14,15,17,18,20,22,23,25,26]),
  (4,[3,5,6,7,10,11,14,17,18,19,20,22,23,24,26]),
  (5,[1,2,6,8,9,11,12,14,15,16,17,19,20,22,26]),
  (9,[1,3,4,5,11,13,14,15,19,20,22,23,24,25,26]),
  (10,[1,2,3,4,9,11,12,13,14,16,17,21,23,24,25]),
  (11,[1,3,5,9,12,13,15,16,17,18,20,21,22,23,24]),
  (12,[2,4,5,7,8,9,14,15,16,17,18,20,21,25,26]),
  (13,[2,4,5,6,7,9,10,11,12,16,18,21,22,24,25]),
  (14,[1,2,3,4,5,6,7,9,11,13,15,19,20,21,23]),
  (15,[1,3,4,6,7,8,10,12,13,14,16,17,19,23,24]),
  (16,[2,3,4,5,6,8,9,14,15,18,19,20,22,24,26]),
  (17,[1,2,3,5,8,9,10,11,13,15,19,20,21,24,25])]

def row (u : Nat) : List Nat := ((allowedTable.find? fun p => p.1 == u).map Prod.snd).getD []

def rowCorrect (u : Nat) : Bool := let a := badYs u ++ row u
  a.length == 27 && a.foldl (fun m i => m ||| (1 <<< i)) 0 == 134217727

theorem projective_table : allowedTable.map Prod.fst = projective := by decide

set_option maxHeartbeats 0 in
theorem forbidden_table : projective.all rowCorrect = true := by decide

-- Both coordinate axes are forbidden, hence every avoiding 3-space is a graph.
def mask (ys : List Nat) : Nat := ys.foldl (fun m i => m ||| (1 <<< i)) 0

def graphMasks : List (Nat × Nat) := allowedTable.map fun p => (p.1,mask p.2)
def graphOK (M : Mat) : Bool := graphMasks.all fun p => p.2.testBit (mv M p.1)
def graphBlock (a : Nat) : List Mat := (row 3).flatMap fun b => (row 1).map fun c => ⟨a,b,c⟩
def graphCandidates : List Mat := (row 9).flatMap graphBlock
def hitPoints : List (Nat × Nat) := [(1,5),(1,8),(1,13),(1,21),(1,23),(1,24),(5,6),(5,12),(9,11),(1,10),(1,26)]
def hits (M : Mat) : Bool := hitPoints.any fun p => mv M p.1 == p.2

def blockCover (a : Nat) : Bool := (graphBlock a).all (fun M => !graphOK M || hits M)
theorem block1 : blockCover 1 = true := by decide
theorem block3 : blockCover 3 = true := by decide
theorem block4 : blockCover 4 = true := by decide
theorem block5 : blockCover 5 = true := by decide
theorem block11 : blockCover 11 = true := by decide
theorem block13 : blockCover 13 = true := by decide
theorem block14 : blockCover 14 = true := by decide
theorem block15 : blockCover 15 = true := by decide
theorem block19 : blockCover 19 = true := by decide
theorem block20 : blockCover 20 = true := by decide
theorem block22 : blockCover 22 = true := by decide
theorem block23 : blockCover 23 = true := by decide
theorem block24 : blockCover 24 = true := by decide
theorem block25 : blockCover 25 = true := by decide
theorem block26 : blockCover 26 = true := by decide

theorem all_blocks : (row 9).all blockCover = true := by
  change [1,3,4,5,11,13,14,15,19,20,22,23,24,25,26].all blockCover = true
  simp [block1,block3,block4,block5,block11,block13,block14,block15,
    block19,block20,block22,block23,block24,block25,block26]

theorem mask9 : ∀ a : Fin 27, (mask (row 9)).testBit a.val = true ↔ a.val ∈ row 9 := by decide
theorem mask3 : ∀ a : Fin 27, (mask (row 3)).testBit a.val = true ↔ a.val ∈ row 3 := by decide
theorem mask1 : ∀ a : Fin 27, (mask (row 1)).testBit a.val = true ↔ a.val ∈ row 1 := by decide

theorem mv9 (M : Mat) (h : M.a < 27) : mv M 9 = M.a := by
  simp [mv, x, y, z, vec]
  omega

theorem mv3 (M : Mat) (h : M.b < 27) : mv M 3 = M.b := by
  simp [mv, x, y, z, vec]
  omega

theorem mv1 (M : Mat) (h : M.c < 27) : mv M 1 = M.c := by
  simp [mv, x, y, z, vec]
  omega

theorem graph_hit (M : Mat) (ha : M.a < 27) (hb : M.b < 27) (hc : M.c < 27)
    (h : graphOK M = true) : hits M = true := by
  have h9 := List.all_eq_true.mp h (9,mask (row 9)) (by decide)
  have h3 := List.all_eq_true.mp h (3,mask (row 3)) (by decide)
  have h1 := List.all_eq_true.mp h (1,mask (row 1)) (by decide)
  rw [mv9 M ha] at h9
  rw [mv3 M hb] at h3
  rw [mv1 M hc] at h1
  have ma := (mask9 ⟨M.a,ha⟩).mp h9
  have mb := (mask3 ⟨M.b,hb⟩).mp h3
  have mc := (mask1 ⟨M.c,hc⟩).mp h1
  have hh := List.all_eq_true.mp all_blocks M.a ma
  have mm : M ∈ graphBlock M.a := by
    simp only [graphBlock, List.mem_flatMap, List.mem_map]
    exact ⟨M.b,mb,M.c,mc,by cases M; rfl⟩
  have ans := List.all_eq_true.mp hh M mm
  simpa [h] using ans

def isHit (M : Mat) (p : Nat × Nat) : Prop := p ∈ hitPoints ∧ mv M p.1 = p.2

noncomputable def selected (M : Mat) : Nat × Nat := by
  classical
  exact if h : ∃ p, isHit M p then Classical.choose h else (0,0)

theorem selected_spec (M : Mat) (h : hits M = true) : isHit M (selected M) := by
  classical
  have he : ∃ p, isHit M p := by
    obtain ⟨p,hp,hq⟩ := List.any_eq_true.mp h
    exact ⟨p,hp,by simpa using hq⟩
  unfold selected
  rw [dite_eq_left he]
  exact Classical.choose_spec he

theorem hit_projective : hitPoints.all (fun p => projective.contains p.1) = true := by decide

theorem graph_family_bound (L : List Mat)
    (hgood : ∀ M ∈ L, M.a < 27 ∧ M.b < 27 ∧ M.c < 27 ∧ graphOK M = true)
    (hdisj : L.Pairwise (fun M N => ∀ v ∈ projective, mv M v ≠ mv N v)) : L.length ≤ 11 := by
  have hs : ∀ M ∈ L, isHit M (selected M) := by
    intro M hM
    obtain ⟨ha,hb,hc,h⟩ := hgood M hM
    exact selected_spec M (graph_hit M ha hb hc h)
  have hp : (L.map selected).Nodup := by
    rw [List.nodup_iff_pairwise_ne, List.pairwise_map]
    apply List.Pairwise.imp_of_mem (p := hdisj)
    intro M N hM hN hneq heq
    have hm := hs M hM
    have hn := hs N hN
    have hv : (selected M).1 ∈ projective :=
      List.contains_iff_mem.mp (List.all_eq_true.mp hit_projective _ hm.1)
    have hn' : mv N (selected M).1 = (selected M).2 := by rw [heq]; exact hn.2
    exact hneq _ hv (hm.2.trans hn'.symm)
  have hsub : L.map selected ⊆ hitPoints := by
    intro p hp
    obtain ⟨M,hM,rfl⟩ := List.mem_map.mp hp
    exact (hs M hM).1
  have hh := hp.length_le_of_subset hsub
  simpa [hitPoints] using hh

#print axioms companion_types
#print axioms witnesses_correct
#print axioms cover11
#print axioms cover12
#print axioms cover13
#print axioms cover17
#print axioms cover19
#print axioms cover21
#print axioms cover23
#print axioms cover25
#print axioms forbidden_table
#print axioms graph_hit
#print axioms graph_family_bound

end AUInvariantQuotient64
