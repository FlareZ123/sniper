import Lean
import Std

namespace UnionPairPack6
set_option maxHeartbeats 4000000

-- All ordered pairs of distinct positions, avoiding division in cardinal bounds.
def opairs {V : Type} : List V → List (V × V)
  | [] => []
  | a::l => l.map (fun x => (a,x)) ++ l.map (fun x => (x,a)) ++ opairs l

theorem opairs_length {V : Type} (l : List V) : (opairs l).length+l.length=l.length*l.length := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    simp only [opairs, List.length_append, List.length_map, List.length_cons]
    grind

theorem opairs_mem {V : Type} (l : List V) (hn : l.Nodup) (x y : V) :
    (x,y) ∈ opairs l ↔ x ∈ l ∧ y ∈ l ∧ x ≠ y := by
  induction l with
  | nil => simp [opairs]
  | cons a l ih =>
    obtain ⟨ha, hl⟩ := List.nodup_cons.mp hn
    simp only [opairs, List.mem_append, List.mem_map, Prod.mk.injEq, List.mem_cons, ih hl]
    constructor
    · intro h
      rcases h with (⟨b,hb,hax,hby⟩ | ⟨b,hb,hbx,hay⟩) | ⟨hx,hy,hxy⟩
      · subst x; subst y
        exact ⟨Or.inl rfl, Or.inr hb, fun e => ha (e.symm ▸ hb)⟩
      · subst x; subst y
        exact ⟨Or.inr hb, Or.inl rfl, fun e => ha (e ▸ hb)⟩
      · exact ⟨Or.inr hx,Or.inr hy,hxy⟩
    · intro ⟨hx,hy,hne⟩
      rcases hx with rfl | hx <;> rcases hy with he | hy
      · exact False.elim (hne he.symm)
      · exact Or.inl (Or.inl ⟨y,hy,rfl,rfl⟩)
      · subst y
        exact Or.inl (Or.inr ⟨x,hx,rfl,rfl⟩)
      · exact Or.inr ⟨hx,hy,hne⟩

theorem opairs_nodup {V : Type} (l : List V) (hn : l.Nodup) : (opairs l).Nodup := by
  induction l with
  | nil => simp [opairs]
  | cons a l ih =>
    obtain ⟨ha, hl⟩ := List.nodup_cons.mp hn
    have hl1 : (l.map (fun x => (a,x))).Nodup := by
      apply List.nodup_iff_pairwise_ne.mpr
      rw [List.pairwise_map]
      apply List.Pairwise.imp (l := l) (R := fun x y => x ≠ y) _ (List.nodup_iff_pairwise_ne.mp hl)
      intro x y h e
      exact h (congrArg Prod.snd e)
    have hl2 : (l.map (fun x => (x,a))).Nodup := by
      apply List.nodup_iff_pairwise_ne.mpr
      rw [List.pairwise_map]
      apply List.Pairwise.imp (l := l) (R := fun x y => x ≠ y) _ (List.nodup_iff_pairwise_ne.mp hl)
      intro x y h e
      exact h (congrArg Prod.fst e)
    rw [opairs, List.nodup_append, List.nodup_append]
    refine ⟨⟨hl1,hl2,?_⟩,ih hl,?_⟩
    · intro x hx y hy he
      obtain ⟨u,hu,heu⟩ := List.mem_map.mp hx
      obtain ⟨v,hv,hev⟩ := List.mem_map.mp hy
      have e : (a,u)=(v,a) := heu.trans (he.trans hev.symm)
      have hav : a = v := congrArg Prod.fst e
      exact ha (hav.symm ▸ hv)
    · intro x hx y hy he
      rcases List.mem_append.mp hx with hx | hx
      · obtain ⟨u,hu,heu⟩ := List.mem_map.mp hx
        subst x; subst y
        exact ha ((opairs_mem l hl a u).mp hy).1
      · obtain ⟨u,hu,heu⟩ := List.mem_map.mp hx
        subst x; subst y
        exact ha ((opairs_mem l hl u a).mp hy).2.1

-- A pair of different vertices cannot occur in two edges.
def PairDisjoint {V : Type} (e f : List V) : Prop :=
  ∀ x y, x ≠ y → x ∈ e → y ∈ e → x ∈ f → y ∈ f → False

theorem pack_nodup {V : Type} (E : List (List V))
    (hn : ∀ e, e ∈ E → e.Nodup) (hp : E.Pairwise PairDisjoint) :
    (E.flatMap opairs).Nodup := by
  rw [List.nodup_iff_pairwise_ne, List.pairwise_flatMap]
  refine ⟨?_,?_⟩
  · intro e he
    exact List.nodup_iff_pairwise_ne.mp (opairs_nodup e (hn e he))
  · apply List.Pairwise.imp_of_mem _ hp
    intro e f he hf h x hx y hy heq
    subst y
    have hxe := (opairs_mem e (hn e he) x.1 x.2).mp hx
    have hxf := (opairs_mem f (hn f hf) x.1 x.2).mp hy
    exact h x.1 x.2 hxe.2.2 hxe.1 hxe.2.1 hxf.1 hxf.2.1

theorem pack_subset {V : Type} (W : List V) (E : List (List V))
    (hW : W.Nodup) (hn : ∀ e, e ∈ E → e.Nodup ∧ e ⊆ W) :
    E.flatMap opairs ⊆ opairs W := by
  intro x hx
  obtain ⟨e,he,hxe⟩ := List.mem_flatMap.mp hx
  have h := (opairs_mem e (hn e he).1 x.1 x.2).mp hxe
  exact (opairs_mem W hW x.1 x.2).mpr ⟨(hn e he).2 h.1,(hn e he).2 h.2.1,h.2.2⟩

theorem pack_le {V : Type} (W : List V) (E : List (List V))
    (hW : W.Nodup) (hn : ∀ e, e ∈ E → e.Nodup ∧ e ⊆ W)
    (hp : E.Pairwise PairDisjoint) :
    (E.flatMap opairs).length+W.length ≤ W.length*W.length := by
  have h := (pack_nodup E (fun e he => (hn e he).1) hp).length_le_of_subset (pack_subset W E hW hn)
  have he := opairs_length W
  omega

theorem min_resource {V : Type} (k : Nat) (E : List (List V))
    (hk : ∀ e, e ∈ E → k ≤ (opairs e).length) :
    k*E.length ≤ (E.flatMap opairs).length := by
  induction E with
  | nil => simp
  | cons e E ih =>
    have h1 := hk e List.mem_cons_self
    have h2 := ih (fun f hf => hk f (List.mem_cons_of_mem _ hf))
    simp only [List.flatMap_cons, List.length_append, List.length_cons]
    rw [Nat.mul_add, Nat.mul_one]
    omega

theorem pairs_at_least_six {V : Type} (e : List V) (h : 3 ≤ e.length) :
    6 ≤ (opairs e).length := by
  have h1 := opairs_length e
  have h2 : e.length*e.length ≥ 3*e.length := Nat.mul_le_mul_right _ h
  omega

theorem pairs_at_least_two {V : Type} (e : List V) (h : 2 ≤ e.length) :
    2 ≤ (opairs e).length := by
  have h1 := opairs_length e
  have h2 : e.length*e.length ≥ 2*e.length := Nat.mul_le_mul_right _ h
  omega

-- The exact shared resource count used in the sharp binomial bound.
-- I contains the inside edges (at least three vertices in the cut),
-- C contains the crossing edges restricted to the cut (at least two).
theorem weighted_pair_budget {V : Type} (W : List V) (I C : List (List V))
    (hW : W.Nodup) (hn : ∀ e, e ∈ I++C → e.Nodup ∧ e ⊆ W)
    (hp : (I++C).Pairwise PairDisjoint)
    (hI : ∀ e, e ∈ I → 3 ≤ e.length)
    (hC : ∀ e, e ∈ C → 2 ≤ e.length) :
    6*I.length+2*C.length+W.length ≤ W.length*W.length := by
  have h1 := min_resource 6 I (fun e he => pairs_at_least_six e (hI e he))
  have h2 := min_resource 2 C (fun e he => pairs_at_least_two e (hC e he))
  have hp := pack_le W (I++C) hW hn hp
  rw [List.flatMap_append,List.length_append] at hp
  omega

#print axioms opairs_length
#print axioms opairs_mem
#print axioms opairs_nodup
#print axioms pack_le
#print axioms weighted_pair_budget
end UnionPairPack6
