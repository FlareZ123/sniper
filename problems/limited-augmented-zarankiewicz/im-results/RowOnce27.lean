import Std
namespace RowOnce27

-- The literal strict source conditions, for arbitrary row and column types.
abbrev Cell (R C : Type) := R × C
abbrev Edge (R C : Type) := Cell R C × Cell R C

def C2 {R C : Type} (O : Cell R C → Prop) (e : Edge R C) : Prop :=
  e.1.1 ≠ e.2.1 → e.1.2 ≠ e.2.2 → ¬ (O (e.1.1,e.2.2) ∧ O (e.2.1,e.1.2))
def C3 {R C : Type} (O : Cell R C → Prop) (e : Edge R C) : Prop :=
  ∀ k : R, ∀ l : C, k ≠ e.1.1 → k ≠ e.2.1 → l ≠ e.1.2 → l ≠ e.2.2 →
  ¬ (O (k,l) ∧ O (k,e.1.2) ∧ O (k,e.2.2) ∧ O (e.1.1,l) ∧ O (e.2.1,l))

def endpoints {R C : Type} (E : List (Edge R C)) := E.flatMap fun e => [e.1,e.2]
def rowEnds {R : Type} (M : List (R × R)) := M.flatMap fun e => [e.1,e.2]

def occ {R C : Type} (B : Cell R C → Prop) (E : List (Edge R C)) (u : Cell R C) : Prop := B u ∨ u ∈ endpoints E

-- General, literal geometric guarantee independent of dimensions.
theorem missing_block {R C : Type} (block : C → Fin 3) (miss : R → Fin 3)
    (O : Cell R C → Prop) (hO : ∀ r c, O (r,c) → block c ≠ miss r)
    (r s : R) (c d : C) (hcd : block c = miss s) (hdc : block d = miss r)
    (hrs : miss r ≠ miss s) : C2 O ((r,c),(s,d)) ∧ C3 O ((r,c),(s,d)) := by
  constructor
  · intro _ _ h
    exact (hO r d h.1) hdc
  · intro k l _ _ _ _ h
    have hlr := hO r l h.2.2.2.1
    have hls := hO s l h.2.2.2.2
    have hkl := hO k l h.1
    have hkc := hO k c h.2.1
    have hkd := hO k d h.2.2.1
    rw [hcd] at hkc
    rw [hdc] at hkd
    have hex : ∀ a b c d : Fin 3, a ≠ b → c ≠ a → c ≠ b → d ≠ a → d ≠ b → d = c := by decide
    exact hkl (hex (miss r) (miss s) (block l) (miss k) hrs hlr hls (Ne.symm hkd) (Ne.symm hkc)).symm

-- A list of row pairs whose endpoints are distinct and whose missing blocks
-- differ can be realized by actual non-base cells, without conflict.
theorem realize {R C : Type} (block : C → Fin 3) (miss : R → Fin 3)
    (B : Cell R C → Prop) (hB : ∀ r c, B (r,c) → block c ≠ miss r)
    (holes : ∀ r j, j ≠ miss r → ∃ c, block c = j ∧ ¬ B (r,c))
    (M : List (R × R)) (hM : (rowEnds M).Nodup)
    (hDiff : ∀ e ∈ M, miss e.1 ≠ miss e.2) :
    ∃ E : List (Edge R C), E.length = M.length ∧
      (endpoints E).map Prod.fst = rowEnds M ∧ (endpoints E).Nodup ∧
      (∀ u ∈ endpoints E, ¬ B u) ∧
      ∀ e ∈ E, e.1.1 ≠ e.2.1 ∧ e.1.2 ≠ e.2.2 ∧ C2 (occ B E) e ∧ C3 (occ B E) e := by
  classical
  -- A choice function is only used for an existing row and an allowed block.
  let hole : (r : R) → (j : Fin 3) → j ≠ miss r → C := fun r j h => Classical.choose (holes r j h)
  have hs : ∀ r j h, block (hole r j h) = j ∧ ¬ B (r,hole r j h) := fun r j h => Classical.choose_spec (holes r j h)
  let lift : (e : R × R) → e ∈ M → Edge R C := fun e he =>
    ((e.1,hole e.1 (miss e.2) (Ne.symm (hDiff e he))),
     (e.2,hole e.2 (miss e.1) (hDiff e he)))
  let E := M.attach.map fun p => lift p.val p.property
  have hlen : E.length = M.length := by simp [E]
  have hrows : (endpoints E).map Prod.fst = rowEnds M := by
    simp [endpoints, E, List.map_flatMap, List.flatMap_map, lift, rowEnds]
    have h := congrArg (fun l : List (R × R) => l.flatMap (fun e => [e.1,e.2])) (List.attach_map_subtype_val M)
    simpa only [List.flatMap_map] using h
  have hnd : (endpoints E).Nodup := by
    have h : ((endpoints E).map Prod.fst).Nodup := by rwa [hrows]
    exact List.Pairwise.of_map Prod.fst (fun a b hn he => hn (congrArg Prod.fst he)) h
  have hEndpoint : ∀ u ∈ endpoints E, ¬ B u ∧ block u.2 ≠ miss u.1 := by
    intro u hu
    simp only [endpoints, List.mem_flatMap] at hu
    obtain ⟨e,he,hu⟩ := hu
    simp only [E,List.mem_map] at he
    obtain ⟨v,hv,rfl⟩ := he
    simp only [List.mem_cons,List.not_mem_nil,or_false] at hu
    rcases hu with rfl | rfl
    · have h := Ne.symm (hDiff v.val v.property)
      exact ⟨(hs v.val.1 (miss v.val.2) h).2, by rw [(hs v.val.1 (miss v.val.2) h).1]; exact h⟩
    · have h := hDiff v.val v.property
      exact ⟨(hs v.val.2 (miss v.val.1) h).2, by rw [(hs v.val.2 (miss v.val.1) h).1]; exact h⟩
  have hOcc : ∀ r c, occ B E (r,c) → block c ≠ miss r := by
    intro r c h
    rcases h with h | h
    · exact hB r c h
    · exact (hEndpoint _ h).2
  refine ⟨E,hlen,hrows,hnd,fun u hu => (hEndpoint u hu).1,?_⟩
  intro e he
  simp only [E,List.mem_map] at he
  obtain ⟨v,hv,rfl⟩ := he
  have hne := hDiff _ v.property
  have h1 := (hs v.val.1 (miss v.val.2) (Ne.symm hne)).1
  have h2 := (hs v.val.2 (miss v.val.1) hne).1
  refine ⟨?_,?_,?_⟩
  · intro h
    exact hne (congrArg miss h)
  · intro h
    exact hne (h2.symm.trans ((congrArg block h).symm.trans h1))
  · exact missing_block block miss (occ B E) hOcc _ _ _ _ h1 h2 hne

-- Numeric class matching: the only conditions on the three list sizes.
theorem schedule_counts (x y z : Nat) (hxy : z ≤ x+y) (hxz : y ≤ x+z)
    (hyz : x ≤ y+z) (heven : (x+y+z)%2=0) :
    ∃ p q r : Nat, x=p+q ∧ y=p+r ∧ z=q+r := by
  refine ⟨(x+y-z)/2,(x+z-y)/2,(y+z-x)/2,?_⟩
  omega

-- Endpoints of a zip of equal-length lists are a permutation of their union.
theorem zip_endpoints {R : Type} (a b : List R) (h : a.length = b.length) :
    List.Perm (rowEnds (a.zip b)) (a++b) := by
  induction a generalizing b with
  | nil => have : b = [] := List.length_eq_zero_iff.mp h.symm; subst b; rfl
  | cons u a ih =>
    cases b with
    | nil => simp at h
    | cons v b =>
      have h' : a.length = b.length := by simpa using h
      simp only [List.zip_cons_cons,rowEnds,List.flatMap_cons,List.cons_append,List.nil_append]
      apply List.Perm.cons
      exact (List.Perm.cons v (ih b h')).trans (List.perm_middle.symm)

-- An exact list schedule; each pair crosses two different classes.
theorem schedule {R : Type} (A B C : List R) (miss : R → Fin 3)
    (ha : ∀ a ∈ A, miss a = 0) (hb : ∀ b ∈ B, miss b = 1)
    (hc : ∀ c ∈ C, miss c = 2)
    (hxy : C.length ≤ A.length+B.length) (hxz : B.length ≤ A.length+C.length)
    (hyz : A.length ≤ B.length+C.length) (heven : (A.length+B.length+C.length)%2=0) :
    ∃ M : List (R × R), List.Perm (rowEnds M) (A++B++C) ∧
      ∀ e ∈ M, miss e.1 ≠ miss e.2 := by
  obtain ⟨p,q,r,hA,hB,hC⟩ := schedule_counts A.length B.length C.length hxy hxz hyz heven
  let M := (A.take p).zip (B.take p) ++ (A.drop p).zip (C.take q) ++ (B.drop p).zip (C.drop q)
  have t1 : (A.take p).length = (B.take p).length := by simp [List.length_take,hA,hB]
  have t2 : (A.drop p).length = (C.take q).length := by simp [List.length_drop,List.length_take,hA,hC]
  have t3 : (B.drop p).length = (C.drop q).length := by simp [List.length_drop,hB,hC]
  have P1 := zip_endpoints (A.take p) (B.take p) t1
  have P2 := zip_endpoints (A.drop p) (C.take q) t2
  have P3 := zip_endpoints (B.drop p) (C.drop q) t3
  refine ⟨M,?_,?_⟩
  · have h : List.Perm (rowEnds M) (((A.take p)++(B.take p))++((A.drop p)++(C.take q))++((B.drop p)++(C.drop q))) := by
      simpa only [M,rowEnds,List.flatMap_append] using (P1.append P2).append P3
    apply h.trans
    have reorder1 := List.perm_append_comm_assoc (B.take p) (A.drop p) (C.take q ++ (B.drop p ++ C.drop q))
    have reorder2 := List.perm_append_comm_assoc (C.take q) (B.drop p) (C.drop q)
    have H := (reorder1.append_left (A.take p)).trans (((reorder2.append_left (B.take p)).append_left (A.drop p)).append_left (A.take p))
    have eq : A.take p ++ (A.drop p ++ (B.take p ++ (B.drop p ++ (C.take q ++ C.drop q)))) = A++B++C := by
      rw [List.take_append_drop q C, ← List.append_assoc (B.take p), List.take_append_drop p B, ← List.append_assoc (A.take p), List.take_append_drop p A, List.append_assoc]
    rw [← eq]
    simpa only [List.append_assoc] using H
  · intro e he
    simp only [M,List.mem_append] at he
    rcases he with (he|he)|he
    · obtain ⟨h1,h2⟩ := List.of_mem_zip he
      rw [ha _ (List.mem_of_mem_take h1),hb _ (List.mem_of_mem_take h2)]
      decide
    · obtain ⟨h1,h2⟩ := List.of_mem_zip he
      rw [ha _ (List.mem_of_mem_drop h1),hc _ (List.mem_of_mem_take h2)]
      decide
    · obtain ⟨h1,h2⟩ := List.of_mem_zip he
      rw [hb _ (List.mem_of_mem_drop h1),hc _ (List.mem_of_mem_drop h2)]
      decide

theorem rowEnds_length {R : Type} (M : List (R × R)) : (rowEnds M).length = 2*M.length := by
  induction M with
  | nil => rfl
  | cons e es ih => simp [rowEnds,List.flatMap_cons] at *; omega

-- End-to-end theorem for any three-class partition satisfying the triangle
-- conditions, with holes in each permitted block.  All rows of the supplied
-- list are used once; all literal C2/C3 conditions hold on the entire grid.
theorem row_perfect {R C : Type} (block : C → Fin 3) (miss : R → Fin 3)
    (B : Cell R C → Prop) (hB : ∀ r c, B (r,c) → block c ≠ miss r)
    (holes : ∀ r j, j ≠ miss r → ∃ c, block c = j ∧ ¬ B (r,c))
    (a b c : List R) (nd : (a++b++c).Nodup)
    (ha : ∀ r ∈ a, miss r = 0) (hb : ∀ r ∈ b, miss r = 1) (hc : ∀ r ∈ c, miss r = 2)
    (hxy : c.length ≤ a.length+b.length) (hxz : b.length ≤ a.length+c.length)
    (hyz : a.length ≤ b.length+c.length) (heven : (a.length+b.length+c.length)%2=0) :
    ∃ E : List (Edge R C), 2*E.length = a.length+b.length+c.length ∧
      List.Perm ((endpoints E).map Prod.fst) (a++b++c) ∧ (endpoints E).Nodup ∧
      (∀ u ∈ endpoints E, ¬ B u) ∧
      ∀ e ∈ E, e.1.1 ≠ e.2.1 ∧ e.1.2 ≠ e.2.2 ∧ C2 (occ B E) e ∧ C3 (occ B E) e := by
  obtain ⟨M,hM,hD⟩ := schedule a b c miss ha hb hc hxy hxz hyz heven
  obtain ⟨E,hlen,hr,hnd,hholes,hlegal⟩ := realize block miss B hB holes M (hM.nodup_iff.mpr nd) hD
  have hcount := hM.length_eq
  rw [rowEnds_length] at hcount
  simp only [List.length_append] at hcount
  refine ⟨E, by omega, ?_, hnd, hholes, hlegal⟩
  rw [hr]
  exact hM

#print axioms missing_block
#print axioms realize
#print axioms schedule_counts
#print axioms zip_endpoints
#print axioms schedule
#print axioms rowEnds_length
#print axioms row_perfect
-- Small columns: literal complete-incidence grid, lexicographic row order.
abbrev m (n : Nat) := n*(n-1)/2
abbrev IR (n : Nat) := Fin (m n)
abbrev IC (n : Nat) := Fin n
abbrev IE (n : Nat) := Edge (IR n) (IC n)

def rowList (n : Nat) : List (Fin n × Fin n) :=
  (List.finRange n).flatMap fun u => ((List.finRange n).filter (fun v => u.val < v.val)).map fun v => (u,v)
def baseb (n : Nat) (u : Cell (IR n) (IC n)) : Bool :=
  match (rowList n)[u.1.val]? with
  | none => false
  | some (a,b) => u.2 == a || u.2 == b

def base (n : Nat) (u : Cell (IR n) (IC n)) : Prop := baseb n u = true

def cells (n : Nat) : List (Cell (IR n) (IC n)) :=
  (List.finRange (m n)).flatMap fun r => (List.finRange n).map fun c => (r,c)

theorem allCells (n : Nat) (u : Cell (IR n) (IC n)) : u ∈ cells n := by
  rcases u with ⟨r,c⟩
  simp [cells]

def occb (n : Nat) (E : List (IE n)) (u : Cell (IR n) (IC n)) := baseb n u || (endpoints E).contains u

theorem occb_iff (n : Nat) (E : List (IE n)) (u : Cell (IR n) (IC n)) : occb n E u = true ↔ occ (base n) E u := by
  simp [occb,occ,base]

def c2b {n : Nat} (O : Cell (IR n) (IC n) → Bool) (e : IE n) : Bool :=
  e.1.1 == e.2.1 || e.1.2 == e.2.2 || !(O (e.1.1,e.2.2) && O (e.2.1,e.1.2))
def c3b {n : Nat} (O : Cell (IR n) (IC n) → Bool) (e : IE n) : Bool :=
  (cells n).all fun u => u.1 == e.1.1 || u.1 == e.2.1 || u.2 == e.1.2 || u.2 == e.2.2 ||
    !(O u && O (u.1,e.1.2) && O (u.1,e.2.2) && O (e.1.1,u.2) && O (e.2.1,u.2))

theorem c2b_iff {n : Nat} (O : Cell (IR n) (IC n) → Bool) (e : IE n) :
    c2b O e = true ↔ C2 (fun u => O u = true) e := by
  simp [c2b,C2]
  grind

theorem c3b_iff {n : Nat} (O : Cell (IR n) (IC n) → Bool) (e : IE n) :
    c3b O e = true ↔ C3 (fun u => O u = true) e := by
  constructor
  · intro h k l hk hs hl hd bad
    have H := List.all_eq_true.mp h (k,l) (allCells n (k,l))
    simp [hk,hs,hl,hd,bad.1,bad.2.1,bad.2.2.1,bad.2.2.2.1,bad.2.2.2.2] at H
  · intro h
    apply List.all_eq_true.mpr
    intro u _
    obtain ⟨k,l⟩ := u
    by_cases h1 : k=e.1.1 <;> by_cases h2 : k=e.2.1 <;>
      by_cases h3 : l=e.1.2 <;> by_cases h4 : l=e.2.2 <;>
      simp [h1,h2,h3,h4]
    have H := h k l h1 h2 h3 h4
    grind

def valid (n : Nat) (E : List (IE n)) : Prop :=
  ((endpoints E).map Prod.fst).Nodup ∧ (∀ u ∈ endpoints E, ¬ base n u) ∧
  ∀ e ∈ E, C2 (occ (base n) E) e ∧ C3 (occ (base n) E) e

def validb (n : Nat) (E : List (IE n)) : Bool :=
  decide (((endpoints E).map Prod.fst).Nodup) &&
  (endpoints E).all (fun u => !(baseb n u)) &&
  E.all (fun e => c2b (occb n E) e && c3b (occb n E) e)

theorem validb_iff (n : Nat) (E : List (IE n)) : validb n E = true ↔ valid n E := by
  simp [validb, valid, base, c2b_iff, c3b_iff, C2, C3, occb_iff, and_assoc]

-- If a pair family is admissible, every subfamily remains admissible.
theorem valid_sub {n : Nat} {E F : List (IE n)} (hs : F.Sublist E) (h : valid n E) : valid n F := by
  have subLemma : ∀ {A D : List (IE n)}, A.Sublist D → (endpoints A).Sublist (endpoints D) := by
    intro A D hAD
    induction hAD with
    | slnil => exact List.Sublist.slnil
    | cons a _ ih => exact List.Sublist.cons _ (List.Sublist.cons _ ih)
    | cons_cons a _ ih => exact List.Sublist.cons_cons _ (List.Sublist.cons_cons _ ih)
  have subEnds := subLemma hs
  refine ⟨(subEnds.map Prod.fst).nodup h.1, ?_, ?_⟩
  · intro u hu; exact h.2.1 u (subEnds.subset hu)
  · intro e he
    have H := h.2.2 e (hs.subset he)
    have ho : ∀ u, occ (base n) F u → occ (base n) E u := by
      intro u hu; rcases hu with hu|hu; exact Or.inl hu; exact Or.inr (subEnds.subset hu)
    constructor
    · intro hr hc bad; exact H.1 hr hc ⟨ho _ bad.1,ho _ bad.2⟩
    · intro k l hr hs hc hd bad
      exact H.2 k l hr hs hc hd ⟨ho _ bad.1,ho _ bad.2.1,ho _ bad.2.2.1,ho _ bad.2.2.2.1,ho _ bad.2.2.2.2⟩

-- List of individually admissible ordered cell pairs, including degenerate columns.
def singleCandidates (n : Nat) : List (IE n) :=
  ((cells n).flatMap fun a => (cells n).map fun b => (a,b)).filter fun e => validb n [e]

theorem mem_candidate {n : Nat} (e : IE n) (h : valid n [e]) : e ∈ singleCandidates n := by
  apply List.mem_filter.mpr
  refine ⟨?_,(validb_iff n [e]).mpr h⟩
  exact List.mem_flatMap.mpr ⟨e.1,allCells n e.1,List.mem_map.mpr ⟨e.2,allCells n e.2,rfl⟩⟩

-- Exact finite proofs for n = 3 and n = 4.
theorem candidates3_empty : singleCandidates 3 = [] := by decide


def cand4 : List (IE 4) := [((0,2),(1,3)),((0,2),(2,1)),((0,2),(3,3)),((0,2),(4,0)),((0,3),(1,1)),((0,3),(2,2)),((0,3),(3,0)),((0,3),(4,2)),((1,1),(0,3)),((1,1),(2,2)),((1,1),(3,3)),((1,1),(5,0)),((1,3),(0,2)),((1,3),(2,1)),((1,3),(3,0)),((1,3),(5,1)),((2,1),(0,2)),((2,1),(1,3)),((2,1),(4,2)),((2,1),(5,0)),((2,2),(0,3)),((2,2),(1,1)),((2,2),(4,0)),((2,2),(5,1)),((3,0),(0,3)),((3,0),(1,3)),((3,0),(4,2)),((3,0),(5,1)),((3,3),(0,2)),((3,3),(1,1)),((3,3),(4,0)),((3,3),(5,0)),((4,0),(0,2)),((4,0),(2,2)),((4,0),(3,3)),((4,0),(5,1)),((4,2),(0,3)),((4,2),(2,1)),((4,2),(3,0)),((4,2),(5,0)),((5,0),(1,1)),((5,0),(2,1)),((5,0),(3,3)),((5,0),(4,2)),((5,1),(1,3)),((5,1),(2,2)),((5,1),(3,0)),((5,1),(4,0))]
theorem cand4_eq : singleCandidates 4 = cand4 := by decide

def adj4 : List (List Nat) := [[18,30,34,35,37,47],[15,31,39,42,43,44],[13,17,19,22,33,41],[15,23,31,42,44,45],[23,31,39,42,43,45],[10,26,27,29,38,46],[15,23,39,43,44,45],[9,11,14,21,25,40],[23,31,39,42,43,45],[7,30,34,35,36,47],[5,19,20,22,33,41],[7,18,30,34,36,37],[18,30,34,35,37,47],[2,26,27,28,38,46],[7,18,35,36,37,47],[1,3,6,16,24,32],[15,31,39,42,43,44],[2,26,27,28,38,46],[0,11,12,14,25,40],[2,10,26,28,29,38],[10,26,27,29,38,46],[7,30,34,35,36,47],[2,10,27,28,29,46],[3,4,6,8,24,32],[15,23,39,43,44,45],[7,18,35,36,37,47],[5,13,17,19,20,41],[5,13,17,20,22,33],[13,17,19,22,33,41],[5,19,20,22,33,41],[0,9,11,12,21,40],[1,3,4,8,16,32],[15,23,31,42,44,45],[2,10,27,28,29,46],[0,9,11,12,21,40],[0,9,12,14,21,25],[9,11,14,21,25,40],[0,11,12,14,25,40],[5,13,17,19,20,41],[1,4,6,8,16,24],[7,18,30,34,36,37],[2,10,26,28,29,38],[1,3,4,8,16,32],[1,4,6,8,16,24],[1,3,6,16,24,32],[3,4,6,8,24,32],[5,13,17,20,22,33],[0,9,12,14,21,25]]
def table4 (i j : Nat) : Bool := ((adj4[i]?).getD []).contains j

def rowCheck4 (i : Nat) : Bool := (List.range 48).all fun j =>
  (validb 4 [cand4[i]!,cand4[j]!] == table4 i j)

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem rowChecks : (List.range 48).all rowCheck4 = true := by decide +kernel

theorem table_sound (i j : Nat) (hi : i < 48) (hj : j < 48) :
  validb 4 [cand4[i]!,cand4[j]!] = table4 i j := by
  have h := List.all_eq_true.mp rowChecks i (List.mem_range.mpr hi)
  have hh := List.all_eq_true.mp h j (List.mem_range.mpr hj)
  exact beq_iff_eq.mp hh

def triangleCheck4 : Bool := (List.range 48).all fun i => (List.range 48).all fun j =>
  if table4 i j then (List.range 48).all fun k => !(table4 i k && table4 j k) else true
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem noTriangles4 : triangleCheck4 = true := by decide +kernel

theorem three_upper (E : List (IE 3)) (h : valid 3 E) : E.length = 0 := by
  cases E with
  | nil => rfl
  | cons a t =>
    have ha := mem_candidate a (valid_sub (List.singleton_sublist.mpr (by simp)) h)
    rw [candidates3_empty] at ha
    exact False.elim (List.not_mem_nil ha)

theorem cand4_index (a : IE 4) (h : valid 4 [a]) : ∃ i : Nat, i<48 ∧ cand4[i]! = a := by
  have ha := mem_candidate a h
  rw [cand4_eq] at ha
  obtain ⟨i,hi,he⟩ := List.getElem_of_mem ha
  refine ⟨i,hi,?_⟩
  apply List.getElem!_of_getElem?
  simp [hi, he]

theorem four_upper (E : List (IE 4)) (h : valid 4 E) : E.length ≤ 2 := by
  match E with
  | [] => decide
  | [_] => simp
  | [_,_] => simp
  | a::b::c::t =>
    have hsub : [a,b,c].Sublist (a::b::c::t) := by simp
    have hv := valid_sub hsub h
    obtain ⟨i,hi,ai⟩ := cand4_index a (valid_sub (List.singleton_sublist.mpr (by simp)) hv)
    obtain ⟨j,hj,bj⟩ := cand4_index b (valid_sub (List.singleton_sublist.mpr (by simp)) hv)
    obtain ⟨k,hk,ck⟩ := cand4_index c (valid_sub (List.singleton_sublist.mpr (by simp)) hv)
    have hab := (validb_iff 4 [a,b]).mpr (valid_sub (by simp) hv)
    have hac := (validb_iff 4 [a,c]).mpr (valid_sub (List.Sublist.cons_cons _ (List.Sublist.cons _ (List.Sublist.cons_cons _ List.Sublist.slnil))) hv)
    have hbc := (validb_iff 4 [b,c]).mpr (valid_sub (List.Sublist.cons _ (List.Sublist.refl _)) hv)
    have tab : table4 i j = true := by rw [← table_sound i j hi hj,ai,bj]; exact hab
    have tac : table4 i k = true := by rw [← table_sound i k hi hk,ai,ck]; exact hac
    have tbc : table4 j k = true := by rw [← table_sound j k hj hk,bj,ck]; exact hbc
    have H := List.all_eq_true.mp (List.all_eq_true.mp noTriangles4 i (List.mem_range.mpr hi)) j (List.mem_range.mpr hj)
    simp only [tab, ite_true] at H
    have H' := List.all_eq_true.mp H k (List.mem_range.mpr hk)
    simp [tac,tbc] at H'



def witness4 : List (IE 4) := [((0,2),(1,3)),((2,1),(4,2))]
theorem witness4_valid : valid 4 witness4 := (validb_iff 4 witness4).mp (by decide +kernel)
theorem witness4_count : witness4.length = 2 := by decide
theorem witness4_nondeg : ∀ e ∈ witness4, e.1.2 ≠ e.2.2 := by decide

def witness5 : List (IE 5) := [((0,2),(1,3)),((2,1),(3,3)),((4,0),(5,4)),((7,1),(8,3)),((6,2),(9,0))]
theorem witness5_valid : valid 5 witness5 := (validb_iff 5 witness5).mp (by decide +kernel)
theorem witness5_count : witness5.length = 5 := by decide
theorem witness5_nondeg : ∀ e ∈ witness5, e.1.2 ≠ e.2.2 := by decide

def witness6 : List (IE 6) := [((2,1),(9,4)),((5,0),(10,5)),((0,2),(3,5)),((6,2),(4,4)),((11,3),(14,0)),((12,2),(7,0)),((13,2),(8,0))]
theorem witness6_valid : valid 6 witness6 := (validb_iff 6 witness6).mp (by decide +kernel)
theorem witness6_count : witness6.length = 7 := by decide
theorem witness6_nondeg : ∀ e ∈ witness6, e.1.2 ≠ e.2.2 := by decide

def witness7 : List (IE 7) := [((0,2),(15,5)),((1,1),(16,6)),((3,1),(17,5)),((6,3),(4,6)),((7,4),(5,5)),((8,3),(9,6)),((11,4),(10,5)),((12,3),(13,6)),((18,3),(20,0)),((19,3),(14,0))]
theorem witness7_valid : valid 7 witness7 := (validb_iff 7 witness7).mp (by decide +kernel)
theorem witness7_count : witness7.length = 10 := by decide
theorem witness7_nondeg : ∀ e ∈ witness7, e.1.2 ≠ e.2.2 := by decide

def witness8 : List (IE 8) := [((0,2),(18,6)),((1,1),(19,6)),((2,1),(20,7)),((3,1),(21,6)),((4,1),(22,6)),((7,0),(23,7)),((8,0),(24,6)),((9,3),(5,7)),((10,3),(6,6)),((13,4),(11,7)),((14,3),(12,6)),((15,3),(16,7)),((25,3),(27,0)),((26,3),(17,0))]
theorem witness8_valid : valid 8 witness8 := (validb_iff 8 witness8).mp (by decide +kernel)
theorem witness8_count : witness8.length = 14 := by decide
theorem witness8_nondeg : ∀ e ∈ witness8, e.1.2 ≠ e.2.2 := by decide

def original8 : List (IE 8) := [((0,2),(1,3)),((8,0),(13,1)),((22,6),(23,7)),((26,4),(27,5)),((4,6),(11,3)),((11,7),(17,0)),((17,4),(18,1)),((18,5),(4,2)),((9,2),(15,7)),((15,3),(20,4)),((20,0),(6,5)),((6,1),(9,6))]
def extra8 : List (IE 8) := [((3,3),(10,7)),((12,4),(19,2)),((5,5),(12,0)),((3,6),(10,2)),((5,3),(14,7)),((9,0),(21,6)),((16,5),(21,1)),((5,4),(14,1)),((6,2),(16,4)),((12,2),(19,6))]
def extension8 := original8 ++ extra8
-- Not row-once: simplicity is cell uniqueness, not uniqueness of rows.
def generalValidb (n : Nat) (E : List (IE n)) : Bool :=
  decide ((endpoints E).Nodup) && (endpoints E).all (fun u => !(baseb n u)) &&
  E.all (fun e => c2b (occb n E) e && c3b (occb n E) e)

def generalValid (n : Nat) (E : List (IE n)) : Prop :=
  (endpoints E).Nodup ∧ (∀ u ∈ endpoints E, ¬ base n u) ∧
  ∀ e ∈ E, C2 (occ (base n) E) e ∧ C3 (occ (base n) E) e

theorem generalValidb_iff (n : Nat) (E : List (IE n)) : generalValidb n E = true ↔ generalValid n E := by
  simp [generalValidb,generalValid,base,c2b_iff,c3b_iff,C2,C3,occb_iff,and_assoc]
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem extension8_valid : generalValid 8 extension8 := (generalValidb_iff 8 extension8).mp (by decide +kernel)
theorem extension8_count : extension8.length = 22 := by decide
theorem extension8_nondeg : ∀ e ∈ extension8, e.1.1 ≠ e.2.1 ∧ e.1.2 ≠ e.2.2 := by decide

-- Balanced class counts, with triangle number defined recursively.
def tri : Nat → Nat
  | 0 => 0
  | n+1 => tri n + n

theorem tri_identity (d : Nat) : 2*tri d + d = d*d := by
  induction d with
  | zero => rfl
  | succ d ih => simp only [tri,Nat.mul_succ,Nat.succ_mul]; omega

theorem tri_eq (d : Nat) : tri d = d*(d-1)/2 := by
  cases d with
  | zero => rfl
  | succ d =>
    have h := tri_identity (d+1)
    have he : (d+1)*(d+1) = (d+1)*d + (d+1) := by rw [Nat.mul_add,Nat.mul_one]
    rw [he] at h
    simp only [Nat.succ_sub_one]
    omega

def classSizes (a b c : Nat) : Nat × Nat × Nat := (a*b+tri a,b*c+tri b,c*a+tri c)

def balanced (d k : Nat) : Nat × Nat × Nat := (d+(if k>0 then 1 else 0),d+(if k>1 then 1 else 0),d)

theorem balanced_triangle (d k : Nat) (hd : d≥1) (hk : k<3) :
  let (a,b,c) := balanced d k
  let (x,y,z) := classSizes a b c
  z ≤ x+y ∧ y ≤ x+z ∧ x ≤ y+z := by
  have hsq : d ≤ d*d := by simpa using Nat.mul_le_mul_right d hd
  have hK : k=0 ∨ k=1 ∨ k=2 := by omega
  rcases hK with rfl|rfl|rfl <;> simp [balanced,classSizes,tri,Nat.mul_add,Nat.add_mul] <;> omega

-- Deleting a single row from a maximum class when the total is odd keeps
-- all class sizes at most half the new even total.
theorem odd_remove (x y z : Nat) (hmax1 : y ≤ x) (hmax2 : z ≤ x)
    (hx : x ≤ y+z) (hodd : (x+y+z)%2=1) :
    z ≤ (x-1)+y ∧ y ≤ (x-1)+z ∧ (x-1) ≤ y+z ∧ ((x-1)+y+z)%2=0 := by omega

#print axioms c2b_iff
#print axioms c3b_iff
#print axioms validb_iff
#print axioms valid_sub
#print axioms mem_candidate
#print axioms candidates3_empty
#print axioms cand4_eq
#print axioms rowChecks
#print axioms table_sound
#print axioms noTriangles4
#print axioms three_upper
#print axioms four_upper
#print axioms witness4_valid
#print axioms witness4_count
#print axioms witness4_nondeg
#print axioms witness5_valid
#print axioms witness5_count
#print axioms witness5_nondeg
#print axioms witness6_valid
#print axioms witness6_count
#print axioms witness6_nondeg
#print axioms witness7_valid
#print axioms witness7_count
#print axioms witness7_nondeg
#print axioms witness8_valid
#print axioms witness8_count
#print axioms witness8_nondeg
#print axioms generalValidb_iff
#print axioms extension8_valid
#print axioms extension8_count
#print axioms extension8_nondeg
#print axioms tri_identity
#print axioms tri_eq
#print axioms balanced_triangle
#print axioms odd_remove
end RowOnce27
