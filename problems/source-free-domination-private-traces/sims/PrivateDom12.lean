import Std

namespace PrivateDom12

variable {V : Type} [DecidableEq V]
variable (arc : V → V → Prop)

def Dom (s : List V) : Prop := ∀ v, v ∈ s ∨ ∃ u ∈ s, arc u v

def Minimum (s : List V) : Prop := s.Nodup ∧ Dom arc s ∧
  ∀ t : List V, t.Nodup → Dom arc t → s.length ≤ t.length

def Inner (s : List V) (v : V) : Prop := ∃ u ∈ s, arc u v

def Private (s : List V) (r : V) : Prop :=
  ∃ v, v ∉ s ∧ arc r v ∧ ∀ u ∈ s, arc u v → u = r

noncomputable def inners (s : List V) : List V := by
  classical exact s.filter (fun v => decide (Inner arc s v))

noncomputable def goods (s : List V) : List V := by
  classical exact s.filter (fun v => decide (Private arc s v))

noncomputable def bads (s : List V) : List V := by
  classical exact s.filter (fun v => !decide (Private arc s v))

theorem mem_inners {s : List V} {v : V} :
    v ∈ inners arc s ↔ v ∈ s ∧ Inner arc s v := by
  classical simp [inners]

theorem mem_goods {s : List V} {v : V} :
    v ∈ goods arc s ↔ v ∈ s ∧ Private arc s v := by
  classical simp [goods]

theorem mem_bads {s : List V} {v : V} :
    v ∈ bads arc s ↔ v ∈ s ∧ ¬ Private arc s v := by
  classical simp [bads]

theorem inner_nodup {s : List V} (hs : s.Nodup) : (inners arc s).Nodup := by
  classical exact hs.sublist List.filter_sublist

theorem bad_nodup {s : List V} (hs : s.Nodup) : (bads arc s).Nodup := by
  classical exact hs.sublist List.filter_sublist

theorem filter_partition {α : Type} (p : α → Bool) (l : List α) :
    (l.filter p).length + (l.filter (fun x => !p x)).length = l.length := by
  induction l with
  | nil => simp
  | cons x xs ih => cases h : p x <;> simp [h, ih] <;> omega

theorem goods_bads (s : List V) : (goods arc s).length + (bads arc s).length = s.length := by
  classical exact filter_partition (fun v => decide (Private arc s v)) s

-- No exterior vertex loses domination when a selected vertex has no private witness.
theorem bad_retains {s : List V} (hd : Dom arc s) {r : V}
    (hb : ¬ Private arc s r) {v : V} (hv : v ∉ s) :
    ∃ u ∈ s.erase r, arc u v := by
  classical
  by_cases h : ∃ u ∈ s.erase r, arc u v
  · exact h
  · obtain ⟨u, hu, huv⟩ := (hd v).resolve_left hv
    have hur : u = r := by
      by_cases e : u = r
      · exact e
      · exact False.elim (h ⟨u, (List.mem_erase_of_ne e).mpr hu, huv⟩)
    subst u
    exact False.elim (hb ⟨v, hv, huv, by
      intro w hw hwv
      by_cases e : w = r
      · exact e
      · exact False.elim (h ⟨w, (List.mem_erase_of_ne e).mpr hw, hwv⟩)⟩)

-- If a minimum-set member has an internal predecessor, it has an exterior private neighbor.
theorem bad_not_inner (loopless : ∀ v, ¬ arc v v) {s : List V}
    (hs : Minimum arc s) {r : V} (hr : r ∈ s) (hb : ¬ Private arc s r) :
    ¬ Inner arc s r := by
  rintro ⟨u, hu, hur⟩
  have hne : u ≠ r := fun e => loopless r (e ▸ hur)
  have hd : Dom arc (s.erase r) := by
    intro v
    by_cases hv : v ∈ s
    · by_cases e : v = r
      · subst v; exact Or.inr ⟨u, (List.mem_erase_of_ne hne).mpr hu, hur⟩
      · exact Or.inl ((List.mem_erase_of_ne e).mpr hv)
    · exact Or.inr (bad_retains arc hs.2.1 hb hv)
  have hl := hs.2.2 (s.erase r) (hs.1.erase r) hd
  have he := List.length_erase_of_mem hr
  have hp := List.length_pos_of_mem hr
  omega

theorem swap (loopless : ∀ v, ¬ arc v v) {s : List V}
    (hs : Minimum arc s) {r y : V} (hr : r ∈ s) (hb : ¬ Private arc s r)
    (hy : arc y r) : y ∉ s ∧ Minimum arc (y :: s.erase r) ∧ Inner arc (y :: s.erase r) y := by
  have hyout : y ∉ s := fun h => bad_not_inner arc loopless hs hr hb ⟨y,h,hy⟩
  have hyn : y ∉ s.erase r := fun h => hyout (List.mem_of_mem_erase h)
  have hnd : (y :: s.erase r).Nodup := List.nodup_cons.mpr ⟨hyn, hs.1.erase r⟩
  have hd : Dom arc (y :: s.erase r) := by
    intro v
    by_cases hv : v ∈ s
    · by_cases e : v = r
      · subst v; exact Or.inr ⟨y, List.mem_cons_self, hy⟩
      · exact Or.inl (List.mem_cons_of_mem _ ((List.mem_erase_of_ne e).mpr hv))
    · obtain ⟨u, hu, huv⟩ := bad_retains arc hs.2.1 hb hv
      exact Or.inr ⟨u, List.mem_cons_of_mem _ hu, huv⟩
  have he := List.length_erase_of_mem hr
  have hp := List.length_pos_of_mem hr
  have heq : (y :: s.erase r).length = s.length := by simp; omega
  refine ⟨hyout, ⟨hnd, hd, ?_⟩, ?_⟩
  · intro t htn htd; rw [heq]; exact hs.2.2 t htn htd
  · obtain ⟨u, hu, huy⟩ := bad_retains arc hs.2.1 hb hyout
    exact ⟨u, List.mem_cons_of_mem _ hu, huy⟩

-- A bad vertex in an internally maximal minimum set has a unique internal out-neighbor witness.
theorem unique_witness (loopless : ∀ v, ¬ arc v v)
    (sourcefree : ∀ v, ∃ y, arc y v) {s : List V}
    (hs : Minimum arc s)
    (hm : ∀ t, Minimum arc t → (inners arc t).length ≤ (inners arc s).length)
    {r : V} (hr : r ∈ s) (hb : ¬ Private arc s r) :
    ∃ v ∈ inners arc s, ∀ u ∈ s, arc u v ↔ u = r := by
  classical
  obtain ⟨y, hyr⟩ := sourcefree r
  obtain ⟨hyout, ht, hyinner⟩ := swap arc loopless hs hr hb hyr
  let t := y :: s.erase r
  have hn := bad_not_inner arc loopless hs hr hb
  by_cases h : ∃ v ∈ inners arc s, ∀ u ∈ s, arc u v ↔ u = r
  · exact h
  · have hretain : inners arc s ⊆ inners arc t := by
      intro v hv
      obtain ⟨hvs, ⟨u, hu, huv⟩⟩ := (mem_inners arc).mp hv
      have hvr : v ≠ r := by
        intro e; subst v; exact hn ⟨u, hu, huv⟩
      have hvt : v ∈ t := List.mem_cons_of_mem _ ((List.mem_erase_of_ne hvr).mpr hvs)
      have hex : ∃ w ∈ s.erase r, arc w v := by
        by_cases he : ∃ w ∈ s.erase r, arc w v
        · exact he
        · have hur : u = r := by
            by_cases e : u = r
            · exact e
            · exact False.elim (he ⟨u, (List.mem_erase_of_ne e).mpr hu, huv⟩)
          subst u
          apply False.elim (h ⟨v, hv, ?_⟩)
          intro w hw
          constructor
          · intro hwv
            by_cases e : w = r
            · exact e
            · exact False.elim (he ⟨w, (List.mem_erase_of_ne e).mpr hw, hwv⟩)
          · intro e; subst w; exact huv
      obtain ⟨w, hw, hwv⟩ := hex
      exact (mem_inners arc).mpr ⟨hvt, w, List.mem_cons_of_mem _ hw, hwv⟩
    have hyold : y ∉ inners arc s := fun hmem => hyout ((mem_inners arc).mp hmem).1
    have hynew : y ∈ inners arc t := (mem_inners arc).mpr ⟨List.mem_cons_self, hyinner⟩
    have hsub : y :: inners arc s ⊆ inners arc t := by
      intro v hv
      rcases List.mem_cons.mp hv with e | e
      · subst v; exact hynew
      · exact hretain e
    have hnd : (y :: inners arc s).Nodup := List.nodup_cons.mpr ⟨hyold, inner_nodup arc hs.1⟩
    have hl := hnd.length_le_of_subset hsub
    have hmax := hm t ht
    simp only [List.length_cons] at hl
    omega

theorem nodup_map_on {α β : Type} (l : List α) (f : α → β) (hn : l.Nodup)
    (hi : ∀ a ∈ l, ∀ b ∈ l, f a = f b → a = b) : (l.map f).Nodup := by
  induction l with
  | nil => simp
  | cons a l ih =>
    obtain ⟨ha, hl⟩ := List.nodup_cons.mp hn
    simp only [List.map_cons, List.nodup_cons]
    refine ⟨?_, ih hl (by intro x hx y hy; exact hi x (List.mem_cons_of_mem _ hx) y (List.mem_cons_of_mem _ hy))⟩
    intro hm
    obtain ⟨b, hb, hba⟩ := List.mem_map.mp hm
    have e := hi b (List.mem_cons_of_mem _ hb) a List.mem_cons_self hba
    exact ha (e ▸ hb)

theorem half_of_maximal (loopless : ∀ v, ¬ arc v v)
    (sourcefree : ∀ v, ∃ y, arc y v) {s : List V}
    (hs : Minimum arc s)
    (hm : ∀ t, Minimum arc t → (inners arc t).length ≤ (inners arc s).length) :
    s.length ≤ 2 * (goods arc s).length := by
  classical
  have hw (r : V) (hr : r ∈ bads arc s) : ∃ v ∈ inners arc s, ∀ u ∈ s, arc u v ↔ u = r :=
    unique_witness arc loopless sourcefree hs hm ((mem_bads arc).mp hr).1 ((mem_bads arc).mp hr).2
  let f (r : V) : V := if h : r ∈ bads arc s then Classical.choose (hw r h) else r
  have hf (r : V) (hr : r ∈ bads arc s) : f r ∈ inners arc s ∧ ∀ u ∈ s, arc u (f r) ↔ u = r := by
    simpa [f, hr] using Classical.choose_spec (hw r hr)
  have hi : ∀ r ∈ bads arc s, ∀ u ∈ bads arc s, f r = f u → r = u := by
    intro r hr u hu e
    have hrs := ((mem_bads arc).mp hr).1
    have har : arc r (f r) := ((hf r hr).2 r hrs).mpr rfl
    rw [e] at har
    exact ((hf u hu).2 r hrs).mp har
  have hn := nodup_map_on (bads arc s) f (bad_nodup arc hs.1) hi
  have hsub : (bads arc s).map f ⊆ inners arc s := by
    intro v hv
    obtain ⟨r, hr, e⟩ := List.mem_map.mp hv
    rw [← e]; exact (hf r hr).1
  have h1 := hn.length_le_of_subset hsub
  rw [List.length_map] at h1
  have h2 : (inners arc s).length ≤ (goods arc s).length := by
    apply (inner_nodup arc hs.1).length_le_of_subset
    intro v hv
    obtain ⟨hvs,hvi⟩ := (mem_inners arc).mp hv
    apply (mem_goods arc).mpr
    refine ⟨hvs, ?_⟩
    by_cases h : Private arc s v
    · exact h
    · exact False.elim (bad_not_inner arc loopless hs hvs h hvi)
  have he := goods_bads arc s
  omega

-- Finite bounded maximization for arbitrary predicates; no unproved finite-choice premise.
theorem bounded_max {α : Type} (P : α → Prop) (score : α → Nat) (B : Nat)
    (hb : ∀ x, P x → score x ≤ B) (hne : ∃ x, P x) :
    ∃ x, P x ∧ ∀ y, P y → score y ≤ score x := by
  classical
  induction B with
  | zero =>
    obtain ⟨x,hx⟩ := hne
    exact ⟨x,hx,by intro y hy; have h := hb y hy; omega⟩
  | succ b ih =>
    by_cases h : ∃ x, P x ∧ score x = b+1
    · obtain ⟨x,hx,he⟩ := h
      exact ⟨x,hx,by intro y hy; rw [he]; exact hb y hy⟩
    · apply ih (by intro x hx; have hle := hb x hx; have hne' : score x ≠ b+1 := fun e => h ⟨x,hx,e⟩; omega)

theorem exists_minimum (univ : List V) (hu : univ.Nodup) (hc : ∀ v, v ∈ univ) :
    ∃ s, Minimum arc s := by
  let P (s : List V) : Prop := s.Nodup ∧ Dom arc s
  have hne : ∃ s, P s := ⟨univ,hu,fun v => Or.inl (hc v)⟩
  obtain ⟨s,hs,hm⟩ := bounded_max P (fun t => univ.length-t.length) univ.length
    (by intro x _; omega) hne
  refine ⟨s,hs.1,hs.2,?_⟩
  intro t htn htd
  have hle := hm t ⟨htn,htd⟩
  have hsl := hs.1.length_le_of_subset (show s ⊆ univ from fun v _ => hc v)
  have htl := htn.length_le_of_subset (show t ⊆ univ from fun v _ => hc v)
  omega

-- Literal all-finite-source-free-digraph theorem, including the empty vertex type.
theorem exists_half_private (univ : List V) (hu : univ.Nodup) (hc : ∀ v, v ∈ univ)
    (loopless : ∀ v, ¬ arc v v) (sourcefree : ∀ v, ∃ y, arc y v) :
    ∃ s, Minimum arc s ∧ s.length ≤ 2*(goods arc s).length := by
  obtain ⟨s,hs,hm⟩ := bounded_max (Minimum arc) (fun s => (inners arc s).length) univ.length
    (by
      intro t ht
      have hle := (inner_nodup arc ht.1).length_le_of_subset (show inners arc t ⊆ univ from fun v _ => hc v)
      exact hle)
    (exists_minimum arc univ hu hc)
  exact ⟨s,hs,half_of_maximal arc loopless sourcefree hs hm⟩

#print axioms bad_retains
#print axioms bad_not_inner
#print axioms swap
#print axioms unique_witness
#print axioms half_of_maximal
#print axioms exists_minimum
#print axioms exists_half_private
end PrivateDom12
