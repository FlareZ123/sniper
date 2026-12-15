import Std

/-! Finite lemmas for marked actual components of a labelled hypergraph.
The probabilistic coupling and asymptotic pattern estimates are analytic. -/
namespace MarkedComponent130
variable {L V : Type}

def Occ (g : L → List V) (A : V → Prop) (T : List L) : Prop :=
  ∀ e ∈ T, ∀ v ∈ g e, A v

def Touch (g : L → List V) (e f : L) : Prop :=
  ∃ v, v ∈ g e ∧ v ∈ g f

def Meet (g : L → List V) (S T : List L) : Prop :=
  ∃ e ∈ S, ∃ f ∈ T, Touch g e f

def Ext (g : L → List V) (T : List L) (e : L) : Prop :=
  e ∉ T ∧ ∃ f ∈ T, Touch g e f

def Bad (g : L → List V) (labels : List L) (A : V → Prop) (T : List L) : Prop :=
  ∃ e ∈ labels, Ext g T e ∧ Occ g A (e :: T)

def Whole (g : L → List V) (labels : List L) (A : V → Prop) (T : List L) : Prop :=
  Occ g A T ∧ ¬ Bad g labels A T

inductive Conn (g : L → List V) : List L → Prop where
  | single (e : L) : Conn g [e]
  | add {T : List L} {e : L} : Conn g T → Ext g T e → Conn g (e :: T)

theorem touch_symm {g : L → List V} {e f : L} (h : Touch g e f) : Touch g f e := by
  obtain ⟨v, hv, hw⟩ := h
  exact ⟨v, hw, hv⟩

theorem meet_symm {g : L → List V} {S T : List L} (h : Meet g S T) : Meet g T S := by
  obtain ⟨e, he, f, hf, h⟩ := h
  exact ⟨f, hf, e, he, touch_symm h⟩

theorem occ_mono {g : L → List V} {A B : V → Prop} {S : List L}
    (hab : ∀ v, A v → B v) (ha : Occ g A S) : Occ g B S := by
  intro e he v hv
  exact hab v (ha e he v hv)

theorem bad_mono {g : L → List V} {A B : V → Prop} {labels S : List L}
    (hab : ∀ v, A v → B v) (ha : Bad g labels A S) : Bad g labels B S := by
  obtain ⟨e, he, hx, ho⟩ := ha
  exact ⟨e, he, hx, occ_mono hab ho⟩

-- A selected label adjacent to a whole component is already in it.
theorem whole_absorbs {g : L → List V} {labels T : List L} {A : V → Prop} {e : L}
    (hT : Whole g labels A T) (he : e ∈ labels) (ho : ∀ v ∈ g e, A v)
    (hm : ∃ f ∈ T, Touch g e f) : e ∈ T := by
  classical
  apply Classical.byContradiction
  intro hn
  apply hT.2
  refine ⟨e, he, ⟨hn, hm⟩, ?_⟩
  intro f hf v hv
  rcases List.mem_cons.mp hf with h | h
  · subst f; exact ho v hv
  · exact hT.1 f h v hv

-- A connected selected set touching a whole component is contained in it.
theorem connected_containment {g : L → List V} {labels S T : List L} {A : V → Prop}
    (hT : Whole g labels A T) (hc : Conn g S)
    (hl : ∀ e ∈ S, e ∈ labels) (ho : Occ g A S)
    (hm : Meet g S T) : ∀ e ∈ S, e ∈ T := by
  induction hc with
  | single e =>
    have he : e ∈ T := by
      apply whole_absorbs hT (hl e (by simp)) (ho e (by simp))
      obtain ⟨f, hf, z, hz, ht⟩ := hm
      have h : f = e := by simpa using hf
      subst f
      exact ⟨z, hz, ht⟩
    intro f hf
    have h : f = e := by simpa using hf
    simpa [h] using he
  | @add S e hc hx ih =>
    have hls : ∀ f ∈ S, f ∈ labels := fun f hf => hl f (List.mem_cons_of_mem _ hf)
    have hos : Occ g A S := fun f hf => ho f (List.mem_cons_of_mem _ hf)
    have hl_e := hl e (by simp)
    have ho_e := ho e (by simp)
    have hms : Meet g S T := by
      obtain ⟨f, hf, z, hz, ht⟩ := hm
      rcases List.mem_cons.mp hf with h | h
      · subst f
        have he : e ∈ T := whole_absorbs hT hl_e ho_e ⟨z, hz, ht⟩
        obtain ⟨w, hw, htw⟩ := hx.2
        exact ⟨w, hw, e, he, touch_symm htw⟩
      · exact ⟨f, h, z, hz, ht⟩
    have hsub := ih hls hos hms
    obtain ⟨w, hw, htw⟩ := hx.2
    have he : e ∈ T := whole_absorbs hT hl_e ho_e ⟨w, hsub w hw, htw⟩
    intro f hf
    rcases List.mem_cons.mp hf with h | h
    · simpa [h] using he
    · exact hsub f h

-- This handles overlapping actual components directly, including nested
-- candidate sets with different cardinalities (not a proper extension).
theorem overlapping_whole_equal {g : L → List V} {labels S T : List L} {A : V → Prop}
    (hS : Whole g labels A S) (hT : Whole g labels A T)
    (hs : Conn g S) (ht : Conn g T)
    (hls : ∀ e ∈ S, e ∈ labels) (hlt : ∀ e ∈ T, e ∈ labels)
    (hm : Meet g S T) : ∀ e, e ∈ S ↔ e ∈ T := by
  intro e
  exact ⟨connected_containment hT hs hls hS.1 hm e,
    connected_containment hS ht hlt hT.1 (meet_symm hm) e⟩

-- For any nested configurations, newly bad means some single-label
-- extension has newly occurred; no restriction to a one-site toggle.
theorem nested_bad_witness {g : L → List V} {labels S : List L} {A B : V → Prop}
    (hc : Conn g S) (hn : S.Nodup) (hb : Bad g labels B S)
    (ha : ¬ Bad g labels A S) :
    ∃ e ∈ labels, Ext g S e ∧ (e :: S).Nodup ∧ Conn g (e :: S) ∧
      Occ g B (e :: S) ∧ ¬ Occ g A (e :: S) := by
  obtain ⟨e, he, hx, ho⟩ := hb
  exact ⟨e, he, hx, List.nodup_cons.mpr ⟨hx.1, hn⟩, Conn.add hc hx, ho,
    fun old => ha ⟨e, he, hx, old⟩⟩

-- A change after forcing all sites of T requires the changed occupied
-- set to meet T.  This is the exact witness for connected Palm charges.
def ForceSet (g : L → List V) (A : V → Prop) (T : List L) : V → Prop :=
  fun v => A v ∨ ∃ e ∈ T, v ∈ g e

theorem force_change_meets {g : L → List V} {S T : List L} {A : V → Prop}
    (hb : Occ g (ForceSet g A T) S) (ha : ¬ Occ g A S) : Meet g S T := by
  classical
  apply Classical.byContradiction
  intro hn
  apply ha
  intro e he v hv
  rcases hb e he v hv with h | ⟨f, hf, hw⟩
  · exact h
  · exact False.elim (hn ⟨e, he, f, hf, v, hv, hw⟩)

-- Denominator-cancelled finite probability identity.  Here x=P(I),
-- f=P(F), b=P(F and not N), c=P(I and F and not N), j=P(I and F and N).
-- Independence gives j+c=x*f and d+b=f.  The unnormalized loss is <=c.
theorem denominator_cancel (x f b c j d : Rat) (hx : 0 ≤ x) (hb : 0 ≤ b)
    (h1 : j + c = x * f) (h2 : d + b = f) : x * d - j ≤ c := by
  have hxb := Rat.mul_nonneg hx hb
  rw [← h2, Rat.mul_add] at h1
  grind

#print axioms overlapping_whole_equal
#print axioms nested_bad_witness
#print axioms force_change_meets
#print axioms denominator_cancel
end MarkedComponent130
