import Std

namespace ColoredGuard98

-- A color-preserving induced embedding of complete edge-colored graphs.
def Embedding (H : α → α → κ) (G : β → β → κ) (f : α → β) : Prop :=
  Function.Injective f ∧ ∀ i j, i ≠ j → G (f i) (f j) = H i j

theorem nodup_map_inj (f : α → β) (hf : Function.Injective f)
    (l : List α) (hl : l.Nodup) : (l.map f).Nodup := by
  induction l with
  | nil => simp
  | cons a t ih =>
    rw [List.nodup_cons] at hl
    rw [List.map_cons, List.nodup_cons]
    constructor
    · intro hm
      obtain ⟨x, hx, hxa⟩ := List.mem_map.mp hm
      exact hl.1 (hf hxa ▸ hx)
    · exact ih hl.2

-- Each guard role has more distinct neighbors of some non-background
-- color than any newly added vertex is allowed to have.
theorem degree_guard (H : α → α → κ) (G : β → β → κ)
    (old : β → Prop) (c : κ) (L : α → κ → List α)
    (N : β → κ → List β)
    (hL : ∀ i d, (L i d).Nodup ∧ ∀ j ∈ L i d, j ≠ i ∧ H i j = d)
    (hN : ∀ b, ¬ old b → ∀ d, d ≠ c →
      ∀ y, y ≠ b → G b y = d → y ∈ N b d)
    (hgap : ∀ i b, ¬ old b → ∃ d, d ≠ c ∧ (N b d).length < (L i d).length)
    (hfree : ∀ f, Embedding H G f → (∀ i, old (f i)) → False) :
    ∀ f, ¬ Embedding H G f := by
  intro f hf
  apply hfree f hf
  intro i
  classical
  by_cases hb : old (f i)
  · exact hb
  exfalso
  obtain ⟨d, hdc, hlt⟩ := hgap i (f i) hb
  have hsub : (L i d).map f ⊆ N (f i) d := by
    intro y hy
    obtain ⟨j, hj, hjy⟩ := List.mem_map.mp hy
    obtain ⟨hji, hd⟩ := (hL i d).2 j hj
    subst y
    apply hN (f i) hb d hdc (f j)
    · exact fun he => hji (hf.1 he)
    · exact (hf.2 i j (Ne.symm hji)).trans hd
  have hle := List.Nodup.length_le_of_subset
    (nodup_map_inj f hf.1 (L i d) (hL i d).1) hsub
  rw [List.length_map] at hle
  omega

-- A partition is numbered old-outside=0, new-outside=1, separator=2.
def SmallCut (H : α → α → κ) (c : κ) (p : α → Fin 3) : Prop :=
  (∃ i, p i = 0) ∧ (∃ j, p j = 1) ∧
  (∀ i j k, p i = 2 → p j = 2 → p k = 2 → i = j ∨ i = k ∨ j = k) ∧
  (∀ i j, p i = 0 → p j = 1 → H i j = c)

-- A guard that admits no small cut cannot cross a gluing with at most
-- two separator vertices.  Either side must already contain the guard.
theorem separator_guard (H : α → α → κ) (G : β → β → κ)
    (p : β → Fin 3) (c : κ)
    (hsep : ∀ i j k, p i = 2 → p j = 2 → p k = 2 → i = j ∨ i = k ∨ j = k)
    (hcross : ∀ i j, p i = 0 → p j = 1 → G i j = c)
    (hcut : ∀ q, ¬ SmallCut H c q)
    (hleft : ∀ f, Embedding H G f → (∀ i, p (f i) ≠ 1) → False)
    (hright : ∀ f, Embedding H G f → (∀ i, p (f i) ≠ 0) → False) :
    ∀ f, ¬ Embedding H G f := by
  intro f hf
  classical
  by_cases h0 : ∃ i, p (f i) = 0
  · by_cases h1 : ∃ i, p (f i) = 1
    · apply hcut (p ∘ f)
      refine ⟨h0, h1, ?_, ?_⟩
      · intro i j k hi hj hk
        rcases hsep (f i) (f j) (f k) hi hj hk with h | h | h
        · exact Or.inl (hf.1 h)
        · exact Or.inr (Or.inl (hf.1 h))
        · exact Or.inr (Or.inr (hf.1 h))
      · intro i j hi hj
        have hij : i ≠ j := by
          intro h
          subst j
          have he : (0 : Fin 3) = 1 := hi.symm.trans hj
          exact (by decide : (0 : Fin 3) ≠ 1) he
        exact (hf.2 i j hij).symm.trans (hcross (f i) (f j) hi hj)
    · exact hleft f hf (fun i hi => h1 ⟨i, hi⟩)
  · exact hright f hf (fun i hi => h0 ⟨i, hi⟩)

-- Capacity stabilization for double-star ordinary-role cliques:
-- r singleton bulk roots; s already used ordinary labels; C fixed capacity.
theorem finite_capacity_no_group (k r s C m : Nat)
    (hr : r ≤ 2) (hs : s ≤ k) (hC : C ≤ k + r + s)
    (hm : 2*k+3 ≤ m) : C < m := by omega

theorem finite_capacity_with_group (k r s C m : Nat)
    (hr : r ≤ 2) (hs : s ≤ k) (hm : 2*k+3 ≤ m) :
    0 < m-r-s ∧ (m ≤ m-r-s+C ↔ r+s ≤ C) := by omega

#print axioms nodup_map_inj
#print axioms degree_guard
#print axioms separator_guard
#print axioms finite_capacity_no_group
#print axioms finite_capacity_with_group
end ColoredGuard98
