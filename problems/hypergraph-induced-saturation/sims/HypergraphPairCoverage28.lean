import Std

/-! Pair coverage dichotomy, finite extensions, and the local obstruction to
an induced forbidden hypergraph crossing an attachment boundary.
The countable construction and avoidance of all locally finite edits are
explained in the manuscript. This file checks the combinatorial gates without
Mathlib or native_decide. -/
namespace HypergraphPairCoverage28

variable {V : Type} [DecidableEq V]

-- A nodup list containing all entries of a (possibly repeated) short list.
def collect : List V → List V
  | [] => []
  | x :: xs => let ys := collect xs; if x ∈ ys then ys else x :: ys

theorem collect_props (xs : List V) : (collect xs).Nodup ∧
    (collect xs).length ≤ xs.length ∧ xs ⊆ collect xs := by
  induction xs with
  | nil => simp [collect]
  | cons x xs ih =>
    by_cases h : x ∈ collect xs
    · simp only [collect, ite_eq_left h]
      refine ⟨ih.1, by have := ih.2.1; simp; omega, ?_⟩
      intro y hy
      rcases List.mem_cons.mp hy with he | hm
      · simpa [he] using h
      · exact ih.2.2 hm
    · simp only [collect, ite_eq_right h]
      refine ⟨List.nodup_cons.mpr ⟨h, ih.1⟩, by have := ih.2.1; simp; omega, ?_⟩
      intro y hy
      rcases List.mem_cons.mp hy with he | hm
      · simp [he]
      · exact List.mem_cons_of_mem _ (ih.2.2 hm)

-- Extend any short nodup list to exactly k vertices in a finite universe.
omit [DecidableEq V] in
theorem extend_nodup (univ l : List V) (hu : univ.Nodup)
    (hl : l.Nodup)
    (k : Nat) (hle : l.length ≤ k) (hk : k ≤ univ.length) :
    ∃ s : List V, s.Nodup ∧ s.length = k ∧ l ⊆ s := by
  induction k with
  | zero =>
    exact ⟨l, hl, by omega, fun _ h => h⟩
  | succ k ih =>
    by_cases he : l.length = k + 1
    · exact ⟨l, hl, he, fun _ h => h⟩
    · obtain ⟨s, hs, hlen, hsub⟩ := ih (by omega) (by omega)
      have hex : ∃ v : V, v ∉ s := by
        apply Classical.byContradiction
        intro hn
        have hsu : univ ⊆ s := fun {v} _ => Classical.byContradiction (fun hv => hn ⟨v,hv⟩)
        have := hu.length_le_of_subset hsu
        omega
      obtain ⟨v,hv⟩ := hex
      refine ⟨v :: s, List.nodup_cons.mpr ⟨hv, hs⟩, by simp [hlen], ?_⟩
      intro x hx
      exact List.mem_cons_of_mem _ (hsub hx)

def Covered (k : Nat) (E : List V → Prop) : Prop :=
  ∀ x y : V, x ≠ y → ∃ s : List V, s.Nodup ∧ s.length = k ∧
    x ∈ s ∧ y ∈ s ∧ E s

theorem four_extend (univ : List V) (hu : univ.Nodup)
    (k : Nat) (h4 : 4 ≤ k)
    (hk : k ≤ univ.length) (a b c d : V) :
    ∃ s : List V, s.Nodup ∧ s.length = k ∧ a ∈ s ∧ b ∈ s ∧ c ∈ s ∧ d ∈ s := by
  let l := collect [a,b,c,d]
  have hl := collect_props [a,b,c,d]
  have hlen : l.length ≤ k := by
    change (collect [a,b,c,d]).length ≤ k
    have := hl.2.1
    simp at this
    omega
  obtain ⟨s,hs,he,hsub⟩ := extend_nodup univ l hu hl.1 k hlen hk
  refine ⟨s,hs,he,hsub (hl.2.2 (by simp)),hsub (hl.2.2 (by simp)),
    hsub (hl.2.2 (by simp)),hsub (hl.2.2 (by simp))⟩

theorem coverage_dichotomy (univ : List V) (hu : univ.Nodup)
    (k : Nat) (h4 : 4 ≤ k)
    (hk : k ≤ univ.length) (E : List V → Prop) :
    Covered k E ∨ Covered k (fun s => ¬ E s) := by
  classical
  by_cases h : Covered k E
  · exact Or.inl h
  · right
    have hex : ∃ a b : V, a ≠ b ∧ ∀ s : List V, s.Nodup → s.length = k → a ∈ s → b ∈ s → ¬ E s := by
      apply Classical.byContradiction
      intro hn
      apply h
      intro a b hab
      apply Classical.byContradiction
      intro hno
      exact hn ⟨a,b,hab,fun s hs hl ha hb he => hno ⟨s,hs,hl,ha,hb,he⟩⟩
    obtain ⟨a,b,hab,hno⟩ := hex
    intro c d hcd
    obtain ⟨s,hs,hlen,ha,hb,hc,hd⟩ := four_extend univ hu k h4 hk a b c d
    exact ⟨s,hs,hlen,hc,hd,hno s hs hlen ha hb⟩

-- Stronger local statement: in any 3-graph a zero and a full pair are
-- vertex-disjoint. More generally, their union cannot be extended to a k-set.
theorem opposite_extreme_union (univ : List V) (hu : univ.Nodup)
    (k : Nat) (hk : k ≤ univ.length)
    (E : List V → Prop) (a b c d : V)
    (hz : ∀ s : List V, s.Nodup → s.length = k → a ∈ s → b ∈ s → ¬ E s)
    (hf : ∀ s : List V, s.Nodup → s.length = k → c ∈ s → d ∈ s → E s) :
    k < (collect [a,b,c,d]).length := by
  apply Classical.byContradiction
  intro hn
  have hle : (collect [a,b,c,d]).length ≤ k := by omega
  have hl := collect_props [a,b,c,d]
  obtain ⟨s,hs,he,hsub⟩ := extend_nodup univ _ hu hl.1 k hle hk
  have ha : a ∈ s := hsub (hl.2.2 (by simp))
  have hb : b ∈ s := hsub (hl.2.2 (by simp))
  have hc : c ∈ s := hsub (hl.2.2 (by simp))
  have hd : d ∈ s := hsub (hl.2.2 (by simp))
  exact hz s hs he ha hb (hf s hs he hc hd)

-- A pair-covered target cannot straddle a pair which never co-occurs in an edge.
-- The abstract image list is the literal vertex map of an induced copy.
omit [DecidableEq V] in
theorem covered_image_pair {W : Type} {k : Nat} {E : List V → Prop}
    {F : List W → Prop} (h : Covered k E) (f : V → W)
    (pres : ∀ s : List V, s.Nodup → s.length = k → E s → F (s.map f))
    (x y : V) (hne : x ≠ y) :
    ∃ t : List W, f x ∈ t ∧ f y ∈ t ∧ F t := by
  obtain ⟨s,hs,hlen,hx,hy,he⟩ := h x y hne
  exact ⟨s.map f,List.mem_map.mpr ⟨x,hx,rfl⟩,List.mem_map.mpr ⟨y,hy,rfl⟩,
    pres s hs hlen he⟩

omit [DecidableEq V] in
theorem pair_boundary_exclusion {W : Type} {k : Nat} {E : List V → Prop}
    {F : List W → Prop} (h : Covered k E) (f : V → W)
    (pres : ∀ s : List V, s.Nodup → s.length = k → E s → F (s.map f))
    (x y : V) (hne : x ≠ y)
    (no_cross : ∀ t : List W, f x ∈ t → f y ∈ t → ¬ F t) : False := by
  obtain ⟨t,hx,hy,he⟩ := covered_image_pair h f pres x y hne
  exact no_cross t hx hy he

-- A fresh point can avoid a union of finitely many finite lists.
def InfiniteBag (B : V → Prop) : Prop := ∀ l : List V, ∃ x, B x ∧ x ∉ l

omit [DecidableEq V] in
theorem avoid_finite_neighborhoods (B : V → Prop) (hi : InfiniteBag B)
    (old : List V) (N : V → List V) :
    ∃ x, B x ∧ x ∉ old ∧ ∀ y, y ∈ old → x ∉ N y := by
  obtain ⟨x,hx,hnot⟩ := hi (old ++ old.flatMap N)
  refine ⟨x,hx,?_,?_⟩
  · intro hm
    exact hnot (List.mem_append_left _ hm)
  · intro y hy hxy
    exact hnot (List.mem_append_right _ (List.mem_flatMap.mpr ⟨y,hy,hxy⟩))

#print axioms collect_props
#print axioms extend_nodup
#print axioms coverage_dichotomy
#print axioms opposite_extreme_union
#print axioms pair_boundary_exclusion
#print axioms avoid_finite_neighborhoods
end HypergraphPairCoverage28
