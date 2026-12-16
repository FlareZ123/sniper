import UnionIntersectionsCut13
import UnionHypergraph6

namespace UnionSetBound6
open Lean.Grind Std UnionIntersections13 UnionExact6 UnionPairPack6 UnionHypergraph6
set_option linter.unusedSectionVars false
set_option maxHeartbeats 6000000

noncomputable def maxList {A : Type} (I : List (S A)) (D : S A) : List (S A) := by
  classical
  exact I.filter (fun M => decide (MaxIn I D M))

theorem mem_maxList {A : Type} (I : List (S A)) (D M : S A) :
    M ∈ maxList I D ↔ MaxIn I D M := by
  classical
  unfold maxList
  rw [List.mem_filter]
  simp only [decide_eq_true_eq]
  exact ⟨fun h => h.2,fun h => ⟨h.1,h⟩⟩

noncomputable def pointMark {A : Type} (x : A) (M : S A) : Bool := by
  classical
  exact decide (M x)

theorem pointMark_true {A : Type} (x : A) (M : S A) : pointMark x M=true ↔ M x := by
  classical
  simp [pointMark]

theorem pointMark_false {A : Type} (x : A) (M : S A) : pointMark x M=false ↔ ¬ M x := by
  classical
  simp [pointMark]

-- All six conditions of the abstract cut system follow from the original
-- pair-covered set-family semantics, using the existing structural lemmas.
noncomputable def maxSystem {A J : Type} (F : J → S A) (I : List (S A)) (hI : I.Nodup)
    (closed : ∀ i j, i ≠ j → Inter (F i) (F j) ∈ I) : CutSystem (S A) J A where
  edge i := maxList I (F i)
  mark := pointMark
  good i := PairCovered F i ∧ F i ∉ I ∧ (∃ j, j ≠ i)
  nodup := by
    intro i hi
    unfold maxList
    exact List.Nodup.sublist List.filter_sublist hI
  size := by
    intro i hi
    obtain ⟨a,b,c,ha,hb,hc,hab,hac,hbc⟩ := threeMax F I closed i hi.2.2 hi.1 hi.2.1
    have hn : ([a,b,c] : List (S A)).Nodup := by simp [List.nodup_cons,hab,hac,hbc]
    have hs : [a,b,c] ⊆ maxList I (F i) := by
      intro M hM
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hM
      rcases hM with rfl | rfl | rfl
      · exact (mem_maxList I _ _).mpr ha
      · exact (mem_maxList I _ _).mpr hb
      · exact (mem_maxList I _ _).mpr hc
    exact hn.length_le_of_subset hs
  pair_unique := by
    intro i j hi hj hne a b hab hai hbi haj hbj
    have h := maxPairUnique F I closed i j a b ((mem_maxList I _ _).mp hai) ((mem_maxList I _ _).mp hbi)
      hab ((mem_maxList I _ _).mp haj).2.1 ((mem_maxList I _ _).mp hbj).2.1
    exact hne h
  split := by
    intro i hi
    obtain ⟨x,a,b,c,ha,hb,hc,hax,hbx,hcx,hbc⟩ := splittable F I closed i hi.2.2 hi.1 hi.2.1
    exact ⟨x,b,a,(mem_maxList I _ _).mpr hb,(mem_maxList I _ _).mpr ha,
      (pointMark_true x b).mpr hbx,(pointMark_false x a).mpr hax⟩
  inside_two := by
    intro i x hi hv
    obtain ⟨v,hv,hvx⟩ := hv
    have hix := ((mem_maxList I _ _).mp hv).2.1 x ((pointMark_true x v).mp hvx)
    obtain ⟨a,b,ha,hb,hax,hbx,hab⟩ := pointTwoMax F I closed i hi.1 hi.2.1 x hix
    have hn : ([a,b] : List (S A)).Nodup := by simp [List.nodup_cons,hab]
    have hs : [a,b] ⊆ (maxList I (F i)).filter (pointMark x) := by
      intro M hm
      simp only [List.mem_cons,List.not_mem_nil,or_false] at hm
      rcases hm with rfl | rfl
      · exact List.mem_filter.mpr ⟨(mem_maxList I _ _).mpr ha,(pointMark_true x _).mpr hax⟩
      · exact List.mem_filter.mpr ⟨(mem_maxList I _ _).mpr hb,(pointMark_true x _).mpr hbx⟩
    exact hn.length_le_of_subset hs
  outside_unique := by
    intro i j x v hi hj hvi hvj hvx hui huj
    obtain ⟨a,ha,hax⟩ := hui
    obtain ⟨b,hb,hbx⟩ := huj
    have hix := ((mem_maxList I _ _).mp ha).2.1 x ((pointMark_true x a).mp hax)
    have hjx := ((mem_maxList I _ _).mp hb).2.1 x ((pointMark_true x b).mp hbx)
    exact outsideCutUnique F I closed i j v ((mem_maxList I _ _).mp hvi)
      ((mem_maxList I _ _).mp hvj).2.1 x ((pointMark_false x v).mp hvx) hix hjx

variable {R : Type} [Field R] [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R]
attribute [local instance] Semiring.natCast

-- The exact finite pair-covered family theorem. J is a finite list of distinct
-- original indices and F is injective there; I is a duplicate-free list of all
-- pairwise intersections (a superset also suffices). PairCovered quantifies
-- every point pair including equal points. For a finite family use J=Fin m
-- and members=List.finRange m. The field/root hypotheses hold over the reals.
theorem pair_covered_bound {A J : Type} (F : J → S A) (I : List (S A)) (members : List J)
    (hI : I.Nodup) (hm : members.Nodup)
    (closed : ∀ i j, i ≠ j → Inter (F i) (F j) ∈ I)
    (inj : ∀ i j, i ∈ members → j ∈ members → F i=F j → i=j)
    (cover : ∀ i, i ∈ members → PairCovered F i)
    (other : ∀ i, i ∈ members → ∃ j, j ≠ i)
    (root : Nat → R) (hr : ∀ n, 1 ≤ root n) (hb : ∀ n, b2 (root n)=(n:R)) :
    (members.length:R) ≤ b2 (root I.length)+b3 (root I.length) := by
  classical
  let sys := maxSystem F I hI closed
  let p : J → Bool := fun i => decide (F i ∈ I)
  let ins := members.filter p
  let out := members.filter (fun i => !p i)
  have hins : ins.length ≤ I.length := by
    apply witness_bound ins I (fun i M => F i=M) (List.Nodup.sublist List.filter_sublist hm)
    · intro i hi
      have hp := (List.mem_filter.mp hi).2
      exact ⟨F i,by simpa [p] using hp,rfl⟩
    · intro i j hi hj M h1 h2
      exact inj i j (List.mem_filter.mp hi).1 (List.mem_filter.mp hj).1 (h1.trans h2.symm)
  have hout : ∀ i, i ∈ out → sys.good i ∧ sys.edge i ⊆ I := by
    intro i hi
    have hm' := (List.mem_filter.mp hi).1
    have hp := (List.mem_filter.mp hi).2
    have hni : F i ∉ I := by simpa [p] using hp
    refine ⟨⟨cover i hm',hni,other i hm'⟩,?_⟩
    intro M hM
    exact ((mem_maxList I _ _).mp hM).1
  have h := bound sys root hr hb I.length I out rfl hI (List.Nodup.sublist List.filter_sublist hm) hout
  have hlen : members.length=ins.length+out.length := filter_length_partition members p
  have hcast : (ins.length:R)≤(I.length:R) := OrderedRing.natCast_le_natCast_of_le _ _ hins
  have hc : (members.length:R)=(ins.length:R)+(out.length:R) := by
    rw [hlen]
    exact Semiring.natCast_add (α := R) ins.length out.length
  rw [hb]
  grind

-- Finite-index corollary has no extra list or injectivity convention hidden.
theorem finite_pair_covered_bound {A : Type} (m : Nat) (F : Fin m → S A) (I : List (S A))
    (hI : I.Nodup) (hm : 2≤m)
    (closed : ∀ i j, i ≠ j → Inter (F i) (F j) ∈ I)
    (inj : ∀ i j, F i=F j → i=j)
    (cover : ∀ i, PairCovered F i)
    (root : Nat → R) (hr : ∀ n, 1 ≤ root n) (hb : ∀ n, b2 (root n)=(n:R)) :
    (m:R) ≤ b2 (root I.length)+b3 (root I.length) := by
  have other : ∀ i : Fin m, ∃ j, j ≠ i := by
    intro i
    let a : Fin m := ⟨0,by omega⟩
    let b : Fin m := ⟨1,by omega⟩
    by_cases h : a=i
    · refine ⟨b,?_⟩
      intro e
      have e' : a=b := h.trans e.symm
      have hh := congrArg Fin.val e'
      simp [a,b] at hh
    · exact ⟨a,h⟩
  have h := pair_covered_bound F I (List.finRange m) hI (List.nodup_finRange m) closed
    (fun i j _ _ e => inj i j e) (fun i _ => cover i) (fun i _ => other i) root hr hb
  simpa only [List.length_finRange] using h

#print axioms maxSystem
#print axioms pair_covered_bound
#print axioms finite_pair_covered_bound
end UnionSetBound6
