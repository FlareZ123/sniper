import Std

namespace FlexibleScanline13

-- Unroll a cyclic sector at its first position. p and q are the adjacent
-- anchor positions surrounding a proposed flexible endpoint x (possibly
-- lifted into neighboring periods). If the sector contains any anchor z,
-- at least one of those two bounding anchors belongs to the sector.
theorem bounding_anchor {lo hi p q x z : Int}
    (hx : lo ≤ x ∧ x ≤ hi) (hz : lo ≤ z ∧ z ≤ hi)
    (hpq : p < x ∧ x < q) (hgap : z ≤ p ∨ q ≤ z) :
    (lo ≤ p ∧ p ≤ hi) ∨ (lo ≤ q ∧ q ≤ hi) := by
  rcases hgap with h | h
  · left; omega
  · right; omega

-- A connected union of successive allowed gap paths is the hull of the
-- bounding anchors. The following lemma supplies the consecutive-pair
-- crossing needed at the gate: if allowed anchors occupy two distinct
-- sectors, some consecutive bounding pair changes sectors.
def changes {α : Type} [DecidableEq α] : List α → Bool
  | [] => false
  | [_] => false
  | x :: y :: xs => (x != y) || changes (y :: xs)

theorem no_changes_constant {α : Type} [DecidableEq α]
    (x : α) (xs : List α) (h : changes (x :: xs) = false) :
    ∀ y ∈ x :: xs, y = x := by
  induction xs generalizing x with
  | nil => simp
  | cons a xs ih =>
    have he : x = a := by
      by_cases he : x = a
      · exact he
      · simp [changes, he] at h
    subst a
    have ht : changes (x :: xs) = false := by simpa [changes] using h
    intro y hy
    simp only [List.mem_cons] at hy
    rcases hy with rfl | rfl | hy
    · rfl
    · rfl
    · exact ih x ht y (List.mem_cons_of_mem x hy)

theorem distinct_sectors_change {α : Type} [DecidableEq α]
    (xs : List α) (a b : α) (ha : a ∈ xs) (hb : b ∈ xs) (hab : a ≠ b) :
    changes xs = true := by
  cases xs with
  | nil => simp at ha
  | cons x ys =>
    cases h : changes (x :: ys) with
    | true => rfl
    | false =>
      have h1 := no_changes_constant x ys h a ha
      have h2 := no_changes_constant x ys h b hb
      exact False.elim (hab (h1.trans h2.symm))

-- Local hull projection characterization, phrased in the unique-path
-- separation model. 'toward' denotes the component of T-v containing
-- the source anchor. The two displayed hypotheses are exactly the tree
-- separator equivalences (for v different from the source).
-- A gate path contains v iff all source-to-allowed-anchor paths do.
theorem forced_gate {α : Type} (allowed : α → Prop)
    (toward : α → Prop) (passes : α → Prop) (gatePasses : Prop)
    (sep : ∀ a, passes a ↔ ¬ toward a)
    (gate : gatePasses ↔ ∀ a, allowed a → passes a) :
    gatePasses ↔ ¬ ∃ a, allowed a ∧ toward a := by
  constructor
  · intro hg he
    obtain ⟨a, ha, ht⟩ := he
    exact (sep a).mp ((gate.mp hg) a ha) ht
  · intro hn
    apply gate.mpr
    intro a ha
    apply (sep a).mpr
    intro ht
    exact hn ⟨a, ha, ht⟩

-- For any gap choice whose bounding anchors are outside a sector,
-- the endpoint cannot lie in that sector, provided it has an anchor.
theorem gap_cannot_stay {lo hi p q x z : Int}
    (hx : lo ≤ x ∧ x ≤ hi) (hz : lo ≤ z ∧ z ≤ hi)
    (hpq : p < x ∧ x < q) (hgap : z ≤ p ∨ q ≤ z)
    (hnp : ¬ (lo ≤ p ∧ p ≤ hi)) (hnq : ¬ (lo ≤ q ∧ q ≤ hi)) : False := by
  rcases bounding_anchor hx hz hpq hgap with h | h
  · exact hnp h
  · exact hnq h

-- Decomposing a forced-load count into disjoint sectors is exact.
-- We use three Bool predicates that cover the counting list disjointly.
theorem count_sector_split {α : Type} (xs : List α)
    (a b c f : α → Bool)
    (h : ∀ x ∈ xs, (a x || b x || c x) = true ∧
      (a x && b x) = false ∧ (a x && c x) = false ∧ (b x && c x) = false) :
    xs.countP f = xs.countP (fun x => a x && f x) +
      xs.countP (fun x => b x && f x) + xs.countP (fun x => c x && f x) := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ y ∈ xs, (a y || b y || c y) = true ∧
        (a y && b y) = false ∧ (a y && c y) = false ∧ (b y && c y) = false :=
      fun y hy => h y (List.mem_cons_of_mem x hy)
    have hh := ih ht
    cases ha : a x <;> cases hb : b x <;> cases hc : c x <;> cases hf : f x <;>
      simp [ha,hb,hc,hf] at hx ⊢ <;> omega

#print axioms bounding_anchor
#print axioms distinct_sectors_change
#print axioms forced_gate
#print axioms gap_cannot_stay
#print axioms count_sector_split

end FlexibleScanline13
