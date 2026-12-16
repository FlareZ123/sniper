import ColorPattern67

namespace Extremal67
open Pattern67

-- Reindex any nonempty finite subset as an initial segment, with no cardinality axiom.
theorem reindex_subset {k : Nat} (p : Fin k → Prop) (hne : ∃ i, p i) :
    ∃ (m : Nat) (e : Fin k → Fin k), 0 < m ∧ m ≤ k ∧
      Function.Injective e ∧ Function.Surjective e ∧ ∀ i, p (e i) ↔ i.val < m := by
  classical
  let l := List.finRange k
  let b := l.filter (fun i => decide (p i))
  let c := l.filter (fun i => !decide (p i))
  let s := b ++ c
  have perm : s.Perm l := List.filter_append_perm (fun i => decide (p i)) l
  have hlen : s.length = k := perm.length_eq.trans List.length_finRange
  have hn : s.Nodup := perm.nodup_iff.mpr (List.nodup_finRange k)
  have hb : 0 < b.length := by
    obtain ⟨i,hi⟩ := hne
    apply List.length_pos_of_mem (a := i)
    exact List.mem_filter.mpr ⟨List.mem_finRange i, decide_eq_true hi⟩
  have hbc : b.length ≤ k := by
    have hl : s.length = b.length + c.length := List.length_append
    omega
  let e : Fin k → Fin k := fun i => s[i.val]'(by rw [hlen]; exact i.isLt)
  refine ⟨b.length,e,hb,hbc,?_,?_,?_⟩
  · intro i j h
    apply Fin.ext
    exact hn.getElem_inj.mp h
  · intro j
    have hj : j ∈ s := perm.mem_iff.mpr (List.mem_finRange j)
    obtain ⟨i,hi,he⟩ := List.mem_iff_getElem.mp hj
    exact ⟨⟨i,by omega⟩,he⟩
  · intro i
    by_cases h : i.val < b.length
    · have he : e i = b[i.val] := List.getElem_append_left h
      have hp : p (e i) := by
        rw [he]
        exact of_decide_eq_true (List.getElem_filter h)
      exact ⟨fun _ => h,fun _ => hp⟩
    · have hn' : b.length ≤ i.val := by omega
      have hi' : i.val - b.length < c.length := by
        have hi := i.isLt
        have hl : s.length = b.length + c.length := List.length_append
        omega
      have he : e i = c[i.val-b.length] := List.getElem_append_right hn'
      have hp : ¬ p (e i) := by
        rw [he]
        intro hp
        have hbad : (!decide (p c[i.val-b.length])) = true := List.getElem_filter hi'
        simp [hp] at hbad
      exact ⟨fun hp' => False.elim (hp hp'),fun hi => False.elim (h hi)⟩

def Pattern {V : Type} {k : Nat} (adj : Graph V) (d : Fin k → V)
    (p : Fin k → Prop) (v : V) : Prop := Outside d v ∧ ∀ i, adj v (d i) ↔ p i

def Private {V : Type} {k : Nat} (adj : Graph V) (d : Fin k → V)
    (i : Fin k) (v : V) : Prop := Pattern adj d (fun j => j = i) v

def Dom {V : Type} {k : Nat} (adj : Graph V) (d : Fin k → V) : Prop :=
  ∀ v, Outside d v → ∃ i, adj v (d i)

def Indep {V : Type} {k : Nat} (adj : Graph V) (d : Fin k → V) : Prop :=
  ∀ i j, ¬ adj (d i) (d j)

theorem all_patterns {V : Type} {k : Nat} (adj : Graph V) (d : Fin k → V)
    (symm : ∀ u v, adj u v → adj v u)
    (tri : ∀ u v w, adj u v → adj u w → adj v w → False)
    (dinj : Function.Injective d) (indep : Indep adj d) (dom : Dom adj d)
    (noColor : ¬ Colorable adj k) (p : Fin k → Prop) (hne : ∃ i, p i) :
    ∃ v, Pattern adj d p v := by
  classical
  obtain ⟨m,e,hm,hmk,ei,es,ep⟩ := reindex_subset p hne
  let d' : Fin k → V := d ∘ e
  have outside : ∀ v, Outside d' v ↔ Outside d v := by
    intro v
    constructor
    · intro h i
      obtain ⟨j,hj⟩ := es i
      have h' := h j
      change d (e j) ≠ v at h'
      rwa [hj] at h'
    · intro h j
      exact h (e j)
  apply Classical.byContradiction
  intro h
  apply noColor
  apply independent_missing_prefix hm hmk adj d' symm tri
  · intro i j hij
    exact ei (dinj hij)
  · intro i j
    exact indep (e i) (e j)
  · intro v hv
    obtain ⟨i,hi⟩ := dom v ((outside v).mp hv)
    obtain ⟨j,hj⟩ := es i
    exact ⟨j,by change adj v (d (e j)); rwa [hj]⟩
  · intro v hv hex
    apply h
    refine ⟨v,(outside v).mp hv,?_⟩
    intro i
    obtain ⟨j,hj⟩ := es i
    have h' := (hex j).trans (ep j).symm
    change (adj v (d (e j)) ↔ p (e j)) at h'
    rwa [hj] at h'

-- If the supported induced subgraph on any nonempty subset were colorable
-- in that subset's size, the whole graph would be colorable in k colors.
theorem support_extension {V : Type} {k m : Nat} (adj : Graph V) (d : Fin k → V)
    (symm : ∀ u v, adj u v → adj v u)
    (tri : ∀ u v w, adj u v → adj u w → adj v w → False)
    (indep : Indep adj d) (hm : 0 < m) (hmk : m ≤ k)
    (e : Fin k → Fin k) (es : Function.Surjective e)
    (p : Fin k → Prop) (ep : ∀ i, p (e i) ↔ i.val < m)
    (g : V → Fin m)
    (gproper : ∀ u v,
      ((∃ i, p i ∧ d i = u) ∨ (Outside d u ∧ ∀ i, adj u (d i) → p i)) →
      ((∃ i, p i ∧ d i = v) ∨ (Outside d v ∧ ∀ i, adj v (d i) → p i)) →
      adj u v → g u ≠ g v) : Colorable adj k := by
  let d' : Fin k → V := d ∘ e
  have sm : ∀ v, Small adj d' m v →
      ((∃ i, p i ∧ d i = v) ∨ (Outside d v ∧ ∀ i, adj v (d i) → p i)) := by
    intro v h
    rcases h with ⟨i,hi,he⟩ | ⟨ho,hh⟩
    · exact Or.inl ⟨e i,(ep i).mpr hi,he⟩
    · apply Or.inr
      constructor
      · intro i
        obtain ⟨j,hj⟩ := es i
        have h' := ho j
        change d (e j) ≠ v at h'
        rwa [hj] at h'
      · intro i hi
        obtain ⟨j,hj⟩ := es i
        have he : adj v (d' j) := by change adj v (d (e j)); rwa [hj]
        have h' := (ep j).mpr (hh j he)
        rwa [hj] at h'
  exact hereditary_extension hm hmk adj d' symm tri (fun i j => indep (e i) (e j)) g
    (fun u v hu hv h => gproper u v (sm u hu) (sm v hv) h)

-- Unique private neighbor permits a dominating-set exchange.
def swapAnchor {V : Type} {k : Nat} (d : Fin k → V) (i : Fin k) (u : V) : Fin k → V :=
  fun j => if j = i then u else d j

theorem swap_properties {V : Type} {k : Nat} (adj : Graph V) (d : Fin k → V)
    (symm : ∀ u v, adj u v → adj v u) (irrefl : ∀ v, ¬ adj v v)
    (dinj : Function.Injective d) (indep : Indep adj d) (dom : Dom adj d)
    (i : Fin k) (u : V) (hu : Private adj d i u)
    (uniq : ∀ v, Private adj d i v → v = u) :
    Function.Injective (swapAnchor d i u) ∧ Indep adj (swapAnchor d i u) ∧ Dom adj (swapAnchor d i u) := by
  classical
  let d' := swapAnchor d i u
  refine ⟨?_,?_,?_⟩
  · intro a b hab
    change d' a = d' b at hab
    by_cases ha : a = i <;> by_cases hb : b = i
    · exact ha.trans hb.symm
    · simp [d',swapAnchor,ha,hb] at hab
      exact False.elim (hu.1 b hab.symm)
    · simp [d',swapAnchor,ha,hb] at hab
      exact False.elim (hu.1 a hab)
    · simp [d',swapAnchor,ha,hb] at hab
      exact dinj hab
  · intro a b hab
    change adj (d' a) (d' b) at hab
    by_cases ha : a = i <;> by_cases hb : b = i
    · simp [d',swapAnchor,ha,hb] at hab
      exact irrefl u hab
    · simp [d',swapAnchor,ha,hb] at hab
      exact hb ((hu.2 b).mp hab)
    · simp [d',swapAnchor,ha,hb] at hab
      exact ha ((hu.2 a).mp (symm _ _ hab))
    · simp [d',swapAnchor,ha,hb] at hab
      exact indep a b hab
  · intro v hv
    have hnu : u ≠ v := by have h := hv i; simpa [d',swapAnchor] using h
    by_cases hold : ∃ j, d j = v
    · obtain ⟨j,hj⟩ := hold
      have he : j = i := by
        apply Classical.byContradiction
        intro h
        apply hv j
        simpa [d',swapAnchor,h] using hj
      subst j
      exact ⟨i,by simpa [d',swapAnchor,hj] using symm _ _ ((hu.2 i).mpr rfl)⟩
    · have ho : Outside d v := fun j hj => hold ⟨j,hj⟩
      have hsome : ∃ j, j ≠ i ∧ adj v (d j) := by
        apply Classical.byContradiction
        intro hn
        apply hnu
        symm
        apply uniq v
        refine ⟨ho,?_⟩
        intro j
        constructor
        · intro hj
          apply Classical.byContradiction
          intro hne
          exact hn ⟨j,hne,hj⟩
        · intro hj
          obtain ⟨a,ha⟩ := dom v ho
          have he : a = i := by
            apply Classical.byContradiction
            intro hne
            exact hn ⟨a,hne,ha⟩
          rwa [hj,←he]
      obtain ⟨j,hj,haj⟩ := hsome
      exact ⟨j,by simpa [d',swapAnchor,hj] using haj⟩

-- The exchange forces adjacency to every nonempty pattern avoiding i.
theorem unique_private_neighbors {V : Type} {k : Nat} (adj : Graph V) (d : Fin k → V)
    (symm : ∀ u v, adj u v → adj v u) (irrefl : ∀ v, ¬ adj v v)
    (tri : ∀ u v w, adj u v → adj u w → adj v w → False)
    (dinj : Function.Injective d) (indep : Indep adj d) (dom : Dom adj d)
    (noColor : ¬ Colorable adj k)
    (i : Fin k) (u : V) (hu : Private adj d i u)
    (uniq : ∀ v, Private adj d i v → v = u)
    (p : Fin k → Prop) (hne : ∃ j, p j) (hpi : ¬ p i) :
    ∃ v, Pattern adj d p v ∧ adj u v := by
  classical
  obtain ⟨di',ind',dom'⟩ := swap_properties adj d symm irrefl dinj indep dom i u hu uniq
  let d' := swapAnchor d i u
  obtain ⟨v,hv⟩ := all_patterns adj d' symm tri di' ind' dom' noColor
    (fun j => j = i ∨ p j) ⟨i,Or.inl rfl⟩
  have huv : adj u v := by
    have h := (hv.2 i).mpr (Or.inl rfl)
    have he : d' i = u := by simp [d',swapAnchor]
    rw [he] at h
    exact symm _ _ h
  have hvdi : ¬ adj v (d i) := fun h => tri u v (d i) huv ((hu.2 i).mpr rfl) h
  have ho : Outside d v := by
    intro j hj
    by_cases he : j = i
    · obtain ⟨a,ha⟩ := hne
      have hne' : a ≠ i := fun h => hpi (h ▸ ha)
      have hadj := (hv.2 a).mpr (Or.inr ha)
      have he' : d' a = d a := by simp [d',swapAnchor,hne']
      rw [he'] at hadj
      exact indep j a (hj.symm ▸ hadj)
    · apply hv.1 j
      simpa [d',swapAnchor,he] using hj
  refine ⟨v,⟨ho,?_⟩,huv⟩
  intro j
  by_cases hj : j = i
  · subst j
    exact ⟨fun h => False.elim (hvdi h),fun h => False.elim (hpi h)⟩
  · have h := hv.2 j
    have hd : d' j = d j := by simp [d',swapAnchor,hj]
    rw [hd] at h
    simpa [hj] using h

-- Any two distinct private-neighbor classes must have a joining edge.
theorem pair_edge {V : Type} {k : Nat} (adj : Graph V) (d : Fin k → V)
    (symm : ∀ u v, adj u v → adj v u)
    (tri : ∀ u v w, adj u v → adj u w → adj v w → False)
    (indep : Indep adj d) (dom : Dom adj d) (noColor : ¬ Colorable adj k)
    (i j : Fin k) (hij : i ≠ j) :
    ∃ u v, Private adj d i u ∧ Private adj d j v ∧ adj u v := by
  classical
  apply Classical.byContradiction
  intro hn
  let valid := fun v c =>
    ((∃ a, d a = v) ∧ c = i) ∨ (Private adj d i v ∧ c = j) ∨
    (Outside d v ∧ adj v (d c) ∧ c ≠ i ∧ (c = j → ∀ a, adj v (d a) → a = i ∨ a = j))
  have ex : ∀ v, ∃ c, valid v c := by
    intro v
    by_cases h : ∃ a, d a = v
    · exact ⟨i,Or.inl ⟨h,rfl⟩⟩
    · have ho : Outside d v := fun a ha => h ⟨a,ha⟩
      by_cases hp : Private adj d i v
      · exact ⟨j,Or.inr (Or.inl ⟨hp,rfl⟩)⟩
      · by_cases hx : ∃ a, a ≠ i ∧ a ≠ j ∧ adj v (d a)
        · obtain ⟨a,hai,haj,ha⟩ := hx
          exact ⟨a,Or.inr (Or.inr ⟨ho,ha,hai,fun he => False.elim (haj he)⟩)⟩
        · have hj : adj v (d j) := by
            apply Classical.byContradiction
            intro hnj
            apply hp
            refine ⟨ho,?_⟩
            have hall : ∀ a, adj v (d a) → a = i := by
              intro a ha
              by_cases hai : a = i
              · exact hai
              · by_cases haj : a = j
                · exact False.elim (hnj (haj ▸ ha))
                · exact False.elim (hx ⟨a,hai,haj,ha⟩)
            intro a
            constructor
            · exact hall a
            · intro hai
              obtain ⟨b,hb⟩ := dom v ho
              have hbi := hall b hb
              rw [hai,←hbi]
              exact hb
          exact ⟨j,Or.inr (Or.inr ⟨ho,hj,Ne.symm hij,fun _ a ha => by
            by_cases hai : a = i
            · exact Or.inl hai
            · by_cases haj : a = j
              · exact Or.inr haj
              · exact False.elim (hx ⟨a,hai,haj,ha⟩)⟩)⟩
  let f : V → Fin k := fun v => Classical.choose (ex v)
  have hf : ∀ v, valid v (f v) := fun v => Classical.choose_spec (ex v)
  have cross : ∀ u v, Private adj d i u → Outside d v → adj u v → adj v (d j) →
      (∀ a, adj v (d a) → a = i ∨ a = j) → False := by
    intro u v hu hv huv hvj hh
    apply hn
    refine ⟨u,v,hu,⟨hv,?_⟩,huv⟩
    intro a
    constructor
    · intro ha
      rcases hh a ha with hai | haj
      · exact False.elim (tri u v (d i) huv ((hu.2 i).mpr rfl) (hai ▸ ha))
      · exact haj
    · intro haj
      exact haj.symm ▸ hvj
  apply noColor
  refine ⟨f,?_⟩
  intro u v huv heq
  rcases hf u with ⟨⟨a,ha⟩,hcu⟩ | ⟨hpu,hcu⟩ | ⟨hou,hau,hui,huj⟩
  · rcases hf v with ⟨⟨b,hb⟩,_⟩ | ⟨_,hcv⟩ | ⟨_,_,hvi,_⟩
    · exact indep a b (ha.symm ▸ hb.symm ▸ huv)
    · exact hij (hcu.symm.trans (heq.trans hcv))
    · exact hvi (heq.symm.trans hcu)
  · rcases hf v with ⟨_,hcv⟩ | ⟨hpv,_⟩ | ⟨hov,hav,_,hvj⟩
    · exact hij (hcv.symm.trans (heq.symm.trans hcu))
    · exact tri u v (d i) huv ((hpu.2 i).mpr rfl) ((hpv.2 i).mpr rfl)
    · have hj : f v = j := heq.symm.trans hcu
      exact cross u v hpu hov huv (hj ▸ hav) (hvj hj)
  · rcases hf v with ⟨_,hcv⟩ | ⟨hpv,hcv⟩ | ⟨_,hav,_,_⟩
    · exact hui (heq.trans hcv)
    · have hj : f u = j := heq.trans hcv
      exact cross v u hpv hou (symm _ _ huv) (hj ▸ hau) (huj hj)
    · exact tri u v (d (f u)) huv hau (heq.symm ▸ hav)

-- A finite injection gives a duplicate-free list of its image.
theorem ofFn_nodup {V : Type} {k : Nat} (f : Fin k → V) (inj : Function.Injective f) :
    (List.ofFn f).Nodup := by
  rw [List.nodup_iff_pairwise_ne,List.pairwise_iff_getElem]
  intro i j hi hj hij h
  simp only [List.getElem_ofFn] at h
  have he := congrArg Fin.val (inj h)
  change i = j at he
  omega

-- Bits below k distinguish numbers in [0,2^k).
theorem mask_inj {k : Nat} {a b : Fin (2^k)}
    (h : ∀ i : Fin k, a.val.testBit i.val = b.val.testBit i.val) : a = b := by
  apply Fin.ext
  apply Nat.eq_of_testBit_eq
  intro i
  by_cases hi : i < k
  · exact h ⟨i,hi⟩
  · have hp : 2^k ≤ 2^i := Nat.pow_le_pow_right (by decide) (by omega)
    rw [Nat.testBit_lt_two_pow (Nat.lt_of_lt_of_le a.isLt hp),
        Nat.testBit_lt_two_pow (Nat.lt_of_lt_of_le b.isLt hp)]

theorem mask_nonempty {k : Nat} (a : Fin (2^k)) (ha : a.val ≠ 0) :
    ∃ i : Fin k, a.val.testBit i.val = true := by
  classical
  apply Classical.byContradiction
  intro hn
  apply ha
  have h : a = (⟨0,Nat.pow_pos (by decide)⟩ : Fin (2^k)) := by
    apply mask_inj
    intro i
    have hb : a.val.testBit i.val = false := by
      cases he : a.val.testBit i.val
      · rfl
      · exact False.elim (hn ⟨i,he⟩)
    simpa using hb
  exact congrArg Fin.val h

-- Full exponential counting bound for the actual finite graph, not an abstract
-- pattern count assumption.
theorem all_pattern_order {n k : Nat} (adj : Graph (Fin n)) (d : Fin k → Fin n)
    (symm : ∀ u v, adj u v → adj v u)
    (tri : ∀ u v w, adj u v → adj u w → adj v w → False)
    (dinj : Function.Injective d) (indep : Indep adj d) (dom : Dom adj d)
    (noColor : ¬ Colorable adj k) : k + (2^k-1) ≤ n := by
  classical
  let m : Fin (2^k-1) → Fin (2^k) := fun i => ⟨i.val+1,by have := i.isLt; omega⟩
  have hr : ∀ i : Fin (2^k-1), ∃ v, Pattern adj d (fun j => (m i).val.testBit j.val = true) v := by
    intro i
    exact all_patterns adj d symm tri dinj indep dom noColor _ (mask_nonempty (m i) (by simp [m]))
  let r := fun i => Classical.choose (hr i)
  have rr : ∀ i, Pattern adj d (fun j => (m i).val.testBit j.val = true) (r i) := fun i => Classical.choose_spec (hr i)
  have ri : Function.Injective r := by
    intro i j he
    have h : m i = m j := by
      apply mask_inj
      intro a
      have hb := ((rr i).2 a).symm.trans (he.symm ▸ (rr j).2 a)
      cases h1 : (m i).val.testBit a.val <;> cases h2 : (m j).val.testBit a.val <;> simp_all
    apply Fin.ext
    have he' := congrArg Fin.val h
    simp [m] at he'
    exact he'
  let l := List.ofFn d ++ List.ofFn r
  have nd : l.Nodup := by
    apply List.nodup_append.mpr
    refine ⟨ofFn_nodup d dinj,ofFn_nodup r ri,?_⟩
    intro a ha b hb he
    obtain ⟨i,hi⟩ := List.mem_ofFn.mp ha
    obtain ⟨j,hj⟩ := List.mem_ofFn.mp hb
    exact (rr j).1 i (hi.trans (he.trans hj.symm))
  have hsub : l ⊆ List.finRange n := fun a _ => List.mem_finRange a
  have hh := nd.length_le_of_subset hsub
  simpa [l] using hh

#print axioms reindex_subset
#print axioms all_patterns
#print axioms support_extension
#print axioms swap_properties
#print axioms unique_private_neighbors
#print axioms pair_edge
#print axioms all_pattern_order
end Extremal67
