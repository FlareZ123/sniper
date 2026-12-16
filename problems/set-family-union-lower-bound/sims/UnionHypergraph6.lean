import UnionExact6
import UnionPairPack6

namespace UnionHypergraph6
open Lean.Grind Std UnionExact6 UnionPairPack6
set_option linter.unusedSectionVars false
set_option maxHeartbeats 6000000

-- A finite family of edges (identified by distinct indices) and a family
-- of admissible cuts. The axioms are precisely the maximal-intersection
-- consequences: at least three vertices, pair uniqueness, splitability,
-- at least two inside vertices, and disjoint exterior vertices.
structure CutSystem (V E P : Type) where
  edge : E → List V
  mark : P → V → Bool
  good : E → Prop
  nodup : ∀ e, good e → (edge e).Nodup
  size : ∀ e, good e → 3 ≤ (edge e).length
  pair_unique : ∀ e f, good e → good f → e ≠ f → PairDisjoint (edge e) (edge f)
  split : ∀ e, good e → ∃ p v w, v ∈ edge e ∧ w ∈ edge e ∧ mark p v = true ∧ mark p w = false
  inside_two : ∀ e p, good e → (∃ v, v ∈ edge e ∧ mark p v = true) →
      2 ≤ ((edge e).filter (mark p)).length
  outside_unique : ∀ e f p v, good e → good f → v ∈ edge e → v ∈ edge f →
      mark p v = false → (∃ u, u ∈ edge e ∧ mark p u = true) →
      (∃ u, u ∈ edge f ∧ mark p u = true) → e = f

-- Ordinary finite resource injection, with no cardinality axiom.
theorem witness_bound {E V : Type} (L : List E) (W : List V) (rel : E → V → Prop)
    (hn : L.Nodup) (hex : ∀ e, e ∈ L → ∃ v, v ∈ W ∧ rel e v)
    (hu : ∀ e f, e ∈ L → f ∈ L → ∀ v, rel e v → rel f v → e = f) :
    L.length ≤ W.length := by
  classical
  cases L with
  | nil => simp
  | cons e L =>
    let L0 := e::L
    obtain ⟨v0,hv0,_⟩ := hex e List.mem_cons_self
    let f : E → V := fun a => if h : a ∈ L0 then Classical.choose (hex a h) else v0
    have hspec : ∀ a, a ∈ L0 → f a ∈ W ∧ rel a (f a) := by
      intro a ha
      simp only [f, dite_eq_left ha]
      exact Classical.choose_spec (hex a ha)
    have hnd : (L0.map f).Nodup := by
      rw [List.nodup_iff_pairwise_ne,List.pairwise_map]
      apply List.Pairwise.imp_of_mem _ (List.nodup_iff_pairwise_ne.mp hn)
      intro a b ha hb hne h
      exact hne (hu a b ha hb (f a) (hspec a ha).2 (h.symm ▸ (hspec b hb).2))
    have hsub : L0.map f ⊆ W := by
      intro v hv
      obtain ⟨a,ha,he⟩ := List.mem_map.mp hv
      exact he ▸ (hspec a ha).1
    have h := hnd.length_le_of_subset hsub
    simpa [L0] using h

-- Two disjoint predicates and their remaining class partition a list.
theorem partition_length {E : Type} (L : List E) (p q : E → Bool)
    (h : ∀ e, e ∈ L → p e = true → q e = true → False) :
    L.length = (L.filter p).length+(L.filter q).length+
      (L.filter (fun e => !(p e) && !(q e))).length := by
  induction L with
  | nil => rfl
  | cons e L ih =>
    have hi := ih (fun a ha => h a (List.mem_cons_of_mem _ ha))
    cases hp : p e <;> cases hq : q e
    · simp [hp,hq]; omega
    · simp [hp,hq]; omega
    · simp [hp,hq]; omega
    · exact False.elim (h e List.mem_cons_self hp hq)

theorem filter_length_partition {V : Type} (W : List V) (p : V → Bool) :
    W.length = (W.filter p).length+(W.filter (fun v => !p v)).length := by
  induction W with
  | nil => rfl
  | cons v W ih =>
    cases hp : p v <;> simp [hp] <;> omega

theorem filter_pos {V : Type} (W : List V) (p : V → Bool)
    (h : ∃ v, v ∈ W ∧ p v = true) : 0 < (W.filter p).length := by
  obtain ⟨v,hv,hp⟩ := h
  have hm : v ∈ W.filter p := List.mem_filter.mpr ⟨hv,hp⟩
  apply List.length_pos_iff.mpr
  intro hnil
  rw [hnil] at hm
  simp at hm

-- We use an ordered field with the generalized-binomial inverse at natural
-- arguments. This is automatic over the reals: root(n)=(1+sqrt(1+8n))/2.
variable {R : Type} [Field R] [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R]
attribute [local instance] Semiring.natCast

theorem root_ge_two (x : R) (n : Nat) (hn : 1 ≤ n) (hx : 1 ≤ x) (hb : b2 x = (NatCast.natCast n : R)) :
    2 ≤ x := by
  have h1 : (1:R) ≤ (NatCast.natCast n : R) := by simpa only [Semiring.natCast_one] using (OrderedRing.natCast_le_natCast_of_le (R := R) 1 n hn)
  apply Classical.byContradiction
  intro h
  have hlt : x < 2 := by grind
  have h2 := b2_strict x 2 hx hlt
  have he : b2 (2:R)=1 := by unfold b2; grind
  grind

theorem root_value_nonneg (x : R) (n : Nat) (hx : 1 ≤ x) (hb : b2 x = (NatCast.natCast n : R)) :
    0 ≤ b3 x := by
  by_cases hn : n=0
  · subst n
    have h : x=1 := by
      apply Classical.byContradiction
      intro hne
      have hlt : (1:R)<x := by grind
      have he := b2_strict 1 x (by grind) hlt
      have hzero : b2 (1:R)=0 := by unfold b2; grind
      grind
    subst x
    unfold b3
    grind
  · have h2 := root_ge_two x n (by omega) hx hb
    have ha : 0 ≤ x := by grind
    have hb' : 0 ≤ x-1 := by grind
    have hc : 0 ≤ x-2 := by grind
    have hp := OrderedRing.mul_nonneg (OrderedRing.mul_nonneg ha hb') hc
    unfold b3
    grind

-- Complete strong induction on the vertex list length for the abstract
-- finite cut system; actual filters produce all three edge classes.
theorem bound {V E P : Type} (S : CutSystem V E P) (root : Nat → R)
    (hr : ∀ n, 1 ≤ root n) (hb : ∀ n, b2 (root n) = (NatCast.natCast n : R))
    (n : Nat) : ∀ (W : List V) (L : List E), W.length=n → W.Nodup → L.Nodup →
      (∀ e, e ∈ L → S.good e ∧ S.edge e ⊆ W) →
      (NatCast.natCast L.length : R) ≤ b3 (root n) := by
  classical
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro W L hlen hW hL hgood
    by_cases hnil : L=[]
    · subst L
      simp only [List.length_nil, Semiring.natCast_zero]
      exact root_value_nonneg (root n) n (hr n) (hb n)
    obtain ⟨e0,he0⟩ : ∃ e, e ∈ L := by
      cases L with
      | nil => exact False.elim (hnil rfl)
      | cons e l => exact ⟨e,List.mem_cons_self⟩
    obtain ⟨p,v,w,hv,hw,hpv,hpw⟩ := S.split e0 (hgood e0 he0).1
    let m := S.mark p
    let W1 := W.filter m
    let W0 := W.filter (fun v => !m v)
    let inside : E → Bool := fun e => (S.edge e).all m
    let outside : E → Bool := fun e => (S.edge e).all (fun v => !m v)
    let I := L.filter inside
    let O := L.filter outside
    let C := L.filter (fun e => !inside e && !outside e)
    have ha : 0 < W1.length := filter_pos W m ⟨v,(hgood e0 he0).2 hv,hpv⟩
    have hb0 : 0 < W0.length := filter_pos W _ ⟨w,(hgood e0 he0).2 hw,by simp [m,hpw]⟩
    have hwlen : n=W1.length+W0.length := hlen.symm.trans (filter_length_partition W m)
    have ha' : W1.length<n := by omega
    have hb' : W0.length<n := by omega
    have hW1 : W1.Nodup := List.Nodup.sublist List.filter_sublist hW
    have hW0 : W0.Nodup := List.Nodup.sublist List.filter_sublist hW
    have hI : I.Nodup := List.Nodup.sublist List.filter_sublist hL
    have hO : O.Nodup := List.Nodup.sublist List.filter_sublist hL
    have hC : C.Nodup := List.Nodup.sublist List.filter_sublist hL
    have hIL : ∀ e, e ∈ I → e ∈ L := fun e he => (List.mem_filter.mp he).1
    have hOL : ∀ e, e ∈ O → e ∈ L := fun e he => (List.mem_filter.mp he).1
    have hCL : ∀ e, e ∈ C → e ∈ L := fun e he => (List.mem_filter.mp he).1
    have hIgood : ∀ e, e ∈ I → S.good e ∧ S.edge e ⊆ W1 := by
      intro e he
      have h := hgood e (hIL e he)
      refine ⟨h.1,?_⟩
      intro u hu
      exact List.mem_filter.mpr ⟨h.2 hu,(List.all_eq_true.mp (List.mem_filter.mp he).2) u hu⟩
    have hOgood : ∀ e, e ∈ O → S.good e ∧ S.edge e ⊆ W0 := by
      intro e he
      have h := hgood e (hOL e he)
      refine ⟨h.1,?_⟩
      intro u hu
      exact List.mem_filter.mpr ⟨h.2 hu,(List.all_eq_true.mp (List.mem_filter.mp he).2) u hu⟩
    have hi := ih W1.length ha' W1 I rfl hW1 hI hIgood
    have ho := ih W0.length hb' W0 O rfl hW0 hO hOgood
    have hdis : ∀ e, e ∈ L → inside e=true → outside e=true → False := by
      intro e he h1 h0
      obtain ⟨q,a,b,ha,hb,_,_⟩ := S.split e (hgood e he).1
      have hp := List.all_eq_true.mp h1 a ha
      have hn := List.all_eq_true.mp h0 a ha
      simp [hp] at hn
    have hLlen : L.length=I.length+O.length+C.length := partition_length L inside outside hdis
    have hCtrue : ∀ e, e ∈ C → ∃ u, u ∈ S.edge e ∧ m u=true := by
      intro e he
      have h := (List.mem_filter.mp he).2
      have h0 : outside e=false := by simp at h; exact h.2
      obtain ⟨u,hu,hp⟩ := List.all_eq_false.mp h0
      exact ⟨u,hu,by cases hm : m u <;> simp_all⟩
    have hCfalse : ∀ e, e ∈ C → ∃ u, u ∈ S.edge e ∧ m u=false := by
      intro e he
      have h := (List.mem_filter.mp he).2
      have h0 : inside e=false := by simp at h; exact h.1
      obtain ⟨u,hu,hp⟩ := List.all_eq_false.mp h0
      exact ⟨u,hu,by cases hm : m u <;> simp_all⟩
    have hc : C.length≤W0.length := by
      apply witness_bound C W0 (fun e u => u ∈ S.edge e ∧ m u=false) hC
      · intro e he
        obtain ⟨u,hu,hmu⟩ := hCfalse e he
        exact ⟨u,List.mem_filter.mpr ⟨(hgood e (hCL e he)).2 hu,by simp [hmu]⟩,hu,hmu⟩
      · intro e f he hf u hu hv
        exact S.outside_unique e f p u (hgood e (hCL e he)).1 (hgood f (hCL f hf)).1
          hu.1 hv.1 hu.2 (hCtrue e he) (hCtrue f hf)
    -- Apply the finite ordered-pair packing theorem to all projected edges.
    let IP := I.map S.edge
    let CP := C.map (fun e => (S.edge e).filter m)
    have hnProj : ∀ e, e ∈ IP++CP → e.Nodup ∧ e ⊆ W1 := by
      intro e he
      rcases List.mem_append.mp he with he | he
      · obtain ⟨a,ha,rfl⟩ := List.mem_map.mp he
        exact ⟨S.nodup a (hIgood a ha).1,(hIgood a ha).2⟩
      · obtain ⟨a,ha,rfl⟩ := List.mem_map.mp he
        have hg := hgood a (hCL a ha)
        exact ⟨List.Nodup.sublist List.filter_sublist (S.nodup a hg.1),List.filter_subset m hg.2⟩
    have hpair : (IP++CP).Pairwise PairDisjoint := by
      rw [List.pairwise_append]
      refine ⟨?_,?_,?_⟩
      · rw [List.pairwise_map]
        apply List.Pairwise.imp_of_mem _ (List.nodup_iff_pairwise_ne.mp hI)
        intro a b ha hb hne
        exact S.pair_unique a b (hIgood a ha).1 (hIgood b hb).1 hne
      · rw [List.pairwise_map]
        apply List.Pairwise.imp_of_mem _ (List.nodup_iff_pairwise_ne.mp hC)
        intro a b ha hb hne x y hxy hxa hya hxb hyb
        exact S.pair_unique a b (hgood a (hCL a ha)).1 (hgood b (hCL b hb)).1 hne x y hxy
          (List.mem_filter.mp hxa).1 (List.mem_filter.mp hya).1
          (List.mem_filter.mp hxb).1 (List.mem_filter.mp hyb).1
      · intro a ha b hbb
        obtain ⟨e,he,rfl⟩ := List.mem_map.mp ha
        obtain ⟨f,hf,rfl⟩ := List.mem_map.mp hbb
        have hne : e≠f := by
          intro h
          subst f
          have he' := (List.mem_filter.mp he).2
          have hf' := (List.mem_filter.mp hf).2
          simp [he'] at hf'
        intro x y hxy hxe hye hxf hyf
        exact S.pair_unique e f (hIgood e he).1 (hgood f (hCL f hf)).1 hne x y hxy hxe hye
          (List.mem_filter.mp hxf).1 (List.mem_filter.mp hyf).1
    have hsizeI : ∀ e, e ∈ IP → 3≤e.length := by
      intro e he
      obtain ⟨a,ha,rfl⟩ := List.mem_map.mp he
      exact S.size a (hIgood a ha).1
    have hsizeC : ∀ e, e ∈ CP → 2≤e.length := by
      intro e he
      obtain ⟨a,ha,rfl⟩ := List.mem_map.mp he
      exact S.inside_two a p (hgood a (hCL a ha)).1 (hCtrue a ha)
    have hbudget := weighted_pair_budget W1 IP CP hW1 hnProj hpair hsizeI hsizeC
    simp only [IP,CP,List.length_map] at hbudget
    -- Pass from integer resources to the exact ordered-field potential.
    let x := root W1.length
    let y := root W0.length
    let z := root n
    have hy : 2≤y := root_ge_two y W0.length (by omega) (hr _) (hb _)
    have hx : 1≤x := hr _
    have hz : y≤z := by
      apply Classical.byContradiction
      intro h
      have hlt : z<y := by grind
      have h := b2_strict z y (hr _) hlt
      have hh := OrderedRing.natCast_le_natCast_of_le (R := R) W0.length n (by omega)
      change b2 (root n)<b2 (root W0.length) at h
      rw [hb,hb] at h
      grind
    have hsum : b2 x+b2 y=b2 z := by
      dsimp [x,y,z]
      rw [hb,hb,hb,hwlen]
      exact (Semiring.natCast_add (α := R) W1.length W0.length).symm
    have hi0 : 0≤(NatCast.natCast I.length : R) := OrderedRing.natCast_nonneg
    have hc' : (NatCast.natCast C.length : R)≤b2 y := by
      change (NatCast.natCast C.length : R)≤b2 (root W0.length)
      rw [hb]
      exact OrderedRing.natCast_le_natCast_of_le (R := R) _ _ hc
    have hp : 3*(NatCast.natCast I.length : R)+(NatCast.natCast C.length : R)≤b2 (b2 x) := by
      have h := OrderedRing.natCast_le_natCast_of_le (R := R) _ _ hbudget
      simp only [Semiring.natCast_add (α := R),Semiring.natCast_mul (α := R)] at h
      change 3*(NatCast.natCast I.length : R)+(NatCast.natCast C.length : R)≤b2 (b2 (root W1.length))
      rw [hb]
      unfold b2
      grind
    have htotal := cut_budget y z x (NatCast.natCast I.length : R) (NatCast.natCast C.length : R) (NatCast.natCast O.length : R)
      hy hx hz hsum hi0 hi hc' ho hp
    have he1 := Semiring.natCast_add (α := R) (I.length+O.length) C.length
    have he2 := Semiring.natCast_add (α := R) I.length O.length
    calc
      (NatCast.natCast L.length : R) = NatCast.natCast (I.length+O.length+C.length) := congrArg (fun k : Nat => (NatCast.natCast k : R)) hLlen
      _ = NatCast.natCast (I.length+O.length)+NatCast.natCast C.length := he1
      _ = (NatCast.natCast I.length : R)+NatCast.natCast O.length+NatCast.natCast C.length := congrArg (fun k : R => k+NatCast.natCast C.length) he2
      _ ≤ b3 z := by grind

#print axioms witness_bound
#print axioms partition_length
#print axioms root_ge_two
#print axioms root_value_nonneg
#print axioms bound
end UnionHypergraph6
