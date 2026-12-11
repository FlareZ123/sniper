import Std

namespace GeodesicPrefixForest27

/-- A prefix shortcut through two frontier ancestors contradicts a shortest
    path through the root. Distances are natural numbers; the supplied
    inequalities are the triangle-inequality consequences of actual paths. -/
theorem frontier_pair_compatible
    (l i j dP dUV : Nat)
    (hi : l ≤ i) (hj : l ≤ j)
    (hroot : dUV = i+j)
    (hroute : dUV ≤ (i-l) + dP + (j-l))
    (hprefix : dP ≤ l+l) : dP = l+l := by omega

/-- One endpoint belongs to the literal prefix. -/
theorem prefix_suffix_compatible
    (l i j dP dUV : Nat)
    (hj : l ≤ j) (hroot : dUV = i+j)
    (hroute : dUV ≤ dP+(j-l))
    (hprefix : dP ≤ i+l) : dP = i+l := by omega

/-- No two suffix arms can both cross the same layer strictly past half the
    diameter. This is the reason the suffix objective is affine in the entire
    layer, not just in incompatible pairs of groups. -/
theorem late_layer_single_arm (D h i j : Nat)
    (late : D < 2*h) (diam : i+j ≤ D) : ¬ (h ≤ i ∧ h ≤ j) := by omega

/-- Integer mass transfer in a layer whose incompatible variables never
    occur together in a nonnegative monomial. -/
theorem affine_transfer (c a b x y : Nat) :
    c+a*x+b*y ≤ max (c+a*(x+y)) (c+b*(x+y)) := by
  by_cases hab : a ≤ b
  · have h := Nat.mul_le_mul_right x hab
    have h' : c+a*x+b*y ≤ c+b*(x+y) := by
      rw [Nat.mul_add]
      omega
    exact Nat.le_trans h' (Nat.le_max_right _ _)
  · have hab' : b ≤ a := by omega
    have h := Nat.mul_le_mul_right y hab'
    have h' : c+a*x+b*y ≤ c+a*(x+y) := by
      rw [Nat.mul_add]
      omega
    exact Nat.le_trans h' (Nat.le_max_left _ _)

/-- Adding a constant rooted path term, an earlier compatible endpoint mass,
    or a diameter filter gives an ordinary nonnegative integer coefficient.
    Swapping two neighboring widths into descending order improves the
    earlier prefix-product term and preserves all later prefix products. -/
theorem adjacent_width_swap (c p a b w : Nat) (h : a ≤ b) :
    c + w*(p*a) ≤ c + w*(p*b) := by
  exact Nat.add_le_add_left (Nat.mul_le_mul_left w (Nat.mul_le_mul_left p h)) c

/-- An arbitrary parity-preserving swap: the intermediate width product is
    common, and the factors after the later position are unchanged. -/
theorem prefix_products_swap (a b p mid : Nat) (h : a ≤ b) :
    p*a*mid ≤ p*b*mid ∧ p*a*mid*b = p*b*mid*a := by
  constructor
  · exact Nat.mul_le_mul_right mid (Nat.mul_le_mul_left p h)
  · ac_rfl

/-- If a group is compatible with two occupied successor groups, its
    nonempty frontier label must lie in their intersection; disjointness
    therefore gives unique forward ancestry. -/
theorem at_most_one_successor {α : Type} (S T U : α → Prop)
    (nonempty : ∃ a, S a)
    (st : ∀ a, S a → T a) (su : ∀ a, S a → U a)
    (disj : ∀ a, ¬ (T a ∧ U a)) : False := by
  obtain ⟨a, ha⟩ := nonempty
  exact disj a ⟨st a ha, su a ha⟩

/-- Compatibility is preserved when a group label is shrunk to its actual
    reachable frontier ancestors. -/
theorem compatibility_shrink {α : Type} (C : α → α → Prop)
    (S T S' T' : α → Prop)
    (hS : ∀ a, S' a → S a) (hT : ∀ b, T' b → T b)
    (hC : ∀ a b, S a → T b → C a b) :
    ∀ a b, S' a → T' b → C a b := by
  intro a b ha hb
  exact hC a b (hS a ha) (hT b hb)

/-- If a compatibility relation is irreflexive, two completely compatible
    labels cannot overlap. -/
theorem compatible_labels_disjoint {α : Type} (C : α → α → Prop)
    (irr : ∀ a, ¬ C a a) (S T : α → Prop)
    (h : ∀ a b, S a → T b → C a b) : ∀ a, ¬ (S a ∧ T a) := by
  intro a hst
  exact irr a (h a a hst.1 hst.2)

/-- The triangle inequality and symmetry are all the metric structure needed
    for the prefix compatibility theorem. P may have larger distances than G;
    at the relevant prefix vertices its root distances agree with G. -/
structure Distance (V : Type) where
  d : V → V → Nat
  symm : ∀ a b, d a b = d b a
  triangle : ∀ a b c, d a c ≤ d a b + d b c

/-- Actual metric statement: a shortest path through the root cannot have
    a prefix shortcut between ANY pair of ancestors of its two endpoints. -/
theorem metric_frontier_pair {V : Type} (G P : Distance V)
    (root u v a b : V) (l : Nat)
    (haP : P.d root a = l) (hbP : P.d root b = l)
    (hau : G.d root u = l + G.d a u)
    (hbv : G.d root v = l + G.d b v)
    (hp : G.d a b ≤ P.d a b)
    (hgeo : G.d u v = G.d root u + G.d root v) :
    P.d a b = l+l := by
  have t1 := G.triangle u a v
  have t2 := G.triangle a b v
  have t3 := P.triangle a root b
  have s1 := G.symm u a
  have s2 := P.symm a root
  omega

/-- Metric theorem when one endpoint is in the prefix. -/
theorem metric_prefix_suffix {V : Type} (G P : Distance V)
    (root z u a : V) (l : Nat)
    (haP : P.d root a = l)
    (hzP : P.d root z = G.d root z)
    (hau : G.d root u = l + G.d a u)
    (hp : G.d z a ≤ P.d z a)
    (hgeo : G.d z u = G.d root z + G.d root u) :
    P.d z a = G.d root z + l := by
  have t1 := G.triangle z a u
  have t2 := P.triangle z root a
  have s := P.symm z root
  omega

/-- Exact degree part of canonical minimum-degree augmentation: deleting a
    minimum-degree target vertex changes every other degree by at most one,
    so BOTH tests in the frozen implementation pass. -/
theorem min_degree_extension {n : Nat} (old : Fin n → Nat)
    (neigh : Fin n → Bool) (d : Nat)
    (hmin : ∀ i, d ≤ old i + if neigh i then 1 else 0) :
    (∀ i, d ≤ old i+1) ∧
    (∀ i, ¬ (old i + (if neigh i then 1 else 0) < d)) := by
  constructor
  · intro i
    specialize hmin i
    have hbit : (if neigh i then 1 else 0) ≤ 1 := by
      cases h : neigh i <;> simp [h]
    omega
  · intro i
    exact Nat.not_lt_of_ge (hmin i)

#print axioms frontier_pair_compatible
#print axioms prefix_suffix_compatible
#print axioms late_layer_single_arm
#print axioms affine_transfer
#print axioms adjacent_width_swap
#print axioms prefix_products_swap
#print axioms at_most_one_successor
#print axioms compatibility_shrink
#print axioms compatible_labels_disjoint
#print axioms metric_frontier_pair
#print axioms metric_prefix_suffix
#print axioms min_degree_extension
end GeodesicPrefixForest27
