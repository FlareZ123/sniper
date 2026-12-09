import Std

set_option linter.unusedSectionVars false

namespace FailedZeroForcing

variable {V : Type} [DecidableEq V]

abbrev Graph (V : Type) := V → V → Prop

def Sym (H : Graph V) := ∀ ⦃x y⦄, H x y → H y x
def Irrefl (H : Graph V) := ∀ x, ¬ H x x
def compl (H : Graph V) : Graph V := fun x y => x ≠ y ∧ ¬ H x y

def Fort (G : Graph V) (X : List V) : Prop :=
  X ≠ [] ∧ ∀ x, x ∉ X → ∀ y, y ∈ X → G x y → ∃ z, z ∈ X ∧ z ≠ y ∧ G x z

def Bound (H : Graph V) (s : Nat) : Prop :=
  ∀ u v, u ≠ v → ∀ L : List V, L.Nodup →
    (∀ x, x ∈ L → H u x ∧ H v x) → L.length ≤ s

inductive Part (V : Type) where
  | single : V → Part V
  | pair : V → V → Part V
  deriving DecidableEq

def Part.verts : Part V → List V
  | .single a => [a]
  | .pair a b => [a,b]

def Part.rep : Part V → V
  | .single a => a
  | .pair a _ => a

def Part.avoid (a : V) : Part V → V
  | .single b => b
  | .pair b c => if a = b then c else b

def Internal (H : Graph V) : Part V → Prop
  | .single _ => True
  | .pair a b => a ≠ b ∧ ¬ H a b

def Cross (H : Graph V) (p q : Part V) : Prop :=
  ∀ a, a ∈ p.verts → ∀ b, b ∈ q.verts → H a b

def vertices (P : List (Part V)) := P.flatMap Part.verts

def Good (H : Graph V) (P : List (Part V)) : Prop :=
  P.Pairwise (Cross H) ∧ ∀ p, p ∈ P → Internal H p

theorem part_rep_mem (p : Part V) : p.rep ∈ p.verts := by cases p <;> simp [Part.rep, Part.verts]

theorem part_avoid_mem (a : V) (p : Part V) : p.avoid a ∈ p.verts := by
  cases p with
  | single b => simp [Part.avoid, Part.verts]
  | pair b c =>
    by_cases h : a = b <;> simp [Part.avoid, Part.verts, h]

theorem part_nodup {H : Graph V} {p : Part V} (hi : Internal H p) : p.verts.Nodup := by
  cases p <;> simp_all [Internal, Part.verts]

theorem mem_vertices {P : List (Part V)} {a : V} : a ∈ vertices P ↔ ∃ p, p ∈ P ∧ a ∈ p.verts := by
  simp [vertices, List.mem_flatMap]

theorem good_nodup {H : Graph V} (hir : Irrefl H) {P : List (Part V)} (hg : Good H P) : (vertices P).Nodup := by
  induction P with
  | nil => simp [vertices]
  | cons p P ih =>
    rcases hg with ⟨hp, hi⟩
    rw [List.pairwise_cons] at hp
    have hin : Internal H p := hi p (by simp)
    have htail : Good H P := ⟨hp.2, fun q hq => hi q (by simp [hq])⟩
    simp only [vertices, List.flatMap_cons, List.nodup_append]
    refine ⟨part_nodup hin, ih htail, ?_⟩
    intro a ha b hb heq
    subst b
    obtain ⟨q,hq,hqa⟩ := mem_vertices.mp hb
    exact hir a (hp.1 q hq a ha a hqa)

theorem good_clique {H : Graph V} {P : List (Part V)} (hg : Good H P) : (P.map Part.rep).Pairwise H := by
  exact List.Pairwise.map _ (fun p q h => h _ (part_rep_mem p) _ (part_rep_mem q)) hg.1

theorem good_clique_avoid {H : Graph V} {P : List (Part V)} (hg : Good H P) (a : V) : (P.map (Part.avoid a)).Pairwise H := by
  exact List.Pairwise.map _ (fun p q h => h _ (part_avoid_mem a p) _ (part_avoid_mem a q)) hg.1

theorem clique_nodup {H : Graph V} (hir : Irrefl H) {L : List V} (hc : L.Pairwise H) : L.Nodup := by
  change L.Pairwise (fun a b => a ≠ b)
  exact List.Pairwise.imp (R := H) (fun {a b} h eq => by subst b; exact hir a h) hc

theorem exists_max_nat (P : Nat → Prop) (n : Nat) (hne : ∃ k, P k) (hb : ∀ k, P k → k ≤ n) :
    ∃ k, P k ∧ ∀ j, P j → j ≤ k := by
  classical
  induction n with
  | zero =>
    obtain ⟨k,hk⟩ := hne
    exact ⟨k,hk,fun j hj => by have := hb j hj; omega⟩
  | succ n ih =>
    by_cases h : P (n+1)
    · exact ⟨n+1,h,hb⟩
    · exact ih (fun j hj => by have := hb j hj; have hne' : j ≠ n+1 := fun e => h (e ▸ hj); omega)

theorem max_clique {n : Nat} {H : Graph (Fin n)} (hir : Irrefl H) :
    ∃ C : List (Fin n), C.Pairwise H ∧ ∀ L : List (Fin n), L.Pairwise H → L.length ≤ C.length := by
  let P := fun k => ∃ C : List (Fin n), C.Pairwise H ∧ C.length = k
  have hne : ∃ k, P k := ⟨0, [], by simp⟩
  have hb : ∀ k, P k → k ≤ n := by
    rintro k ⟨C,hC,rfl⟩
    have h := (clique_nodup hir hC).length_le_of_subset (l₂ := List.finRange n) (fun a _ => List.mem_finRange a)
    simpa using h
  obtain ⟨k,⟨C,hC,hk⟩,hmax⟩ := exists_max_nat P n hne hb
  exact ⟨C,hC,fun L hL => hk ▸ hmax L.length ⟨L,hL,rfl⟩⟩

theorem good_singles {H : Graph V} {C : List V} (hc : C.Pairwise H) : Good H (C.map Part.single) := by
  constructor
  · apply List.Pairwise.map _ _ hc
    intro a b hab x hx y hy
    simp [Part.verts] at hx hy
    simpa [hx,hy] using hab
  · intro p hp
    obtain ⟨a,_,rfl⟩ := List.mem_map.mp hp
    trivial

@[simp] theorem vertices_singles (C : List V) : vertices (C.map Part.single) = C := by
  induction C with
  | nil => rfl
  | cons a C ih => simp [vertices, Part.verts] at *; exact ih

-- A nonfort has a vertex with exactly one complement neighbor.
theorem nonfort_witness {H : Graph V} {X : List V} (hne : X ≠ []) (hn : ¬ Fort (compl H) X) :
    ∃ w a, w ∉ X ∧ a ∈ X ∧ ¬ H w a ∧ ∀ b, b ∈ X → b ≠ a → H w b := by
  classical
  unfold Fort at hn
  have h : ¬ ∀ x, x ∉ X → ∀ y, y ∈ X → compl H x y → ∃ z, z ∈ X ∧ z ≠ y ∧ compl H x z :=
    fun hh => hn ⟨hne,hh⟩
  simp only [Classical.not_forall, not_exists, not_and] at h
  obtain ⟨w,hw,a,ha,hwa,hrest⟩ := h
  refine ⟨w,a,hw,ha,hwa.2,?_⟩
  intro b hb hba
  apply Classical.byContradiction
  intro hnH
  have hwb : w ≠ b := fun he => hw (he ▸ hb)
  exact hrest b hb hba ⟨hwb,hnH⟩

-- If the unique missing vertex is not a singleton, choose one neighbor in each part.
theorem singleton_missing {H : Graph V} {P : List (Part V)} (hg : Good H P)
    {w a : V} (hw : w ∉ vertices P)
    (hrest : ∀ b, b ∈ vertices P → b ≠ a → H w b)
    (hmax : ∀ L : List V, L.Pairwise H → L.length ≤ P.length) : Part.single a ∈ P := by
  classical
  apply Classical.byContradiction
  intro hno
  have hc : (w :: P.map (Part.avoid a)).Pairwise H := by
    rw [List.pairwise_cons]
    refine ⟨?_,good_clique_avoid hg a⟩
    intro b hb
    obtain ⟨p,hp,rfl⟩ := List.mem_map.mp hb
    apply hrest _ (mem_vertices.mpr ⟨p,hp,part_avoid_mem a p⟩)
    cases p with
    | single c =>
      intro eq
      have he : c = a := eq
      subst c
      exact hno hp
    | pair c d =>
      have hi := hg.2 (.pair c d) hp
      simp only [Internal] at hi
      simp only [Part.avoid]
      split <;> rename_i hh
      · intro he; exact hi.1 (hh.symm.trans he.symm)
      · exact fun he => hh he.symm
  have h := hmax _ hc
  simp at h
  omega

@[simp] theorem vertices_append (A B : List (Part V)) : vertices (A ++ B) = vertices A ++ vertices B := by
  simp [vertices, List.flatMap_append]

@[simp] theorem vertices_cons (p : Part V) (P : List (Part V)) : vertices (p :: P) = p.verts ++ vertices P := rfl

theorem vertices_perm {P Q : List (Part V)} (hp : P.Perm Q) : (vertices P).Perm (vertices Q) := by
  induction hp with
  | nil => exact List.Perm.refl _
  | cons p _ ih => simpa only [vertices_cons] using ih.append_left p.verts
  | swap p q P =>
    simp only [vertices_cons, ← List.append_assoc]
    exact List.Perm.append_right _ List.perm_append_comm
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

theorem cross_sym {H : Graph V} (hs : Sym H) {p q : Part V} (h : Cross H p q) : Cross H q p := by
  intro a ha b hb
  exact hs (h b hb a ha)

theorem good_perm {H : Graph V} (hs : Sym H) {P Q : List (Part V)} (hp : P.Perm Q) (hg : Good H P) : Good H Q :=
  ⟨(hp.pairwise_iff (cross_sym hs)).mp hg.1, fun p h => hg.2 p (hp.mem_iff.mpr h)⟩

theorem extend_good {H : Graph V} (hs : Sym H) (hir : Irrefl H) {P : List (Part V)} (hg : Good H P)
    {w a : V} (hw : w ∉ vertices P) (hwa : ¬ H w a)
    (hrest : ∀ b, b ∈ vertices P → b ≠ a → H w b)
    (ha : Part.single a ∈ P) :
    ∃ Q : List (Part V), Good H Q ∧ Q.length = P.length ∧ (vertices Q).length = (vertices P).length + 1 := by
  let R := P.erase (.single a)
  have hp : P.Perm (.single a :: R) := List.perm_cons_erase ha
  have hg' := good_perm hs hp hg
  have hcross := (List.pairwise_cons.mp hg'.1)
  let Q := Part.pair a w :: R
  refine ⟨Q,⟨?_,?_⟩,?_,?_⟩
  · apply List.pairwise_cons.mpr
    refine ⟨?_,hcross.2⟩
    intro p hpR b hb c hc
    simp only [Part.verts, List.mem_cons, List.not_mem_nil, or_false] at hb
    have hac : H a c := hcross.1 p hpR a (by simp [Part.verts]) c hc
    rcases hb with rfl | rfl
    · exact hac
    · apply hrest c
      · exact mem_vertices.mpr ⟨p,List.mem_of_mem_erase hpR,hc⟩
      · intro he; subst c; exact hir a hac
  · intro p hpp
    change p ∈ Part.pair a w :: R at hpp
    rcases List.mem_cons.mp hpp with rfl | hpp
    · refine ⟨?_,fun h => hwa (hs h)⟩
      intro eq
      exact hw (mem_vertices.mpr ⟨.single a,ha,by simp [Part.verts,eq]⟩)
    · exact hg.2 p (List.mem_of_mem_erase hpp)
  · change R.length + 1 = P.length
    have h := hp.length_eq
    simp at h
    omega
  · have h := (vertices_perm hp).length_eq
    simp [Part.verts] at h
    simp [Q,Part.verts]
    omega

-- Extend singleton/doubleton parts until exactly s+2 vertices have been obtained.
theorem grow_good {H : Graph V} (hs : Sym H) (hir : Irrefl H) (s : Nat)
    (hnof : ∀ X : List V, X.Nodup → X.length ≤ s+1 → ¬ Fort (compl H) X)
    (P : List (Part V)) (hg : Good H P) (hp : (vertices P) ≠ [])
    (hlen : (vertices P).length ≤ s+2)
    (hmax : ∀ L : List V, L.Pairwise H → L.length ≤ P.length) :
    ∃ Q : List (Part V), Good H Q ∧ (vertices Q).length = s+2 := by
  by_cases h : (vertices P).length = s+2
  · exact ⟨P,hg,h⟩
  have hsmall : (vertices P).length ≤ s+1 := by omega
  obtain ⟨w,a,hw,ha,hwa,hrest⟩ := nonfort_witness hp (hnof _ (good_nodup hir hg) hsmall)
  have hsing := singleton_missing hg hw hrest hmax
  obtain ⟨Q,hq,hql,hqv⟩ := extend_good hs hir hg hw hwa hrest hsing
  have hpos : vertices Q ≠ [] := by
    intro eq
    rw [eq] at hqv
    simp at hqv
  exact grow_good hs hir s hnof Q hq hpos (by omega) (fun L hL => hql ▸ hmax L hL)
termination_by s+2 - (vertices P).length
decreasing_by omega

-- Group whole parts into a two-vertex set and a remainder.
theorem group_two (P : List (Part V)) (h : 2 ≤ (vertices P).length) :
    ∃ A B, P.Perm (A++B) ∧ (vertices A).length = 2 := by
  cases P with
  | nil => simp [vertices] at h
  | cons p P =>
    cases p with
    | pair a b =>
      exact ⟨[.pair a b], P, by simp, by simp [Part.verts,vertices]⟩
    | single a =>
      cases P with
      | nil => simp [vertices,Part.verts] at h
      | cons q R =>
        cases q with
        | single b => exact ⟨[.single a,.single b], R, by simp, by simp [vertices,Part.verts]⟩
        | pair b c => exact ⟨[.pair b c], .single a :: R, List.Perm.swap _ _ _, by simp [vertices,Part.verts]⟩

theorem length_two_list {L : List V} (h : L.length = 2) : ∃ a b, L = [a,b] := by
  cases L with
  | nil => simp at h
  | cons a L =>
    cases L with
    | nil => simp at h
    | cons b L =>
      cases L with
      | nil => exact ⟨a,b,rfl⟩
      | cons c L => simp at h

-- Cross adjacency between all vertices in the two sides of an append.
theorem cross_append {H : Graph V} {A B : List (Part V)} (hg : Good H (A++B))
    {a b : V} (ha : a ∈ vertices A) (hb : b ∈ vertices B) : H a b := by
  obtain ⟨p,hp,hpa⟩ := mem_vertices.mp ha
  obtain ⟨q,hq,hqb⟩ := mem_vertices.mp hb
  exact (List.pairwise_append.mp hg.1).2.2 p hp q hq a hpa b hqb

-- Given exactly s common neighbors, a pair has no further common neighbor.
theorem saturated {H : Graph V} (hB : Bound H s) {u v : V} (huv : u ≠ v)
    {L : List V} (hnd : L.Nodup) (hlen : L.length = s)
    (hall : ∀ x, x ∈ L → H u x ∧ H v x) {x : V} (hx : x ∉ L) :
    ¬ (H u x ∧ H v x) := by
  intro hh
  have h := hB u v huv (x::L) (List.nodup_cons.mpr ⟨hx,hnd⟩) (by
    intro y hy
    rcases List.mem_cons.mp hy with rfl | hy
    · exact hh
    · exact hall y hy)
  simp only [List.length_cons,hlen] at h
  omega

-- From a saturated configuration of s+2 vertices take two whole groups of order two.
theorem good_four_fort {H : Graph V} (hs : Sym H) (hir : Irrefl H) {s : Nat} (hs3 : 3 ≤ s)
    (hB : Bound H s) {P : List (Part V)} (hg : Good H P)
    (hplen : (vertices P).length = s+2) :
    ∃ F : List V, F.Nodup ∧ F.length = 4 ∧ Fort (compl H) F := by
  obtain ⟨A,R,hpA,hlenA⟩ := group_two P (by omega)
  have hlenR : (vertices R).length = s := by
    have h := (vertices_perm hpA).length_eq
    simp [hlenA,hplen] at h
    omega
  obtain ⟨B,C,hpB,hlenB⟩ := group_two R (by omega)
  have hperm : P.Perm (A++B++C) := by
    simpa only [List.append_assoc] using hpA.trans (hpB.append_left A)
  have hg' := good_perm hs hperm hg
  have hlenC : (vertices C).length = s-2 := by
    have h := (vertices_perm hpB).length_eq
    simp [hlenB,hlenR] at h
    omega
  obtain ⟨a,b,hA⟩ := length_two_list hlenA
  obtain ⟨c,d,hB'⟩ := length_two_list hlenB
  let U := vertices (A++B++C)
  have hU : U = [a,b,c,d] ++ vertices C := by simp [U,hA,hB']
  have hndU : U.Nodup := good_nodup hir hg'
  have hndF : ([a,b,c,d] : List V).Nodup := by
    rw [hU] at hndU
    exact (List.nodup_append.mp hndU).1
  have hab : a ≠ b := by
    intro eq
    exact (List.nodup_cons.mp hndF).1 (by simp [eq])
  have hcd : c ≠ d := by
    simpa using (List.nodup_cons.mp ((List.nodup_cons.mp (List.nodup_cons.mp hndF).2).2)).1
  have hAB : ∀ x, x ∈ vertices A → ∀ y, y ∈ vertices B → H x y := by
    intro x hx y hy
    have hh : Good H (A++(B++C)) := by simpa only [List.append_assoc] using hg'
    exact cross_append hh hx (by simp [hy])
  have hAC : ∀ x, x ∈ vertices A → ∀ y, y ∈ vertices C → H x y := by
    intro x hx y hy
    have hh : Good H (A++(B++C)) := by simpa only [List.append_assoc] using hg'
    exact cross_append hh hx (by simp [hy])
  have hBC : ∀ x, x ∈ vertices B → ∀ y, y ∈ vertices C → H x y := by
    intro x hx y hy
    exact cross_append hg' (by simp [hx]) hy
  have ha : a ∈ vertices A := by simp [hA]
  have hb : b ∈ vertices A := by simp [hA]
  have hc : c ∈ vertices B := by simp [hB']
  have hd : d ∈ vertices B := by simp [hB']
  have hnd1 : (vertices B ++ vertices C).Nodup := by
    have h : (vertices A ++ (vertices B ++ vertices C)).Nodup := by simpa [U,List.append_assoc] using hndU
    exact (List.nodup_append.mp h).2.1
  have hnd2 : (vertices A ++ vertices C).Nodup := by
    have h : (vertices A ++ (vertices B ++ vertices C)).Nodup := by simpa [U,List.append_assoc] using hndU
    obtain ⟨h1,h2,h3⟩ := List.nodup_append.mp h
    exact List.nodup_append.mpr ⟨h1,(List.nodup_append.mp h2).2.1,fun x hx y hy => h3 x hx y (by simp [hy])⟩
  have hl1 : (vertices B ++ vertices C).length = s := by simp [hlenB,hlenC]; omega
  have hl2 : (vertices A ++ vertices C).length = s := by simp [hlenA,hlenC]; omega
  refine ⟨[a,b,c,d],hndF,by simp,⟨by simp,?_⟩⟩
  intro x hx y hy hxy
  by_cases hxu : x ∈ U
  · have hxc : x ∈ vertices C := by
      rw [hU,List.mem_append] at hxu
      exact hxu.resolve_left hx
    have hH : H x y := by
      simp only [List.mem_cons,List.not_mem_nil,or_false] at hy
      rcases hy with he | he | he | he
      · rw [he]; exact hs (hAC a ha x hxc)
      · rw [he]; exact hs (hAC b hb x hxc)
      · rw [he]; exact hs (hBC c hc x hxc)
      · rw [he]; exact hs (hBC d hd x hxc)
    exact False.elim (hxy.2 hH)
  · have hn1 : x ∉ vertices B ++ vertices C := by
      intro hm; apply hxu; simp [U,List.append_assoc,hm]
    have hn2 : x ∉ vertices A ++ vertices C := by
      intro hm; apply hxu
      simp only [U,vertices_append,List.mem_append] at *
      rcases hm with hm | hm
      · exact Or.inl (Or.inl hm)
      · exact Or.inr hm
    have h1 := saturated hB hab hnd1 hl1 (fun z hz => by
      rcases List.mem_append.mp hz with hz | hz
      · exact ⟨hAB a ha z hz,hAB b hb z hz⟩
      · exact ⟨hAC a ha z hz,hAC b hb z hz⟩) hn1
    have h2 := saturated hB hcd hnd2 hl2 (fun z hz => by
      rcases List.mem_append.mp hz with hz | hz
      · exact ⟨hs (hAB z hz c hc),hs (hAB z hz d hd)⟩
      · exact ⟨hBC c hc z hz,hBC d hd z hz⟩) hn2
    -- One missing H edge in each of the two pairs gives two distinct complement neighbors.
    have h1' : ¬ H x a ∨ ¬ H x b := by
      classical
      by_cases h : H x a
      · exact Or.inr (fun hh => h1 ⟨hs h,hs hh⟩)
      · exact Or.inl h
    have h2' : ¬ H x c ∨ ¬ H x d := by
      classical
      by_cases h : H x c
      · exact Or.inr (fun hh => h2 ⟨hs h,hs hh⟩)
      · exact Or.inl h
    have hne : ∀ z, z ∈ ([a,b,c,d] : List V) → x ≠ z := fun z hz he => hx (he ▸ hz)
    have hac : a ≠ c := by have h := (List.nodup_cons.mp hndF).1; simp at h; exact h.2.1
    have had : a ≠ d := by have h := (List.nodup_cons.mp hndF).1; simp at h; exact h.2.2
    have hbc : b ≠ c := by have h := (List.nodup_cons.mp (List.nodup_cons.mp hndF).2).1; simp at h; exact h.1
    have hbd : b ≠ d := by have h := (List.nodup_cons.mp (List.nodup_cons.mp hndF).2).1; simp at h; exact h.2
    rcases h1' with hna | hnb <;> rcases h2' with hnc | hnd
    · by_cases hay : a = y
      · exact ⟨c,by simp,fun eq => hac (hay.trans eq.symm),hne c (by simp),hnc⟩
      · exact ⟨a,by simp,hay,hne a (by simp),hna⟩
    · by_cases hay : a = y
      · exact ⟨d,by simp,fun eq => had (hay.trans eq.symm),hne d (by simp),hnd⟩
      · exact ⟨a,by simp,hay,hne a (by simp),hna⟩
    · by_cases hby : b = y
      · exact ⟨c,by simp,fun eq => hbc (hby.trans eq.symm),hne c (by simp),hnc⟩
      · exact ⟨b,by simp,hby,hne b (by simp),hnb⟩
    · by_cases hby : b = y
      · exact ⟨d,by simp,fun eq => hbd (hby.trans eq.symm),hne d (by simp),hnd⟩
      · exact ⟨b,by simp,hby,hne b (by simp),hnb⟩

-- Complement lemma, stated for arbitrary finite simple graphs (Fin n).
theorem complement_fort_bound {n s : Nat} {H : Graph (Fin n)}
    (hs : Sym H) (hir : Irrefl H) (hs3 : 3 ≤ s) (hn : s+2 ≤ n) (hB : Bound H s) :
    ∃ F : List (Fin n), F.Nodup ∧ F.length ≤ s+1 ∧ Fort (compl H) F := by
  classical
  apply Classical.byContradiction
  intro hno
  have hnof : ∀ X : List (Fin n), X.Nodup → X.length ≤ s+1 → ¬ Fort (compl H) X :=
    fun X hnd hlen hf => hno ⟨X,hnd,hlen,hf⟩
  obtain ⟨C,hC,hmax⟩ := max_clique hir
  have hpos : C ≠ [] := by
    intro eq
    let a : Fin n := ⟨0,by omega⟩
    have h := hmax [a] (by simp)
    simp [eq] at h
  have hconfig : ∃ Q : List (Part (Fin n)), Good H Q ∧ (vertices Q).length = s+2 := by
    by_cases h : s+2 ≤ C.length
    · let D := C.take (s+2)
      have hD : D.Pairwise H := List.Pairwise.sublist (List.take_sublist _ _) hC
      refine ⟨D.map Part.single, good_singles hD, ?_⟩
      rw [vertices_singles]
      change (C.take (s+2)).length = s+2
      rw [List.length_take, Nat.min_eq_left h]
    · apply grow_good hs hir s hnof (C.map Part.single) (good_singles hC)
      · simpa using hpos
      · simp; omega
      · simpa using hmax
  obtain ⟨Q,hq,hql⟩ := hconfig
  obtain ⟨F,hnd,hlen,hF⟩ := good_four_fort hs hir hs3 hB hq hql
  exact hno ⟨F,hnd,by omega,hF⟩

-- Zero-forcing semantics: legal force from outside the white set to its unique white neighbor.
def Force (G : Graph V) (W : List V) (u x : V) : Prop :=
  u ∉ W ∧ x ∈ W ∧ G u x ∧ ∀ y, y ∈ W → G u y → y = x

inductive Peel (G : Graph V) : List V → Prop where
  | nil : Peel G []
  | step {W : List V} {u x : V} : Force G W u x → Peel G (W.erase x) → Peel G W

theorem unique_witness {G : Graph V} {W : List V} (hne : W ≠ []) (hn : ¬ Fort G W) :
    ∃ u x, Force G W u x := by
  classical
  unfold Fort at hn
  have h : ¬ ∀ u, u ∉ W → ∀ x, x ∈ W → G u x → ∃ z, z ∈ W ∧ z ≠ x ∧ G u z :=
    fun hh => hn ⟨hne,hh⟩
  simp only [Classical.not_forall, not_exists, not_and] at h
  obtain ⟨u,hu,x,hx,hux,hrest⟩ := h
  refine ⟨u,x,hu,hx,hux,?_⟩
  intro y hy huy
  apply Classical.byContradiction
  intro hne
  exact hrest y hy hne huy

theorem peel_small {G : Graph V} {t : Nat}
    (hnof : ∀ L : List V, L.Nodup → L.length < t → ¬ Fort G L)
    (W : List V) (hnd : W.Nodup) (hlen : W.length < t) : Peel G W := by
  by_cases he : W = []
  · subst W; exact Peel.nil
  obtain ⟨u,x,hf⟩ := unique_witness he (hnof W hnd hlen)
  apply Peel.step hf
  have hh := List.length_erase_of_mem hf.2.1
  exact peel_small hnof (W.erase x) (hnd.erase x) (by omega)
termination_by W.length
decreasing_by
  have hh := List.length_erase_of_mem hf.2.1
  have hp : W.length > 0 := List.length_pos_iff.mpr he
  omega

theorem peel_cons {G : Graph V} {W : List V} {u x : V} (hp : Peel G W)
    (hu : u ∉ x::W) (hux : G u x) (hrest : ∀ y, y ∈ W → ¬ G u y) : Peel G (x::W) := by
  have hf : Force G (x::W) u x := by
    refine ⟨hu,by simp,hux,?_⟩
    intro y hy huy
    rcases List.mem_cons.mp hy with he | hm
    · exact he
    · exact False.elim (hrest y hm huy)
  apply Peel.step hf
  simpa using hp

theorem no_isolate {G : Graph V} (hs : Sym G) {t : Nat} (ht : 1 < t)
    (hnof : ∀ L : List V, L.Nodup → L.length < t → ¬ Fort G L) (u : V) :
    ∃ x, x ≠ u ∧ G u x := by
  obtain ⟨x,y,hf⟩ := unique_witness (by simp : [u] ≠ []) (hnof [u] (by simp) (by simpa using ht))
  have he : y = u := by simpa using hf.2.1
  subst y
  exact ⟨x,by simpa using hf.1,hs hf.2.2.1⟩

theorem no_twins {G : Graph V} (hs : Sym G) {t : Nat} (ht : 2 < t)
    (hnof : ∀ L : List V, L.Nodup → L.length < t → ¬ Fort G L) {u v : V} (huv : u ≠ v) :
    ∃ x, x ≠ u ∧ x ≠ v ∧ ((G u x ∧ ¬G v x) ∨ (G v x ∧ ¬G u x)) := by
  obtain ⟨x,y,hf⟩ := unique_witness (by simp : [u,v] ≠ []) (hnof [u,v] (by simp [huv]) (by simpa using ht))
  have hx : x ≠ u ∧ x ≠ v := by simpa using hf.1
  refine ⟨x,hx.1,hx.2,?_⟩
  have hy : y = u ∨ y = v := by simpa using hf.2.1
  rcases hy with he | he
  · subst y
    exact Or.inl ⟨hs hf.2.2.1,fun h => huv (hf.2.2.2 v (by simp) (hs h)).symm⟩
  · subst y
    exact Or.inr ⟨hs hf.2.2.1,fun h => huv (hf.2.2.2 u (by simp) (hs h))⟩

theorem compl_sym {G : Graph V} (hs : Sym G) : Sym (compl G) := by
  intro x y h
  exact ⟨Ne.symm h.1,fun hh => h.2 (hs hh)⟩

theorem compl_irrefl (G : Graph V) : Irrefl (compl G) := fun _ h => h.1 rfl

theorem compl_compl {G : Graph V} (hir : Irrefl G) : compl (compl G) = G := by
  classical
  funext u v
  apply propext
  constructor
  · intro h
    apply Classical.byContradiction
    intro hn
    exact h.2 ⟨h.1,hn⟩
  · intro h
    have hne : u ≠ v := by intro he; subst v; exact hir u h
    exact ⟨hne,fun hh => hh.2 h⟩

-- Two distinct blue sources or a two-edge forcing chain extend a small white set.
theorem two_force_extension {G : Graph V} (hs : Sym G) {t : Nat} (ht : 5 ≤ t)
    (hnof : ∀ L : List V, L.Nodup → L.length < t → ¬ Fort G L)
    {u v : V} (huv : u ≠ v) {A : List V} (hnd : A.Nodup) (hlen : A.length = t-1)
    (ha : ∀ a, a ∈ A → compl G u a ∧ compl G v a) :
    ∃ W : List V, W.Nodup ∧ W.length = t+1 ∧ Peel G W := by
  classical
  have hp := peel_small hnof A hnd (by omega)
  have huA : u ∉ A := fun h => (ha u h).1.1 rfl
  have hvA : v ∉ A := fun h => (ha v h).2.1 rfl
  have hu0 : ∀ a, a ∈ A → ¬G u a := fun a h => (ha a h).1.2
  have hv0 : ∀ a, a ∈ A → ¬G v a := fun a h => (ha a h).2.2
  obtain ⟨x,hxu,hxv,hx⟩ := no_twins hs (by omega : 2 < t) hnof huv
  by_cases huvG : G u v
  · rcases hx with ⟨hux,hnvx⟩ | ⟨hvx,hnux⟩
    · have hxA : x ∉ A := fun h => hu0 x h hux
      refine ⟨u::x::A,?_,by simp [hlen]; omega,?_⟩
      · simp [List.nodup_cons,Ne.symm hxu,huA,hxA,hnd]
      · have p2 := peel_cons hp (u := u) (x := x) (by simp [Ne.symm hxu,huA]) hux hu0
        exact peel_cons p2 (u := v) (x := u) (by simp [Ne.symm huv,Ne.symm hxv,hvA]) (hs huvG)
          (by
            intro a hm
            rcases List.mem_cons.mp hm with he | hem
            · rw [he]; exact hnvx
            · exact hv0 a hem)
    · have hxA : x ∉ A := fun h => hv0 x h hvx
      refine ⟨v::x::A,?_,by simp [hlen]; omega,?_⟩
      · simp [List.nodup_cons,Ne.symm hxv,hvA,hxA,hnd]
      · have p2 := peel_cons hp (u := v) (x := x) (by simp [Ne.symm hxv,hvA]) hvx hv0
        exact peel_cons p2 (u := u) (x := v) (by simp [huv,Ne.symm hxu,huA]) huvG
          (by
            intro a hm
            rcases List.mem_cons.mp hm with he | hem
            · rw [he]; exact hnux
            · exact hu0 a hem)
  · rcases hx with ⟨hux,hnvx⟩ | ⟨hvx,hnux⟩
    · obtain ⟨y,hyv,hvy⟩ := no_isolate hs (by omega : 1 < t) hnof v
      have hyu : y ≠ u := fun he => huvG (hs (he ▸ hvy))
      have hyx : y ≠ x := fun he => hnvx (he ▸ hvy)
      have hxA : x ∉ A := fun h => hu0 x h hux
      have hyA : y ∉ A := fun h => hv0 y h hvy
      refine ⟨y::x::A,?_,by simp [hlen]; omega,?_⟩
      · simp [List.nodup_cons,hyx,hyA,hxA,hnd]
      · have p2 := peel_cons hp (u := u) (x := x) (by simp [Ne.symm hxu,huA]) hux hu0
        exact peel_cons p2 (u := v) (x := y) (by simp [Ne.symm hyv,Ne.symm hxv,hvA]) hvy
          (by
            intro a hm
            rcases List.mem_cons.mp hm with he | hem
            · rw [he]; exact hnvx
            · exact hv0 a hem)
    · obtain ⟨y,hyu,huy⟩ := no_isolate hs (by omega : 1 < t) hnof u
      have hyv : y ≠ v := fun he => huvG (he ▸ huy)
      have hyx : y ≠ x := fun he => hnux (he ▸ huy)
      have hxA : x ∉ A := fun h => hv0 x h hvx
      have hyA : y ∉ A := fun h => hu0 y h huy
      refine ⟨y::x::A,?_,by simp [hlen]; omega,?_⟩
      · simp [List.nodup_cons,hyx,hyA,hxA,hnd]
      · have p2 := peel_cons hp (u := v) (x := x) (by simp [Ne.symm hxv,hvA]) hvx hv0
        exact peel_cons p2 (u := u) (x := y) (by simp [Ne.symm hyu,Ne.symm hxu,huA]) huy
          (by
            intro a hm
            rcases List.mem_cons.mp hm with he | hem
            · rw [he]; exact hnux
            · exact hu0 a hem)

-- Main statement: if no fort has fewer than t vertices, t>=5, there is a
-- white set of exactly t+1 vertices which can be completely forced.
theorem strict_gap {n t : Nat} {G : Graph (Fin n)} (hs : Sym G) (hir : Irrefl G)
    (ht : 5 ≤ t) (hn : t ≤ n)
    (hnof : ∀ L : List (Fin n), L.Nodup → L.length < t → ¬ Fort G L) :
    ∃ W : List (Fin n), W.Nodup ∧ W.length = t+1 ∧ Peel G W := by
  classical
  apply Classical.byContradiction
  intro hno
  have hB : Bound (compl G) (t-2) := by
    intro u v huv L hnd hcommon
    apply Classical.byContradiction
    intro hh
    have hlong : t-1 ≤ L.length := by omega
    let A := L.take (t-1)
    have hsub := List.take_sublist (t-1) L
    have hndA := hsub.nodup hnd
    have hlenA : A.length = t-1 := by simp [A,List.length_take,Nat.min_eq_left hlong]
    exact hno (two_force_extension hs ht hnof huv hndA hlenA (fun a ha => hcommon a (hsub.subset ha)))
  obtain ⟨F,hnd,hlen,hF⟩ := complement_fort_bound (compl_sym hs) (compl_irrefl G) (s := t-2) (by omega) (by omega) hB
  rw [compl_compl hir] at hF
  exact hnof F hnd (by omega) hF

-- A fort contained in the remaining white set survives every legal force.
theorem peel_no_fort {G : Graph V} {W : List V} (hp : Peel G W)
    {F : List V} (hf : Fort G F) (hsub : F ⊆ W) : False := by
  induction hp with
  | nil =>
    apply hf.1
    exact List.eq_nil_iff_forall_not_mem.mpr (fun x hx => by simpa using hsub hx)
  | @step W u x hforce hp ih =>
    apply ih
    intro y hy
    have hne : y ≠ x := by
      intro he
      subst y
      have huf : u ∉ F := fun hu => hforce.1 (hsub hu)
      obtain ⟨z,hz,hzx,huz⟩ := hf.2 u huf x hy hforce.2.2.1
      exact hzx (hforce.2.2.2 z (hsub hz) huz)
    exact List.mem_erase_of_ne hne |>.mpr (hsub hy)

-- Cardinality formulations of the two graph invariants, using white sets.
def FailedUpper {n : Nat} (G : Graph (Fin n)) (k : Nat) : Prop :=
  ∀ W : List (Fin n), W.Nodup → ¬ Peel G W → n-W.length ≤ k

def ZeroLower {n : Nat} (G : Graph (Fin n)) (k : Nat) : Prop :=
  ∀ W : List (Fin n), W.Nodup → Peel G W → k ≤ n-W.length

-- In particular, if F(G) = Z(G) = k then n <= k+4.
-- The weaker assumptions F(G) <= k <= Z(G) are sufficient.
theorem equality_upper_diagonal {n k : Nat} {G : Graph (Fin n)}
    (hs : Sym G) (hir : Irrefl G) (hF : FailedUpper G k) (hZ : ZeroLower G k) :
    n ≤ k+4 := by
  apply Classical.byContradiction
  intro hn
  have ht : 5 ≤ n-k := by omega
  have hnof : ∀ L : List (Fin n), L.Nodup → L.length < n-k → ¬ Fort G L := by
    intro L hnd hlen hf
    have h := hF L hnd (fun hp => peel_no_fort hp hf (fun _ hx => hx))
    omega
  obtain ⟨W,hnd,hlen,hp⟩ := strict_gap hs hir ht (by omega) hnof
  have hh := hZ W hnd hp
  have hW := hnd.length_le_of_subset (l₂ := List.finRange n) (fun a _ => List.mem_finRange a)
  simp at hW
  omega

#print axioms complement_fort_bound
#print axioms strict_gap
#print axioms equality_upper_diagonal

end FailedZeroForcing
