import Std
set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false

/- A literal incidence-list certificate for a chromatic robust palette.
   Vertices are Nat; a nonroot list gives exactly one parent edge per entry.
   The extra edges are arbitrary and get the background label. -/
namespace ChromaticPalette41
inductive Label where
  | bg | first | second | bank (r c : Nat)
  deriving DecidableEq, Repr

structure Edge where
  u : Nat
  v : Nat
  label : Label
  deriving DecidableEq, Repr

structure Cert where
  root : Nat
  a : Nat
  b : Nat
  nodes : List Nat
  parent : Nat → Nat
  res : Nat → Nat
  col : Nat → Nat
  nodup : nodes.Nodup
  rootNot : root ∉ nodes
  aMem : a ∈ nodes
  bMem : b ∈ nodes
  ab : a ≠ b
  pa : parent a = root
  pb : parent b = root
  resLt : ∀ v, res v < 3
  step : ∀ w ∈ nodes, res w = (res (parent w) + 1) % 3

def Cert.label (T : Cert) (w : Nat) : Label :=
  if w = T.a then .first else if w = T.b then .second else .bank (T.res w) (T.col w)

def Cert.edge (T : Cert) (w : Nat) : Edge := ⟨T.parent w, w, T.label w⟩

def Cert.edges (T : Cert) (extra : List (Nat × Nat)) : List Edge :=
  T.nodes.map T.edge ++ extra.map (fun p => ⟨p.1, p.2, .bg⟩)

def count (es : List Edge) (v : Nat) (k : Label) : Nat :=
  es.countP (fun e => decide ((e.u = v ∨ e.v = v) ∧ e.label = k))

def Ordinary (T : Cert) (v : Nat) : Prop := v ∈ T.nodes ∧ v ≠ T.a ∧ v ≠ T.b

def Sep (es : List Edge) (u v : Nat) : Prop :=
  ∃ k : Label, (count es u k = 1 ∧ count es v k = 0) ∨
    (count es u k = 0 ∧ count es v k = 1)

theorem sep_symm {es u v} : Sep es u v → Sep es v u := by
  rintro ⟨k, h | h⟩
  · exact ⟨k, Or.inr ⟨h.2, h.1⟩⟩
  · exact ⟨k, Or.inl ⟨h.2, h.1⟩⟩

theorem count_mark (T : Cert) (extra : List (Nat × Nat)) (v : Nat) (k : Label)
    (hk : k ≠ .bg) :
    count (T.edges extra) v k = T.nodes.countP
      (fun w => decide ((T.parent w = v ∨ w = v) ∧ T.label w = k)) := by
  unfold count Cert.edges
  rw [List.countP_append, List.countP_map, List.countP_map]
  have hz : extra.countP (fun p => decide ((p.1 = v ∨ p.2 = v) ∧ Label.bg = k)) = 0 := by
    apply List.countP_eq_zero.mpr
    intro p hp
    simp [Ne.symm hk]
  change _ + extra.countP (fun p => decide ((p.1 = v ∨ p.2 = v) ∧ Label.bg = k)) = _
  rw [hz, Nat.add_zero]
  rfl

theorem count_one_of_unique (xs : List Nat) (nd : xs.Nodup) (a : Nat) (ha : a ∈ xs)
    (p : Nat → Bool) (hp : ∀ w ∈ xs, p w = true ↔ w = a) : xs.countP p = 1 := by
  have h : xs.countP p = xs.count a := by
    rw [List.count_eq_countP]
    apply List.countP_congr
    intro w hw
    simpa using hp w hw
  rw [h, nd.count]
  simp [ha]

theorem first_count (T : Cert) (extra : List (Nat × Nat)) (v : Nat) :
    count (T.edges extra) v .first = if v = T.root ∨ v = T.a then 1 else 0 := by
  rw [count_mark T extra v .first (by decide)]
  split <;> rename_i h
  · apply count_one_of_unique T.nodes T.nodup T.a T.aMem
    intro w hw
    simp only [decide_eq_true_eq]
    by_cases hwa : w = T.a
    · subst w
      simp [Cert.label, T.pa]
      exact h.elim (fun h => Or.inl h.symm) (fun h => Or.inr h.symm)
    · by_cases hwb : w = T.b <;> simp [Cert.label, hwa, hwb, T.ab, Ne.symm T.ab]
  · apply List.countP_eq_zero.mpr
    intro w hw
    simp only [decide_eq_true_eq]
    by_cases hwa : w = T.a
    · subst w
      simp [Cert.label, T.pa]
      exact ⟨fun h1 => h (Or.inl h1.symm), fun h2 => h (Or.inr h2.symm)⟩
    · by_cases hwb : w = T.b <;> simp [Cert.label, hwa, hwb, T.ab, Ne.symm T.ab]

theorem second_count (T : Cert) (extra : List (Nat × Nat)) (v : Nat) :
    count (T.edges extra) v .second = if v = T.root ∨ v = T.b then 1 else 0 := by
  rw [count_mark T extra v .second (by decide)]
  split <;> rename_i h
  · apply count_one_of_unique T.nodes T.nodup T.b T.bMem
    intro w hw
    simp only [decide_eq_true_eq]
    by_cases hwb : w = T.b
    · subst w
      simp [Cert.label, T.pb, Ne.symm T.ab]
      exact h.elim (fun h => Or.inl h.symm) (fun h => Or.inr h.symm)
    · by_cases hwa : w = T.a <;> simp [Cert.label, hwa, hwb, T.ab, Ne.symm T.ab]
  · apply List.countP_eq_zero.mpr
    intro w hw
    simp only [decide_eq_true_eq]
    by_cases hwb : w = T.b
    · subst w
      simp [Cert.label, T.pb, Ne.symm T.ab]
      exact ⟨fun h1 => h (Or.inl h1.symm), fun h2 => h (Or.inr h2.symm)⟩
    · by_cases hwa : w = T.a <;> simp [Cert.label, hwa, hwb, T.ab, Ne.symm T.ab]

theorem next_ne_self {r : Nat} (hr : r < 3) : (r+1)%3 ≠ r := by omega

theorem bank_own (T : Cert) (extra : List (Nat × Nat)) (v : Nat) (hv : Ordinary T v) :
    count (T.edges extra) v (.bank (T.res v) (T.col v)) = 1 := by
  rw [count_mark T extra v _ (by simp)]
  apply count_one_of_unique T.nodes T.nodup v hv.1
  intro w hw
  simp only [decide_eq_true_eq]
  constructor
  · rintro ⟨hi, hl⟩
    rcases hi with hp | he
    · have hstep := T.step w hw
      rw [hp] at hstep
      have hn : T.res w ≠ T.res v := by rw [hstep]; exact next_ne_self (T.resLt v)
      by_cases hwa : w = T.a <;> by_cases hwb : w = T.b <;>
        simp [Cert.label, hwa, hwb, hn, T.ab, Ne.symm T.ab] at hl
    · exact he
  · intro he
    subst w
    simp [Cert.label, hv.2.1, hv.2.2]

theorem bank_absent (T : Cert) (extra : List (Nat × Nat)) (v r c : Nat)
    (hown : r ≠ T.res v ∨ c ≠ T.col v)
    (hchild : r ≠ (T.res v + 1) % 3) :
    count (T.edges extra) v (.bank r c) = 0 := by
  rw [count_mark T extra v _ (by simp)]
  apply List.countP_eq_zero.mpr
  intro w hw
  simp only [decide_eq_true_eq]
  rintro ⟨hi, hl⟩
  have heq : T.res w = r ∧ T.col w = c := by
    by_cases hwa : w = T.a <;> by_cases hwb : w = T.b <;>
      simp [Cert.label, hwa, hwb, T.ab, Ne.symm T.ab] at hl
    exact hl
  rcases hi with hp | he
  · have hs := T.step w hw
    rw [hp, heq.1] at hs
    exact hchild hs
  · subst w
    rcases hown with h | h
    · exact h heq.1.symm
    · exact h heq.2.symm

theorem ordinary_sep (T : Cert) (extra : List (Nat × Nat)) (u v : Nat)
    (hu : Ordinary T u) (hv : Ordinary T v)
    (h : T.res u ≠ T.res v ∨ T.col u ≠ T.col v) : Sep (T.edges extra) u v := by
  by_cases hn : T.res u = (T.res v+1)%3
  · have hne : T.res v ≠ T.res u := by
      intro he
      have hh := next_ne_self (T.resLt v)
      omega
    have hc : T.res v ≠ (T.res u+1)%3 := by
      have h1 := T.resLt u
      have h2 := T.resLt v
      omega
    exact ⟨.bank (T.res v) (T.col v), Or.inr
      ⟨bank_absent T extra u _ _ (Or.inl hne) hc, bank_own T extra v hv⟩⟩
  · exact ⟨.bank (T.res u) (T.col u), Or.inl
      ⟨bank_own T extra u hu, bank_absent T extra v _ _ h hn⟩⟩

theorem special_sep (T : Cert) (extra : List (Nat × Nat)) (u v : Nat)
    (hu : u = T.root ∨ u = T.a ∨ u = T.b) (hne : u ≠ v) : Sep (T.edges extra) u v := by
  have har : T.a ≠ T.root := fun h => T.rootNot (h ▸ T.aMem)
  have hbr : T.b ≠ T.root := fun h => T.rootNot (h ▸ T.bMem)
  rw [show Sep (T.edges extra) u v = (∃ k : Label,
    (count (T.edges extra) u k = 1 ∧ count (T.edges extra) v k = 0) ∨
    (count (T.edges extra) u k = 0 ∧ count (T.edges extra) v k = 1)) from rfl]
  rcases hu with hu | hu | hu
  · subst u
    by_cases hva : v = T.a
    · subst v
      refine ⟨.second, Or.inl ⟨?_, ?_⟩⟩ <;> simp [second_count, har, T.ab]
    · refine ⟨.first, Or.inl ⟨?_, ?_⟩⟩ <;> simp [first_count, hva, Ne.symm hne]
  · subst u
    by_cases hvr : v = T.root
    · subst v
      refine ⟨.second, Or.inr ⟨?_, ?_⟩⟩ <;> simp [second_count, har, T.ab]
    · refine ⟨.first, Or.inl ⟨?_, ?_⟩⟩ <;> simp [first_count, hvr, Ne.symm hne]
  · subst u
    by_cases hvr : v = T.root
    · subst v
      refine ⟨.first, Or.inr ⟨?_, ?_⟩⟩ <;> simp [first_count, hbr, Ne.symm T.ab]
    · refine ⟨.second, Or.inl ⟨?_, ?_⟩⟩ <;> simp [second_count, hvr, Ne.symm hne]

/-- Stronger than graph-edge separation: every pair of different ordinary
    (residue,color) types, and every pair involving a special vertex. -/
theorem any_pair (T : Cert) (extra : List (Nat × Nat)) (u v : Nat)
    (hu : u = T.root ∨ u ∈ T.nodes) (hv : v = T.root ∨ v ∈ T.nodes)
    (hne : u ≠ v) (hc : T.res u ≠ T.res v ∨ T.col u ≠ T.col v) : Sep (T.edges extra) u v := by
  by_cases hsu : u = T.root ∨ u = T.a ∨ u = T.b
  · exact special_sep T extra u v hsu hne
  by_cases hsv : v = T.root ∨ v = T.a ∨ v = T.b
  · exact sep_symm (special_sep T extra v u hsv (Ne.symm hne))
  have hou : Ordinary T u := by
    unfold Ordinary
    simp only [not_or] at hsu
    exact ⟨hu.resolve_left hsu.1, hsu.2.1, hsu.2.2⟩
  have hov : Ordinary T v := by
    unfold Ordinary
    simp only [not_or] at hsv
    exact ⟨hv.resolve_left hsv.1, hsv.2.1, hsv.2.2⟩
  exact ordinary_sep T extra u v hou hov hc

/-- Actual list-of-edges certificate, including arbitrary background edges. -/
theorem literal_graph (T : Cert) (extra : List (Nat × Nat))
    (ht : ∀ w ∈ T.nodes, T.parent w = T.root ∨ T.parent w ∈ T.nodes)
    (he : ∀ e ∈ extra, (e.1 = T.root ∨ e.1 ∈ T.nodes) ∧
      (e.2 = T.root ∨ e.2 ∈ T.nodes) ∧ e.1 ≠ e.2 ∧
      (T.res e.1 ≠ T.res e.2 ∨ T.col e.1 ≠ T.col e.2)) :
    ∀ e ∈ T.edges extra, Sep (T.edges extra) e.u e.v := by
  intro e hm
  simp only [Cert.edges, List.mem_append, List.mem_map] at hm
  rcases hm with ⟨w, hw, rfl⟩ | ⟨p, hp, rfl⟩
  · have hstep := T.step w hw
    have hne : T.res (T.parent w) ≠ T.res w := by
      rw [hstep]; exact Ne.symm (next_ne_self (T.resLt (T.parent w)))
    have hpn : T.parent w ≠ w := fun h => hne (congrArg T.res h)
    exact any_pair T extra _ _ (ht w hw) (Or.inr hw) hpn (Or.inl hne)
  · obtain ⟨h1,h2,h3,h4⟩ := he p hp
    exact any_pair T extra _ _ h1 h2 h3 h4

/-- The palette is literally a list of 3q+3 permitted labels. -/
def palette (q : Nat) : List Label :=
  [.bg, .first, .second] ++ (List.range q).map (.bank 0) ++
    (List.range q).map (.bank 1) ++ (List.range q).map (.bank 2)

theorem palette_length (q : Nat) : (palette q).length = 3*q+3 := by
  simp [palette]
  omega

theorem labels_mem (T : Cert) (extra : List (Nat × Nat)) (q : Nat)
    (hc : ∀ w ∈ T.nodes, T.col w < q) :
    ∀ e ∈ T.edges extra, e.label ∈ palette q := by
  intro e hm
  simp only [Cert.edges, List.mem_append, List.mem_map] at hm
  rcases hm with ⟨w, hw, rfl⟩ | ⟨p, hp, rfl⟩
  · unfold Cert.edge Cert.label
    dsimp
    split <;> rename_i ha
    · simp [palette]
    split <;> rename_i hb
    · simp [palette]
    have hr := T.resLt w
    have hq := hc w hw
    have hcases : T.res w = 0 ∨ T.res w = 1 ∨ T.res w = 2 := by omega
    rcases hcases with h | h | h <;> simp [palette, h, hq]
  · simp [palette]

/-- The same finite palette labels every actual edge and separates every edge.
    No division/modular search or compiler-trusted finite decision is used. -/
theorem finite_literal_palette (T : Cert) (extra : List (Nat × Nat)) (q : Nat)
    (hc : ∀ w ∈ T.nodes, T.col w < q)
    (ht : ∀ w ∈ T.nodes, T.parent w = T.root ∨ T.parent w ∈ T.nodes)
    (he : ∀ e ∈ extra, (e.1 = T.root ∨ e.1 ∈ T.nodes) ∧
      (e.2 = T.root ∨ e.2 ∈ T.nodes) ∧ e.1 ≠ e.2 ∧
      (T.res e.1 ≠ T.res e.2 ∨ T.col e.1 ≠ T.col e.2)) :
    (palette q).length = 3*q+3 ∧
    (∀ e ∈ T.edges extra, e.label ∈ palette q ∧ Sep (T.edges extra) e.u e.v) := by
  refine ⟨palette_length q, ?_⟩
  intro e hm
  exact ⟨labels_mem T extra q hc e hm, literal_graph T extra ht he e hm⟩

#print axioms count_mark
#print axioms bank_own
#print axioms bank_absent
#print axioms ordinary_sep
#print axioms special_sep
#print axioms any_pair
#print axioms literal_graph
#print axioms finite_literal_palette
end ChromaticPalette41
