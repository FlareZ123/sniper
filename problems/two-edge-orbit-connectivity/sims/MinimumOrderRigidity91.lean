import Std

/-!
Universal arithmetic and graph-relation core of Agent91's minimum-order
and categorical-atom rigidity companion.

The graph-to-atom and finite permutation-group bridges remain analytic.
This file proves the resulting minimum-order inequality with its exact
equality condition, the coprime orbit-count collapse, the cross-defect
and common-neighbor counts, and the graph fact that a symmetric relation
whose common neighbors force adjacency has complete path components.
-/

set_option maxHeartbeats 0
set_option maxRecDepth 1000000

namespace MinimumOrderRigidity91

theorem order_lower_bound {p A f t : Nat} (hA : p ≤ A) (hf : p + 1 ≤ f) :
    p * (p + 1) * (t + 1) ≤ A * (f * t + p + 1) := by
  have hft := Nat.mul_le_mul_right t hf
  have hbase : (p + 1) * (t + 1) ≤ f * t + p + 1 := by
    rw [Nat.mul_add, Nat.mul_one]
    omega
  have hh := Nat.mul_le_mul hA hbase
  simpa only [Nat.mul_assoc] using hh

theorem order_equality_iff {p A f t : Nat}
    (hp : 1 ≤ p) (ht : 1 ≤ t) (hA : p ≤ A) (hf : p + 1 ≤ f) :
    A * (f * t + p + 1) = p * (p + 1) * (t + 1) ↔
      A = p ∧ f = p + 1 := by
  constructor
  · intro heq
    have hft := Nat.mul_le_mul_right t hf
    have hbase : (p + 1) * (t + 1) ≤ f * t + p + 1 := by
      rw [Nat.mul_add, Nat.mul_one]
      omega
    have hpos : 0 < (p + 1) * (t + 1) := Nat.mul_pos (by omega) (by omega)
    have hAeq : A = p := by
      apply Classical.byContradiction
      intro hno
      have hlt : p < A := by omega
      have hs := Nat.mul_lt_mul_of_pos_right hlt hpos
      have hl := Nat.mul_le_mul_left A hbase
      have hh : p * ((p + 1) * (t + 1)) < A * (f * t + p + 1) :=
        Nat.lt_of_lt_of_le hs hl
      rw [← Nat.mul_assoc] at hh
      omega
    have hfeq : f = p + 1 := by
      apply Classical.byContradiction
      intro hno
      have hlt : p + 1 < f := by omega
      have hs := Nat.mul_lt_mul_of_pos_right hlt (show 0 < t by omega)
      have hstrict : (p + 1) * (t + 1) < f * t + p + 1 := by
        rw [Nat.mul_add, Nat.mul_one]
        omega
      have hh := Nat.mul_lt_mul_of_pos_left hstrict (show 0 < p by omega)
      rw [← Nat.mul_assoc] at hh
      rw [hAeq] at heq
      omega
    exact ⟨hAeq, hfeq⟩
  · rintro ⟨rfl, rfl⟩
    rw [Nat.mul_assoc]
    congr 1

/-- Orbit counts dividing both the fiber size and the factorial quotient
collapse to one when those two numbers are coprime. -/
theorem kernel_orbit_collapse {c t F : Nat}
    (hct : c ∣ t) (hcF : c ∣ F) (hg : Nat.gcd t F = 1) : c = 1 := by
  have hd := Nat.dvd_gcd hct hcF
  exact Nat.eq_one_of_dvd_one (hg ▸ hd)

/-- A constant cross-fiber defect z with p*z=p is exactly one. -/
theorem cross_defect_one {p z : Nat} (hp : 1 ≤ p) (hz : p * z = p) : z = 1 := by
  by_cases hz0 : z = 0
  · simp only [hz0, Nat.mul_zero] at hz
    omega
  · apply Classical.byContradiction
    intro hno
    have hbig : 1 < z := by omega
    have hh := Nat.mul_lt_mul_of_pos_left hbig (show 0 < p by omega)
    simp only [Nat.mul_one] at hh
    omega

/-- The common-neighbor parameter of the cross-complement vanishes when
the fiber size exceeds p. -/
theorem common_neighbor_zero {p t lam : Nat}
    (hp : 1 ≤ p) (ht : p < t)
    (hcap : p * (t - 1) * lam ≤ p * (p - 1)) : lam = 0 := by
  apply Classical.byContradiction
  intro hno
  have hlam : 1 ≤ lam := by omega
  have hpt : p ≤ t - 1 := by omega
  have hfirst := Nat.mul_le_mul_left p hpt
  have hsecond : p * (t - 1) ≤ p * (t - 1) * lam := by
    simpa only [Nat.mul_one] using Nat.mul_le_mul_left (p * (t - 1)) hlam
  have hlast : p * (p - 1) < p * p :=
    Nat.mul_lt_mul_of_pos_left (by omega) (by omega)
  omega

/-- Linear triples on twelve boundary points cannot support twelve T
labels once T is at least six. -/
theorem twelve_linear_triples_exclusion {T : Nat}
    (hT : 6 ≤ T) (hpacking : 12 * T ≤ 66) : False := by
  omega

/-- The remaining overlapping-label capacity is impossible for T≥13
when each label multiplicity is at most half the fiber size. -/
theorem twelve_overlap_exclusion {T mu : Nat}
    (hT : 13 ≤ T) (hmultiplicity : 2 * mu ≤ T) (hcapacity : T ≤ mu + 6) : False := by
  omega

/-- Reflexive transitive closure of a relation, represented by finite paths. -/
inductive Path {V : Type} (R : V → V → Prop) : V → V → Prop
  | refl (x : V) : Path R x x
  | edge {x y : V} (h : R x y) : Path R x y
  | append {x y z : V} (h₁ : Path R x y) (h₂ : Path R y z) : Path R x z

/-- The local two-step condition makes equality-or-adjacency transitive. -/
theorem equality_or_edge_transitive {V : Type} {R : V → V → Prop}
    (hsym : ∀ x y, R x y → R y x)
    (hcommon : ∀ x y z, x ≠ y → R x z → R y z → R x y)
    (x y z : V) (hxy : x = y ∨ R x y) (hyz : y = z ∨ R y z) :
    x = z ∨ R x z := by
  classical
  rcases hxy with hxy | hxy
  · subst y
    exact hyz
  · rcases hyz with hyz | hyz
    · subst z
      exact Or.inr hxy
    · by_cases hxz : x = z
      · exact Or.inl hxz
      · exact Or.inr (hcommon x z y hxz hxy (hsym y z hyz))

/-- Every finite path has equal or adjacent endpoints, so every path
component of the symmetric relation is complete. -/
theorem paths_are_cliques {V : Type} {R : V → V → Prop}
    (hsym : ∀ x y, R x y → R y x)
    (hcommon : ∀ x y z, x ≠ y → R x z → R y z → R x y)
    {x y : V} (hpath : Path R x y) : x = y ∨ R x y := by
  induction hpath with
  | refl x => exact Or.inl rfl
  | edge h => exact Or.inr h
  | append h₁ h₂ ih₁ ih₂ =>
    exact equality_or_edge_transitive hsym hcommon _ _ _ ih₁ ih₂

/-- In the irreflexive case, adjacency is precisely membership in the
same path component together with distinctness. -/
theorem adjacency_iff_same_component {V : Type} {R : V → V → Prop}
    (hsym : ∀ x y, R x y → R y x)
    (hirr : ∀ x, ¬ R x x)
    (hcommon : ∀ x y z, x ≠ y → R x z → R y z → R x y)
    (x y : V) : R x y ↔ Path R x y ∧ x ≠ y := by
  constructor
  · intro hxy
    refine ⟨Path.edge hxy, ?_⟩
    intro heq
    subst y
    exact hirr x hxy
  · rintro ⟨hpath, hne⟩
    rcases paths_are_cliques hsym hcommon hpath with heq | hedge
    · exact False.elim (hne heq)
    · exact hedge

#print axioms order_lower_bound
#print axioms order_equality_iff
#print axioms kernel_orbit_collapse
#print axioms cross_defect_one
#print axioms common_neighbor_zero
#print axioms twelve_linear_triples_exclusion
#print axioms twelve_overlap_exclusion
#print axioms equality_or_edge_transitive
#print axioms paths_are_cliques
#print axioms adjacency_iff_same_component
end MinimumOrderRigidity91
