import Std

/-! Core of the periodic-factor compression lemma for letter graphs.
The graph-theoretic interpretation of edge comparisons and the extraction
of a uniform recoloring are in the accompanying manuscript. All quantities
in this file are finite, except the ambient type of letter names. -/
namespace LettericitySync66

-- A walk of original dependent letters. The index is the number of
-- period boundaries crossed by the walk, not its number of edges.
inductive Walk {α : Type} (dep : α → α → Prop) (cost : α → α → Nat) :
    α → α → Nat → Prop where
  | nil (a : α) : Walk dep cost a a 0
  | cons {a b c : α} {n : Nat} :
      dep a b → Walk dep cost b c n → Walk dep cost a c (cost a b + n)

-- If each step respects the forward comparison in the original periodic
-- word (after a possible simultaneous reversal of the component), every
-- walk gives the corresponding comparison between occurrences.
theorem walk_compare {α : Type} {dep : α → α → Prop}
    {cost : α → α → Nat} {p : α → Nat → Nat} {M : Nat}
    (step : ∀ a b i, dep a b → i + cost a b < M →
       p a i < p b (i + cost a b))
    {a b : α} {n : Nat} (w : Walk dep cost a b n)
    (i : Nat) (bound : i+n < M) : p a i ≤ p b (i+n) := by
  induction w generalizing i with
  | nil a => simp
  | @cons a b c n e rest ih =>
    have h₁ := step a b i e (by omega)
    have h₂ := ih (i + cost a b) (by omega)
    rw [Nat.add_assoc] at h₂
    exact Nat.le_trans (Nat.le_of_lt h₁) h₂

-- In a component with directed cost diameter strictly less than the
-- number of copies, every letter's first position precedes every
-- letter's last position. The path hypothesis can be specialized to
-- ordinary graph distance by using cost=1 for every edge.
theorem pairwise_spans {α : Type} {dep : α → α → Prop}
    {cost : α → α → Nat} {p : α → Nat → Nat} {M : Nat}
    (step : ∀ a b i, dep a b → i + cost a b < M →
       p a i < p b (i + cost a b))
    (mono : ∀ a i j, i ≤ j → j < M → p a i ≤ p a j)
    (labels : List α) (hM : 0 < M)
    (paths : ∀ a ∈ labels, ∀ b ∈ labels, ∃ n < M, Walk dep cost a b n) :
    ∀ a ∈ labels, ∀ b ∈ labels, p a 0 ≤ p b (M-1) := by
  intro a ha b hb
  obtain ⟨n, hn, w⟩ := paths a ha b hb
  have h₁ := walk_compare step w 0 (by omega)
  simp only [Nat.zero_add] at h₁
  exact Nat.le_trans h₁ (mono b n (M-1) (by omega) (by omega))

-- Layer order need not be periodic, nor need copies of one letter be
-- ordered among themselves. Arbitrary complete layers suffice: the
-- first/last positions in the new word are actual minima and maxima.
theorem pairwise_spans_general {α : Type} {dep : α → α → Prop}
    {cost : α → α → Nat} {p : α → Nat → Nat} {M : Nat}
    (step : ∀ a b i, dep a b → i + cost a b < M →
       p a i < p b (i + cost a b))
    (lo hi : α → Nat)
    (range : ∀ a i, i < M → lo a ≤ p a i ∧ p a i ≤ hi a)
    (labels : List α) (hM : 0 < M)
    (paths : ∀ a ∈ labels, ∀ b ∈ labels, ∃ n < M, Walk dep cost a b n) :
    ∀ a ∈ labels, ∀ b ∈ labels, lo a ≤ hi b := by
  intro a ha b hb
  obtain ⟨n, hn, w⟩ := paths a ha b hb
  have h := walk_compare step w 0 (by omega)
  simp only [Nat.zero_add] at h
  exact Nat.le_trans (range a 0 hM).1 (Nat.le_trans h (range b n hn).2)

-- Finite interval Helly, with the cut selected from an actual first
-- occurrence. This guarantees distinct cuts for disjoint components
-- with distinct vertex positions, without arbitrary tie handling.
theorem common_cut {α : Type} (labels : List α) (lo hi : α → Nat)
    (nonempty : labels ≠ [])
    (overlap : ∀ a ∈ labels, ∀ b ∈ labels, lo a ≤ hi b) :
    ∃ a ∈ labels, ∀ b ∈ labels, lo b ≤ lo a ∧ lo a ≤ hi b := by
  have nm : (labels.map lo) ≠ [] := by simpa using nonempty
  have hm : ∃ v, (labels.map lo).max? = some v := by
    cases e : (labels.map lo).max? with
    | none =>
      have hn : labels.map lo = [] := List.max?_eq_none_iff.mp e
      exact False.elim (nm hn)
    | some v => exact ⟨v, rfl⟩
  obtain ⟨v, hv⟩ := hm
  obtain ⟨mem, largest⟩ := List.max?_eq_some_iff.mp hv
  obtain ⟨a, ha, heq⟩ := List.mem_map.mp mem
  refine ⟨a, ha, ?_⟩
  intro b hb
  constructor
  · rw [heq]
    exact largest (lo b) (List.mem_map.mpr ⟨b, hb, rfl⟩)
  · exact overlap a ha b hb

-- A black vertex's adjacency to all copies of a label is uniform.
-- For an asymmetric decoder pair this excludes a position strictly
-- inside that label's span. Replacing the label span by an interior
-- cut therefore preserves its order relative to the black vertex.
theorem exterior_cut_order {lo hi cut x : Nat}
    (hlo : lo ≤ cut) (hhi : cut ≤ hi)
    (outside : x < lo ∨ hi < x) :
    (x < cut ↔ x < lo) ∧ (cut < x ↔ hi < x) := by
  omega

-- Cross-component comparisons are preserved in exactly the same way.
-- Uniform adjacency across an asymmetric decoder pair forces one
-- entire span before the other, and so orders the component cuts.
theorem separated_cuts {loA hiA cutA loB hiB cutB : Nat}
    (ha : loA ≤ cutA ∧ cutA ≤ hiA)
    (hb : loB ≤ cutB ∧ cutB ≤ hiB)
    (separated : hiA < loB ∨ hiB < loA) :
    (cutA < cutB ↔ hiA < loB) ∧ (cutB < cutA ↔ hiB < loA) := by
  omega

-- Boolean decoder evaluation: before=true means the first vertex
-- precedes the second. Reversing the pair of arcs reverses the order
-- needed to obtain the same adjacency bit.
def edge (ab ba before : Bool) : Bool := if before then ab else ba

theorem edge_order_forced (ab ba ab' ba' x y : Bool)
    (asym : ab ≠ ba) (asym' : ab' ≠ ba')
    (same : edge ab ba x = edge ab' ba' y) :
    (if ab = ab' then x = y else x = !y) := by
  cases ab <;> cases ba <;> cases ab' <;> cases ba' <;>
    cases x <;> cases y <;> simp_all [edge]

-- Both original relative orders are witnessed (e.g. by two copies of
-- each letter in a repeated period), hence an asymmetric pair cannot
-- become symmetric, including the case of two letters mapped together.
theorem mixed_forces_asym (ab ba ab' ba' x y : Bool)
    (asym : ab ≠ ba) (h₁ : ab = edge ab' ba' x)
    (h₂ : ba = edge ab' ba' y) : ab' ≠ ba' := by
  intro eq
  subst ba'
  cases x <;> cases y <;> simp_all [edge]

-- Every dependent neighbour of one letter has a witness between the
-- same two occurrences of that letter in the original word. The
-- orientations of the two comparisons therefore force the same sign.
theorem shared_witness_sign {p q z : Nat} (s : Bool)
    (h : if s then p < z ∧ z < q else q < z ∧ z < p) :
    s = decide (p < q) := by
  cases s <;> simp_all <;> omega

-- A homogeneous bipartite graph cannot be decoded by an asymmetric
-- pair whose occurrence spans overlap. It would demand all pairwise
-- comparisons in the same direction. Two opposite comparisons suffice.
theorem homogeneous_overlap_symmetric (ab ba : Bool)
    (h : edge ab ba true = edge ab ba false) : ab = ba := by
  simpa [edge] using h

#print axioms walk_compare
#print axioms pairwise_spans
#print axioms pairwise_spans_general
#print axioms common_cut
#print axioms exterior_cut_order
#print axioms separated_cuts
#print axioms edge_order_forced
#print axioms mixed_forces_asym
#print axioms shared_witness_sign
#print axioms homogeneous_overlap_symmetric
end LettericitySync66
