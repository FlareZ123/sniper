import Std

namespace SagesClosure30

abbrev Color := Fin 3
abbrev Histogram := Color → Nat
variable {S V : Type}

def hist (inc : S → List V) (f : V → Color) (s : S) : Histogram :=
  fun c => ((inc s).map f).count c

def Shares (inc : S → List V) (s t : S) : Prop :=
  ∃ v, v ∈ inc s ∧ v ∈ inc t

def Valid (inc : S → List V) (f : V → Color) : Prop :=
  ∀ s t, s ≠ t → Shares inc s t → hist inc f s ≠ hist inc f t

def Covered (inc : S → List V) (P : S → Prop) (s : S) : Prop :=
  ∀ v ∈ inc s, ∃ t, P t ∧ v ∈ inc t

def Extra (inc : S → List V) (P : S → Prop) (s : S) : Prop :=
  Covered inc P s ∧ ¬ P s

theorem zero_iff (inc : S → List V) (f : V → Color) (s : S) (c : Color) :
    hist inc f s c = 0 ↔ ∀ v ∈ inc s, f v ≠ c := by
  unfold hist
  rw [List.count_eq_zero]
  constructor
  · intro hn v hv hc
    exact hn (List.mem_map.mpr ⟨v,hv,hc⟩)
  · intro hn hm
    obtain ⟨v,hv,hc⟩ := List.mem_map.mp hm
    exact hn v hv hc

-- A partial packing with the selected type already fixed. All newly
-- covered extras omit c, but are permanently forbidden from that type.
theorem extra_zero_not_selected (inc : S → List V) (f : V → Color)
    (P : S → Prop) (s : S) (c : Color) (t : Histogram)
    (hv : Valid inc f) (hn : inc s ≠ []) (ht : t c = 0)
    (hp : ∀ a, P a → hist inc f a = t)
    (he : Extra inc P s) : hist inc f s c = 0 ∧ hist inc f s ≠ t := by
  constructor
  · apply (zero_iff inc f s c).mpr
    intro v hvs
    obtain ⟨a,ha,hva⟩ := he.1 v hvs
    have hz : hist inc f a c = 0 := by rw [hp a ha, ht]
    exact (zero_iff inc f a c).mp hz v hva
  · intro hs
    obtain ⟨v,vs,h⟩ := List.exists_cons_of_ne_nil hn
    have hvs : v ∈ inc s := by rw [h]; simp
    obtain ⟨a,ha,hva⟩ := he.1 v hvs
    have hne : s ≠ a := by intro e; exact he.2 (e ▸ ha)
    exact hv s a hne ⟨v,hvs,hva⟩ (hs.trans (hp a ha).symm)

-- If the only zero types are t and q, the extras form a packing.
theorem two_zero_extra_packing (inc : S → List V) (f : V → Color)
    (P : S → Prop) (c : Color) (t q : Histogram)
    (hv : Valid inc f) (hn : ∀ s, inc s ≠ []) (ht : t c = 0)
    (hp : ∀ a, P a → hist inc f a = t)
    (hz : ∀ a, hist inc f a c = 0 → hist inc f a = t ∨ hist inc f a = q) :
    ∀ a b, Extra inc P a → Extra inc P b → a ≠ b → ¬ Shares inc a b := by
  intro a b ha hb hne hsh
  have h1 := extra_zero_not_selected inc f P a c t hv (hn a) ht hp ha
  have h2 := extra_zero_not_selected inc f P b c t hv (hn b) ht hp hb
  have hq1 := (hz a h1.1).resolve_left h1.2
  have hq2 := (hz b h2.1).resolve_left h2.2
  exact hv a b hne hsh (hq1.trans hq2.symm)

-- In general, extras admit a proper labeling by the remaining zero
-- histogram types, with no bound assumed on their number.
theorem extra_labeling (inc : S → List V) (f : V → Color)
    (P : S → Prop) (c : Color) (t : Histogram)
    (hv : Valid inc f) (hn : ∀ s, inc s ≠ []) (ht : t c = 0)
    (hp : ∀ a, P a → hist inc f a = t) :
    ∃ label : S → Histogram,
      (∀ a, Extra inc P a → label a c = 0 ∧ label a ≠ t) ∧
      (∀ a b, Extra inc P a → Extra inc P b → a ≠ b →
        Shares inc a b → label a ≠ label b) := by
  refine ⟨hist inc f, ?_, ?_⟩
  · intro a ha
    exact extra_zero_not_selected inc f P a c t hv (hn a) ht hp ha
  · intro a b _ _ hne hsh
    exact hv a b hne hsh

-- Monochromatic classes are induced regardless of zero palette size.
theorem monochromatic_induced (inc : S → List V) (f : V → Color)
    (P : S → Prop) (c : Color)
    (hv : Valid inc f) (hn : ∀ s, inc s ≠ [])
    (hl : ∃ n, ∀ s, (inc s).length = n)
    (hp : ∀ a, P a → ∀ v ∈ inc a, f v = c) :
    ∀ s, Covered inc P s → P s := by
  intro s hs
  by_cases he : P s
  · exact he
  · exfalso
    have hm : ∀ v ∈ inc s, f v = c := by
      intro v hvs
      obtain ⟨a,ha,hva⟩ := hs v hvs
      exact hp a ha v hva
    obtain ⟨v,vs,h⟩ := List.exists_cons_of_ne_nil (hn s)
    have hvs : v ∈ inc s := by rw [h]; simp
    obtain ⟨a,ha,hva⟩ := hs v hvs
    have hne : s ≠ a := by intro e; exact he (e ▸ ha)
    apply hv s a hne ⟨v,hvs,hva⟩
    funext b
    by_cases hb : b = c
    · subst b
      unfold hist
      have h1 : List.count c (List.map f (inc s)) = (inc s).length := by
        rw [← List.length_map (f := f) (as := inc s)]
        apply List.count_eq_length.mpr
        intro b hb
        obtain ⟨x,hx,hb⟩ := List.mem_map.mp hb
        exact (hm x hx).symm.trans hb
      have h2 : List.count c (List.map f (inc a)) = (inc a).length := by
        rw [← List.length_map (f := f) (as := inc a)]
        apply List.count_eq_length.mpr
        intro b hb
        obtain ⟨x,hx,hb⟩ := List.mem_map.mp hb
        exact (hp a ha x hx).symm.trans hb
      obtain ⟨n,hl⟩ := hl
      rw [h1,h2,hl s,hl a]
    · have h1 : hist inc f s b = 0 := (zero_iff inc f s b).mpr (by
        intro x hx hxb
        exact hb (hxb.symm.trans (hm x hx)))
      have h2 : hist inc f a b = 0 := (zero_iff inc f a b).mpr (by
        intro x hx hxb
        exact hb (hxb.symm.trans (hp a ha x hx)))
      rw [h1,h2]

-- The three counts sum to the list length, using only the three colors.
theorem count_three (xs : List Color) :
    xs.count 0 + xs.count 1 + xs.count 2 = xs.length := by
  induction xs with
  | nil => decide
  | cons x xs ih =>
    have hx : x = 0 ∨ x = 1 ∨ x = 2 := (by decide : ∀ x : Color, x = 0 ∨ x = 1 ∨ x = 2) x
    rcases hx with hx | hx | hx <;> subst x <;> simp [List.count_cons] <;> omega

theorem hist_sum (inc : S → List V) (f : V → Color) (s : S) :
    hist inc f s 0 + hist inc f s 1 + hist inc f s 2 = (inc s).length := by
  simpa [hist] using count_three ((inc s).map f)

theorem zero_hist_determined (inc : S → List V) (f : V → Color) (s : S)
    (t : Histogram) (hl : (inc s).length = 5) (hz : hist inc f s 2 = 0)
    (ht : t 2 = 0) (hts : t 0 + t 1 = 5) (hx : hist inc f s 1 = t 1) :
    hist inc f s = t := by
  have hs := hist_sum inc f s
  funext b
  have hb : b = 0 ∨ b = 1 ∨ b = 2 := (by decide : ∀ x : Color, x = 0 ∨ x = 1 ∨ x = 2) b
  rcases hb with hb | hb | hb <;> subst b <;> omega

-- Pure seats of different colors cannot share a view.
theorem opposite_pure_disjoint (inc : S → List V) (f : V → Color) (s t : S)
    (hs : hist inc f s 1 = 0) (hs2 : hist inc f s 2 = 0)
    (ht : hist inc f t 0 = 0) (ht2 : hist inc f t 2 = 0) :
    ¬ Shares inc s t := by
  rintro ⟨v,hvs,hvt⟩
  have h1 := (zero_iff inc f s 1).mp hs v hvs
  have h2 := (zero_iff inc f s 2).mp hs2 v hvs
  have h0 := (zero_iff inc f t 0).mp ht v hvt
  exact ((by decide : ∀ x : Color, x = 0 ∨ x = 1 ∨ x = 2) (f v)).elim h0 (fun h => h.elim h1 h2)

def mergeCount (inc : S → List V) (f : V → Color) (s : S) : Nat :=
  if hist inc f s 1 = 5 then 0 else hist inc f s 1

-- Relabel the omitted color as 2, the other colors as 0 and 1.
-- For a nonpure selected zero type, the extras need at most four
-- distinct labels: the five values 0..4, omitting t(1). The two
-- pure types have been merged into label 0.
theorem four_label_extras (inc : S → List V) (f : V → Color)
    (P : S → Prop) (t : Histogram) (hv : Valid inc f)
    (hl : ∀ s, (inc s).length = 5) (ht : t 2 = 0)
    (hts : t 0 + t 1 = 5) (hta : 0 < t 1 ∧ t 1 < 5)
    (hp : ∀ a, P a → hist inc f a = t) :
    (∀ s, Extra inc P s → mergeCount inc f s < 5 ∧ mergeCount inc f s ≠ t 1) ∧
    (∀ s u, Extra inc P s → Extra inc P u → s ≠ u → Shares inc s u →
      mergeCount inc f s ≠ mergeCount inc f u) := by
  have hne : ∀ s, inc s ≠ [] := by
    intro s h; have h' := hl s; rw [h] at h'; contradiction
  have hx : ∀ s, Extra inc P s → hist inc f s 2 = 0 ∧ hist inc f s ≠ t := by
    intro s hs
    exact extra_zero_not_selected inc f P s 2 t hv (hne s) ht hp hs
  constructor
  · intro s hs
    have h := hx s hs
    have hsum := hist_sum inc f s
    have hlen := hl s
    have hnot : hist inc f s 1 ≠ t 1 := fun he => h.2 (zero_hist_determined inc f s t hlen h.1 ht hts he)
    unfold mergeCount
    split <;> omega
  · intro s u hs hu hneq hshare heq
    have hzs := (hx s hs).1
    have hzu := (hx u hu).1
    have hsum := hist_sum inc f s
    have husum := hist_sum inc f u
    have hls := hl s
    have hlu := hl u
    have hcase : hist inc f s 1 = hist inc f u 1 ∨
        (hist inc f s 1 = 0 ∧ hist inc f u 1 = 5) ∨
        (hist inc f s 1 = 5 ∧ hist inc f u 1 = 0) := by
      unfold mergeCount at heq
      split at heq <;> split at heq <;> omega
    rcases hcase with hsame | hop | hop
    · apply hv s u hneq hshare
      exact zero_hist_determined inc f s (hist inc f u) hls hzs hzu (by omega) hsame
    · exact opposite_pure_disjoint inc f s u hop.1 hzs (by omega) hzu hshare
    · exact opposite_pure_disjoint inc f u s hop.2 hzu (by omega) hzs (by
        obtain ⟨v,hs,hu⟩ := hshare
        exact ⟨v,hu,hs⟩)

#print axioms extra_zero_not_selected
#print axioms two_zero_extra_packing
#print axioms extra_labeling
#print axioms monochromatic_induced
#print axioms four_label_extras
end SagesClosure30
