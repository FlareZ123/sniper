import OrderFour67

namespace SharpFour67
open Pattern67 Extremal67 OrderFour67

set_option maxHeartbeats 0
set_option maxRecDepth 10000

theorem trans_inj : ∀ a b, Function.Injective (transposition a b) := by unfold Function.Injective; decide
theorem trans_surj : ∀ a b, Function.Surjective (transposition a b) := by unfold Function.Surjective; decide
theorem swap23_bit3 : ∀ i : Fin 4, bit 3 (transposition 2 3 i) = bit 3 i := by decide

theorem profile_two {n : Nat} (adj : Graph (Fin n)) (d : Fin 4 → Fin n)
    (symm : ∀ u v, adj u v → adj v u) (irrefl : ∀ v, ¬ adj v v)
    (tri : ∀ u v w, adj u v → adj u w → adj v w → False)
    (dinj : Function.Injective d) (indep : Indep adj d) (dom : Dom adj d)
    (noColor : ¬ Colorable adj 4) (hn : n ≤ 22)
    (h1 : card adj d 1 = 1) (h2 : card adj d 2 = 1) :
    card adj d 3 = 1 ∧ card adj d 4 = 2 ∧ card adj d 8 = 2 := by
  obtain ⟨u,hu,uu⟩ := (unique_card_private adj d indep 0).mp h1
  obtain ⟨v,hv,uv⟩ := (unique_card_private adj d indep 1).mp h2
  have mul := two_unique_multiplicity adj d symm irrefl tri dinj indep dom noColor 0 1 (by decide) u v hu hv uu uv
  exact budget_two (card adj d) (by rwa [sum_card]) (card0 adj d dinj indep dom)
    (card_pos adj d symm tri dinj indep dom noColor) (mul 4 (by decide) (by decide) (by decide))
    (mul 8 (by decide) (by decide) (by decide)) (mul 12 (by decide) (by decide) (by decide))

theorem normalized_two_impossible {n : Nat} (adj : Graph (Fin n)) (d : Fin 4 → Fin n)
    (symm : ∀ u v, adj u v → adj v u) (irrefl : ∀ v, ¬ adj v v)
    (tri : ∀ u v w, adj u v → adj u w → adj v w → False)
    (dinj : Function.Injective d) (indep : Indep adj d) (dom : Dom adj d)
    (noColor : ¬ Colorable adj 4) (hn : n ≤ 22)
    (h1 : card adj d 1 = 1) (h2 : card adj d 2 = 1) : False := by
  obtain ⟨h3,h4,h8⟩ := profile_two adj d symm irrefl tri dinj indep dom noColor hn h1 h2
  obtain ⟨x,hx⟩ := card_one adj d 3 h3
  have hx3 := (hx x).mpr rfl
  have to2 := complete_to_two adj d symm irrefl tri dinj indep dom noColor h1 h2 h3 h4 x hx3
  let e := transposition 2 3
  let d' := d ∘ e
  obtain ⟨di',in',do',pr⟩ := relabel adj d dinj indep dom e (trans_inj 2 3) (trans_surj 2 3)
  change Function.Injective d' at di'
  change Indep adj d' at in'
  change Dom adj d' at do'
  change ∀ i v, Private adj d' i v ↔ Private adj d (e i) v at pr
  obtain ⟨u,hu,uu⟩ := (unique_card_private adj d indep 0).mp h1
  obtain ⟨v,hv,uv⟩ := (unique_card_private adj d indep 1).mp h2
  have e0 : e 0 = 0 := by decide
  have e1 : e 1 = 1 := by decide
  have e2 : e 2 = 3 := by decide
  have c1 : card adj d' 1 = 1 := (unique_card_private adj d' in' 0).mpr
    ⟨u,(pr 0 u).mpr (e0.symm ▸ hu),fun w hw => uu w (e0 ▸ (pr 0 w).mp hw)⟩
  have c2 : card adj d' 2 = 1 := (unique_card_private adj d' in' 1).mpr
    ⟨v,(pr 1 v).mpr (e1.symm ▸ hv),fun w hw => uv w (e1 ▸ (pr 1 w).mp hw)⟩
  obtain ⟨c3,c4,_⟩ := profile_two adj d' symm irrefl tri di' in' do' noColor hn c1 c2
  have hx' : mask adj d' x = 3 := by
    apply (mask_eq_iff adj d' x 3).mpr
    intro i
    change adj x (d (e i)) ↔ bit 3 i = true
    rw [←swap23_bit3 i]
    exact (mask_eq_iff adj d x 3).mp hx3 (e i)
  have to3 := complete_to_two adj d' symm irrefl tri di' in' do' noColor c1 c2 c3 c4 x hx'
  obtain ⟨w,z,hw,hz,h⟩ := pair_edge adj d symm tri indep dom noColor 2 3 (by decide)
  exact tri w z x h (symm _ _ (to2 w hw)) (symm _ _ (to3 z ((pr 2 z).mpr (e2.symm ▸ hz))))

theorem two_unique_impossible {n : Nat} (adj : Graph (Fin n)) (d : Fin 4 → Fin n)
    (symm : ∀ u v, adj u v → adj v u) (irrefl : ∀ v, ¬ adj v v)
    (tri : ∀ u v w, adj u v → adj u w → adj v w → False)
    (dinj : Function.Injective d) (indep : Indep adj d) (dom : Dom adj d)
    (noColor : ¬ Colorable adj 4) (hn : n ≤ 22)
    (i j : Fin 4) (hij : i ≠ j)
    (u v : Fin n) (hu : Private adj d i u) (hv : Private adj d j v)
    (uu : ∀ x, Private adj d i x → x=u) (uv : ∀ x, Private adj d j x → x=v) : False := by
  let e := permPair i j
  let d' := d ∘ e
  obtain ⟨di',in',do',pr⟩ := relabel adj d dinj indep dom e (permPair_inj i j) (permPair_surj i j)
  obtain ⟨e0,e1⟩ := permPair_spec i j hij
  change e 0 = i at e0
  change e 1 = j at e1
  change ∀ i v, Private adj d' i v ↔ Private adj d (e i) v at pr
  have c1 : card adj d' 1 = 1 := (unique_card_private adj d' in' 0).mpr
    ⟨u,(pr 0 u).mpr (e0.symm ▸ hu),fun w hw => uu w (e0 ▸ (pr 0 w).mp hw)⟩
  have c2 : card adj d' 2 = 1 := (unique_card_private adj d' in' 1).mpr
    ⟨v,(pr 1 v).mpr (e1.symm ▸ hv),fun w hw => uv w (e1 ▸ (pr 1 w).mp hw)⟩
  exact normalized_two_impossible adj d' symm irrefl tri di' in' do' noColor hn c1 c2

-- Counting with one unique private class and all other private classes doubled.
theorem fin16_cases : ∀ m : Fin 16, m=0 ∨ m=1 ∨ m=2 ∨ m=3 ∨ m=4 ∨ m=5 ∨ m=6 ∨ m=7 ∨
    m=8 ∨ m=9 ∨ m=10 ∨ m=11 ∨ m=12 ∨ m=13 ∨ m=14 ∨ m=15 := by decide

theorem budget_one (f : Fin 16 → Nat) (hs : sum16 f ≤ 22) (h0 : f 0 = 4)
    (hp : ∀ m, m ≠ 0 → 0 < f m) (h2 : 2 ≤ f 2) (h4 : 2 ≤ f 4) (h8 : 2 ≤ f 8) :
    ∀ m, f m = if m=0 then 4 else if m=2 ∨ m=4 ∨ m=8 then 2 else 1 := by
  have h1 := hp 1 (by decide)
  have h3 := hp 3 (by decide)
  have h5 := hp 5 (by decide)
  have h6 := hp 6 (by decide)
  have h7 := hp 7 (by decide)
  have h9 := hp 9 (by decide)
  have h10 := hp 10 (by decide)
  have h11 := hp 11 (by decide)
  have h12 := hp 12 (by decide)
  have h13 := hp 13 (by decide)
  have h14 := hp 14 (by decide)
  have h15 := hp 15 (by decide)
  unfold sum16 at hs
  intro m
  rcases fin16_cases m with h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h <;> subst m <;> simp <;> omega

-- Exchange reverses the unique private neighbor at the swapped anchor.
theorem swap_unique_self {V : Type} {k : Nat} (adj : Graph V) (d : Fin k → V)
    (symm : ∀ u v, adj u v → adj v u)
    (dinj : Function.Injective d) (indep : Indep adj d) (dom : Dom adj d)
    (i : Fin k) (u : V) (hu : Private adj d i u)
    (uniq : ∀ v, Private adj d i v → v=u) :
    Private adj (swapAnchor d i u) i (d i) ∧
      ∀ v, Private adj (swapAnchor d i u) i v → v=d i := by
  refine ⟨⟨?_,?_⟩,?_⟩
  · intro j h
    by_cases hj : j=i
    · subst j
      simp [swapAnchor] at h
      exact hu.1 i h.symm
    · simp [swapAnchor,hj] at h
      exact hj (dinj h)
  · intro j
    by_cases hj : j=i
    · subst j
      simp only [swapAnchor,iff_true]
      exact symm _ _ ((hu.2 i).mpr rfl)
    · simp only [swapAnchor,hj,iff_false]
      exact indep i j
  · intro v hv
    apply Classical.byContradiction
    intro hne
    have ho : Outside d v := by
      intro j hj
      by_cases he : j=i
      · exact hne (he ▸ hj.symm)
      · exact hv.1 j (by simpa [swapAnchor,he] using hj)
    have hp : Private adj d i v := by
      refine ⟨ho,?_⟩
      have only : ∀ j, adj v (d j) → j=i := by
        intro j h
        by_cases he : j=i
        · exact he
        · exact (hv.2 j).mp (by simpa [swapAnchor,he] using h)
      intro j
      constructor
      · exact only j
      · intro he
        obtain ⟨a,ha⟩ := dom v ho
        rwa [he,←only a ha]
    exact hv.1 i (by simp [swapAnchor,uniq v hp])

-- If all vertices private to j see the exchanged vertex u, and the old
-- two-anchor pattern {i,j} is unique, that vertex becomes uniquely private to j.
theorem swap_unique_other {V : Type} {k : Nat} (adj : Graph V) (d : Fin k → V)
    (symm : ∀ u v, adj u v → adj v u)
    (tri : ∀ u v w, adj u v → adj u w → adj v w → False)
    (indep : Indep adj d)
    (i j : Fin k) (hij : i ≠ j) (u x : V) (hu : Private adj d i u)
    (hx : Pattern adj d (fun a => a=i ∨ a=j) x)
    (ux : ∀ v, Pattern adj d (fun a => a=i ∨ a=j) v → v=x)
    (all : ∀ v, Private adj d j v → adj u v) :
    Private adj (swapAnchor d i u) j x ∧
      ∀ v, Private adj (swapAnchor d i u) j v → v=x := by
  have hxu : ¬ adj x u := fun h => tri x u (d i) h ((hx.2 i).mpr (Or.inl rfl)) ((hu.2 i).mpr rfl)
  have xne : u ≠ x := by
    intro h
    exact hij.symm ((hu.2 j).mp (h.symm ▸ ((hx.2 j).mpr (Or.inr rfl))))
  refine ⟨⟨?_,?_⟩,?_⟩
  · intro a h
    by_cases ha : a=i
    · exact xne (by simpa [swapAnchor,ha] using h)
    · exact hx.1 a (by simpa [swapAnchor,ha] using h)
  · intro a
    by_cases ha : a=i
    · subst a
      simpa [swapAnchor,hij] using hxu
    · simpa [swapAnchor,ha] using hx.2 a
  · intro v hv
    have ho : Outside d v := by
      intro a h
      by_cases ha : a=i
      · subst a
        have he : adj v (d j) := by simpa [swapAnchor,hij.symm] using (hv.2 j).mpr rfl
        exact indep i j (h.symm ▸ he)
      · exact hv.1 a (by simpa [swapAnchor,ha] using h)
    have hvu : ¬ adj v u := by
      have he := hv.2 i
      simp [swapAnchor,hij] at he
      exact he
    have hn : ∀ a, a ≠ i → (adj v (d a) ↔ a=j) := by
      intro a ha
      simpa [swapAnchor,ha] using hv.2 a
    have hi : adj v (d i) := by
      apply Classical.byContradiction
      intro hni
      have hp : Private adj d j v := ⟨ho,fun a => by
        by_cases ha : a=i
        · subst a; simp [hni,hij]
        · exact hn a ha⟩
      exact hvu (symm _ _ (all v hp))
    apply ux v
    refine ⟨ho,fun a => ?_⟩
    by_cases ha : a=i
    · subst a; simp [hi]
    · simpa [ha] using hn a ha

#print axioms normalized_two_impossible
#print axioms two_unique_impossible
#print axioms budget_one
#print axioms swap_unique_self
#print axioms swap_unique_other
end SharpFour67
