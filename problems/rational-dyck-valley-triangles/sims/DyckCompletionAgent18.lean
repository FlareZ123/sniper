import DyckGridAgent18

/-! Independent all-size formalization of maximum facet cardinality and
canonical completion of strict lattice chains. The endpoint-inclusive gaps
are literal, not a surrogate model of the statistic. -/
namespace DyckGridAgent18

def gap (p q : Point) : Nat := min (q.1-p.1) (q.2-p.2)

def mass : Point → List Point → Point → Nat
  | p, [], q => gap p q
  | p, a::as, q => gap p a + mass a as q

def complete : Point → List Point → Point → List Point
  | p, [], q => diag p (gap p q - 1)
  | p, a::as, q => diag p (gap p a - 1) ++ a :: complete a as q

theorem gap_pos (p q : Point) (h : Strict p q) : 0 < gap p q := by
  unfold Strict at h
  unfold gap
  omega

theorem chain_split (p a q : Point) (pre post : List Point) :
    Chain p (pre ++ a :: post) q ↔ Chain p pre a ∧ Chain a post q := by
  induction pre generalizing p with
  | nil => rfl
  | cons b bs ih =>
    change (Strict p b ∧ Chain b (bs ++ a :: post) q) ↔
      (Strict p b ∧ Chain b bs a) ∧ Chain a post q
    rw [ih]
    exact and_assoc.symm

theorem sublist_split {α : Type} (a : α) (as l : List α)
    (h : (a::as).Sublist l) : ∃ pre post, l = pre ++ a :: post ∧ as.Sublist post := by
  induction l with
  | nil => have hh := h.length_le; simp at hh
  | cons b bs ih =>
    rcases List.sublist_cons_iff.mp h with hskip | ⟨r, hr, hkeep⟩
    · rcases ih hskip with ⟨pre, post, h1, h2⟩
      exact ⟨b::pre, post, by simp [h1], h2⟩
    · cases hr
      exact ⟨[],bs,rfl,hkeep⟩

theorem complete_sublist (p q : Point) (l : List Point) : l.Sublist (complete p l q) := by
  induction l generalizing p with
  | nil => exact List.nil_sublist _
  | cons a as ih =>
    change (a::as).Sublist (diag p (gap p a - 1) ++ a :: complete a as q)
    exact (List.nil_sublist _).append ((ih a).cons₂ a)

theorem complete_chain (p q : Point) (l : List Point) (h : Chain p l q) :
    Chain p (complete p l q) q := by
  induction l generalizing p with
  | nil =>
    change Chain p (diag p (gap p q - 1)) q
    have hp := gap_pos p q h
    have hh : Strict p q := h
    unfold Strict at hh
    apply diag_chain <;> unfold gap at * <;> omega
  | cons a as ih =>
    have hp := gap_pos p a h.1
    have hh := h.1
    unfold Strict at hh
    have hfirst : Chain p (diag p (gap p a - 1)) a := by
      apply diag_chain <;> unfold gap at * <;> omega
    change Chain p (diag p (gap p a - 1) ++ a :: complete a as q) q
    exact (chain_split p a q _ _).mpr ⟨hfirst, ih a h.2⟩

theorem complete_mass (p q : Point) (l : List Point) (h : Chain p l q) :
    (complete p l q).length + 1 = mass p l q := by
  induction l generalizing p with
  | nil =>
    change (diag p (gap p q - 1)).length + 1 = gap p q
    rw [diag_length]
    have hh := gap_pos p q h
    omega
  | cons a as ih =>
    have hp := gap_pos p a h.1
    have ht := ih a h.2
    simp only [complete, mass, List.length_append, List.length_cons, diag_length]
    omega

theorem complete_above {A B : Nat} (hs : A ≤ B) (p q : Point) (l : List Point)
    (hp : Above B A p) (ha : ∀ a ∈ l, Above B A a) :
    ∀ a ∈ complete p l q, Above B A a := by
  induction l generalizing p with
  | nil => exact diag_above hs p hp _
  | cons a as ih =>
    intro b hb
    simp only [complete, List.mem_append, List.mem_cons] at hb
    rcases hb with hb | rfl | hb
    · exact diag_above hs p hp _ b hb
    · exact ha b (by simp)
    · exact ih a (ha a (by simp)) (fun b hb => ha b (by simp [hb])) b hb

theorem superchain_bound (p q : Point) (l L : List Point)
    (hs : l.Sublist L) (h : Chain p L q) : L.length + 1 ≤ mass p l q := by
  induction l generalizing p L with
  | nil =>
    have hu := chain_upper p q L h
    change L.length + 1 ≤ gap p q
    unfold gap
    omega
  | cons a as ih =>
    rcases sublist_split a as L hs with ⟨pre,post,rfl,ht⟩
    have hc := (chain_split p a q pre post).mp h
    have hu := chain_upper p a pre hc.1
    have hpre : pre.length + 1 ≤ gap p a := by unfold gap; omega
    have hpost := ih a post ht hc.2
    simp only [mass, List.length_append, List.length_cons]
    omega

/-- The actual largest containing facet cardinality, witnessed by a chain.
For a rational board, every inserted point is above the line. -/
theorem maximum_extension {A B : Nat} (hs : A ≤ B) (p q : Point) (l : List Point)
    (hp : Above B A p) (h : Chain p l q) (ha : ∀ a ∈ l, Above B A a) :
    l.Sublist (complete p l q) ∧
    Chain p (complete p l q) q ∧
    (∀ a ∈ complete p l q, Above B A a) ∧
    (complete p l q).length + 1 = mass p l q ∧
    (∀ L, l.Sublist L → Chain p L q → L.length ≤ (complete p l q).length) := by
  refine ⟨complete_sublist p q l, complete_chain p q l h, complete_above hs p q l hp ha,
    complete_mass p q l h, ?_⟩
  intro L hsub hchain
  have hu := superchain_bound p q l L hsub hchain
  have he := complete_mass p q l h
  omega

def UnitGaps : Point → List Point → Point → Prop
  | p, [], q => gap p q = 1
  | p, a::as, q => gap p a = 1 ∧ UnitGaps a as q

theorem unit_iff_mass (p q : Point) (l : List Point) (h : Chain p l q) :
    UnitGaps p l q ↔ mass p l q = l.length + 1 := by
  induction l generalizing p with
  | nil => rfl
  | cons a as ih =>
    have hg := gap_pos p a h.1
    have hm := superchain_bound a q as as (List.Sublist.refl _) h.2
    change (gap p a = 1 ∧ UnitGaps a as q) ↔
      gap p a + mass a as q = (a::as).length + 1
    rw [ih a h.2]
    simp only [List.length_cons]
    omega

/-- Facets are exactly the chains whose positive gaps all have minimum one. -/
theorem facet_iff_unit {A B : Nat} (hs : A ≤ B) (p q : Point) (l : List Point)
    (hp : Above B A p) (h : Chain p l q) (ha : ∀ a ∈ l, Above B A a) :
    (∀ L, l.Sublist L → Chain p L q → (∀ a ∈ L, Above B A a) → L = l) ↔
      UnitGaps p l q := by
  constructor
  · intro hm
    have he := hm _ (complete_sublist p q l) (complete_chain p q l h) (complete_above hs p q l hp ha)
    have hmass := complete_mass p q l h
    rw [he] at hmass
    exact (unit_iff_mass p q l h).mpr hmass.symm
  · intro hu L hsub hc _
    have hm := (unit_iff_mass p q l h).mp hu
    have hb := superchain_bound p q l L hsub hc
    exact (hsub.eq_of_length_le (by omega)).symm

theorem coordLE_append (a b c d : List Point) (h1 : CoordLE a b) (h2 : CoordLE c d) :
    CoordLE (a ++ c) (b ++ d) := by
  induction a generalizing b with
  | nil => cases b <;> simp [CoordLE] at h1 ⊢ <;> assumption
  | cons x xs ih =>
    cases b with
    | nil => exact False.elim h1
    | cons y ys => exact ⟨h1.1, ih ys h1.2⟩

/-- Among maximum completions the diagonal fill is pointwise smallest,
which in particular implies the ascending lexicographic tie-break. -/
theorem complete_first (p q : Point) (l L : List Point) (hs : l.Sublist L)
    (h : Chain p L q) (he : L.length + 1 = mass p l q) : CoordLE (complete p l q) L := by
  induction l generalizing p L with
  | nil =>
    have hh : L.length = gap p q - 1 := by change L.length + 1 = gap p q at he; omega
    change CoordLE (diag p (gap p q - 1)) L
    rw [← hh]
    exact diag_first p p q L (Nat.le_refl _) (Nat.le_refl _) h
  | cons a as ih =>
    rcases sublist_split a as L hs with ⟨pre,post,rfl,ht⟩
    have hc := (chain_split p a q pre post).mp h
    have hu := chain_upper p a pre hc.1
    have hpre : pre.length + 1 ≤ gap p a := by unfold gap; omega
    have hpost := superchain_bound a q as post ht hc.2
    simp only [List.length_append, List.length_cons, mass] at he
    have hp : pre.length = gap p a - 1 := by omega
    have hq : post.length + 1 = mass a as q := by omega
    change CoordLE (diag p (gap p a - 1) ++ a :: complete a as q) (pre ++ a :: post)
    apply coordLE_append
    · rw [← hp]
      exact diag_first p p a pre (Nat.le_refl _) (Nat.le_refl _) hc.1
    · exact ⟨⟨Nat.le_refl _,Nat.le_refl _⟩, ih a post ht hc.2 hq⟩

#print axioms maximum_extension
#print axioms facet_iff_unit
#print axioms complete_first
end DyckGridAgent18
