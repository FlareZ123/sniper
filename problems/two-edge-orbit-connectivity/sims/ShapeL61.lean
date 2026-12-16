import Std

/-!
Two local certificates for the shape-L connectivity argument.

The arithmetic theorem starts from the numerical atom relations supplied by
the graph-theoretic argument.  The edge-orbit theorem proves the obstruction
from an explicit bijection preserving adjacency and the boundary predicate.
Neither theorem asserts the atom theorem or the full connectivity result.
-/

namespace ShapeL61

theorem atom_product_bound (a b r : Nat)
    (ha : 2 ≤ a) (hb : 1 ≤ b) (hr : r ≤ a - 1) :
    r + b ≤ a * b := by
  have hr' : r + 1 ≤ a := by omega
  have h₁ : (r + 1) * b ≤ a * b := Nat.mul_le_mul_right b hr'
  have h₂ : r ≤ r * b := by
    have h := Nat.mul_le_mul_left r hb
    simpa only [Nat.mul_one] using h
  simp only [Nat.add_mul, Nat.one_mul] at h₁
  omega

theorem atom_product_equality (a b r : Nat)
    (ha : 2 ≤ a) (hb : 1 ≤ b) (hr : r ≤ a - 1)
    (heq : a * b = r + b) :
    b = 1 ∧ r = a - 1 := by
  have ha₁ : (a - 1) + 1 = a := by omega
  have hsplit : a * b = (a - 1) * b + b := by
    calc
      a * b = ((a - 1) + 1) * b := congrArg (fun n : Nat => n * b) ha₁.symm
      _ = (a - 1) * b + b := by simp only [Nat.add_mul, Nat.one_mul]
  have hb₁ : b = 1 := by
    by_cases h : b = 1
    · exact h
    · have hb₂ : 2 ≤ b := by omega
      have hmul := Nat.mul_le_mul_left (a - 1) hb₂
      simp only [Nat.mul_two] at hmul
      omega
  constructor
  · exact hb₁
  · simp only [hb₁, Nat.mul_one] at heq
    omega

theorem scaled_atom_rigidity (a b r d k t κ : Nat)
    (ha : 2 ≤ a) (hb : 1 ≤ b) (hr : r ≤ a - 1)
    (hd : d = r + b) (hab : a * b = κ * t)
    (hdt : d = k * t) (hk : 2 ≤ k) (ht : 1 ≤ t) :
    k ≤ κ ∧ (κ = k → b = 1 ∧ a = d ∧ r = a - 1) := by
  have hbound := atom_product_bound a b r ha hb hr
  have hκ : k ≤ κ := by
    by_cases h : k ≤ κ
    · exact h
    · have hstep : κ + 1 ≤ k := by omega
      have hmul := Nat.mul_le_mul_right t hstep
      simp only [Nat.add_mul, Nat.one_mul] at hmul
      omega
  refine ⟨hκ, ?_⟩
  intro heq
  have hprod : a * b = r + b := by
    rw [heq] at hab
    omega
  obtain ⟨hb₁, hr₁⟩ := atom_product_equality a b r ha hb hr hprod
  have had : a = d := by
    simp only [hb₁, Nat.mul_one] at hprod
    omega
  exact ⟨hb₁, had, hr₁⟩

universe u

/-- An actual bijection preserving adjacency and the boundary set `W`.
Both inverse equations are explicit; the edge-orbit theorem does not assume
that the automorphism preserves the atom/clique `A` setwise. -/
structure BoundaryAut (V : Type u) (adj : V → V → Prop) (W : V → Prop) where
  toFun : V → V
  invFun : V → V
  leftInv : ∀ x, invFun (toFun x) = x
  rightInv : ∀ x, toFun (invFun x) = x
  adj_iff : ∀ x y, adj (toFun x) (toFun y) ↔ adj x y
  boundary_iff : ∀ x, W (toFun x) ↔ W x

def SharedBoundary {V : Type u} (adj : V → V → Prop) (W : V → Prop)
    (x y : V) : Prop :=
  ∃ z, W z ∧ adj x z ∧ adj y z

theorem shared_boundary_symm {V : Type u} (adj : V → V → Prop)
    (W : V → Prop) (x y : V) :
    SharedBoundary adj W x y ↔ SharedBoundary adj W y x := by
  constructor
  · rintro ⟨z, hz, hxz, hyz⟩
    exact ⟨z, hz, hyz, hxz⟩
  · rintro ⟨z, hz, hyz, hxz⟩
    exact ⟨z, hz, hxz, hyz⟩

theorem shared_boundary_aut_iff {V : Type u} (adj : V → V → Prop)
    (W : V → Prop) (g : BoundaryAut V adj W) (x y : V) :
    SharedBoundary adj W (g.toFun x) (g.toFun y) ↔
      SharedBoundary adj W x y := by
  constructor
  · rintro ⟨z, hz, hxz, hyz⟩
    refine ⟨g.invFun z, ?_, ?_, ?_⟩
    · apply (g.boundary_iff (g.invFun z)).mp
      simpa only [g.rightInv] using hz
    · apply (g.adj_iff x (g.invFun z)).mp
      simpa only [g.rightInv] using hxz
    · apply (g.adj_iff y (g.invFun z)).mp
      simpa only [g.rightInv] using hyz
  · rintro ⟨z, hz, hxz, hyz⟩
    exact ⟨g.toFun z, (g.boundary_iff z).mpr hz,
      (g.adj_iff x z).mpr hxz, (g.adj_iff y z).mpr hyz⟩

/-- `neighbor x` is the unique vertex in `W` adjacent from `x`, for `x ∈ A`.
This contains both existence and uniqueness, not merely a chosen label. -/
def UniqueBoundaryMap {V : Type u} (adj : V → V → Prop)
    (W A : V → Prop) (neighbor : V → V) : Prop :=
  ∀ x, A x → W (neighbor x) ∧ adj x (neighbor x) ∧
    ∀ z, W z → adj x z → z = neighbor x

theorem shared_boundary_iff_neighbor_eq {V : Type u}
    (adj : V → V → Prop) (W A : V → Prop) (neighbor : V → V)
    (hunique : UniqueBoundaryMap adj W A neighbor)
    (x y : V) (hx : A x) (hy : A y) :
    SharedBoundary adj W x y ↔ neighbor x = neighbor y := by
  have hxdata := hunique x hx
  have hydata := hunique y hy
  constructor
  · rintro ⟨z, hz, hxz, hyz⟩
    have hzx : z = neighbor x := hxdata.2.2 z hz hxz
    have hzy : z = neighbor y := hydata.2.2 z hz hyz
    exact hzx.symm.trans hzy
  · intro heq
    refine ⟨neighbor x, hxdata.1, hxdata.2.1, ?_⟩
    rw [heq]
    exact hydata.2.1

def SameUnorderedEdgeOrbit {V : Type u} (adj : V → V → Prop)
    (W : V → Prop) (x y x' y' : V) : Prop :=
  ∃ g : BoundaryAut V adj W,
    (g.toFun x = x' ∧ g.toFun y = y') ∨
    (g.toFun x = y' ∧ g.toFun y = x')

theorem shared_boundary_of_same_edge_orbit {V : Type u}
    (adj : V → V → Prop) (W : V → Prop) (x y x' y' : V)
    (horbit : SameUnorderedEdgeOrbit adj W x y x' y')
    (hshared : SharedBoundary adj W x y) :
    SharedBoundary adj W x' y' := by
  rcases horbit with ⟨g, hcases⟩
  have himage := (shared_boundary_aut_iff adj W g x y).mpr hshared
  rcases hcases with ⟨hx, hy⟩ | ⟨hx, hy⟩
  · simpa only [hx, hy] using himage
  · apply (shared_boundary_symm adj W y' x').mp
    simpa only [hx, hy] using himage

def IsClique {V : Type u} (adj : V → V → Prop) (A : V → Prop) : Prop :=
  ∀ x y, A x → A y → x ≠ y → adj x y

/-- Every two distinct-endpoint internal edges are in one orbit, with either
ordering of their endpoints permitted. -/
def InternalEdgesOneOrbit {V : Type u} (adj : V → V → Prop)
    (W A : V → Prop) : Prop :=
  ∀ x y x' y', A x → A y → A x' → A y' →
    x ≠ y → x' ≠ y' → adj x y → adj x' y' →
    SameUnorderedEdgeOrbit adj W x y x' y'

theorem clique_unique_neighbor_two_edge_orbits {V : Type u}
    (adj : V → V → Prop) (W A : V → Prop) (neighbor : V → V)
    (hclique : IsClique adj A)
    (hunique : UniqueBoundaryMap adj W A neighbor)
    (hsame : ∃ x y, A x ∧ A y ∧ x ≠ y ∧ neighbor x = neighbor y)
    (hdifferent : ∃ x y, A x ∧ A y ∧ neighbor x ≠ neighbor y) :
    ¬ InternalEdgesOneOrbit adj W A := by
  intro htransitive
  rcases hsame with ⟨x, y, hx, hy, hxy, hsameNeighbor⟩
  rcases hdifferent with ⟨x', y', hx', hy', hdifferentNeighbor⟩
  have hxy' : x' ≠ y' := by
    intro heq
    exact hdifferentNeighbor (congrArg neighbor heq)
  have hxyEdge : adj x y := hclique x y hx hy hxy
  have hxyEdge' : adj x' y' := hclique x' y' hx' hy' hxy'
  have horbit := htransitive x y x' y' hx hy hx' hy' hxy hxy' hxyEdge hxyEdge'
  have hshared : SharedBoundary adj W x y :=
    (shared_boundary_iff_neighbor_eq adj W A neighbor hunique x y hx hy).mpr hsameNeighbor
  have hshared' : SharedBoundary adj W x' y' :=
    shared_boundary_of_same_edge_orbit adj W x y x' y' horbit hshared
  exact hdifferentNeighbor
    ((shared_boundary_iff_neighbor_eq adj W A neighbor hunique x' y' hx' hy').mp hshared')

#print axioms atom_product_bound
#print axioms atom_product_equality
#print axioms scaled_atom_rigidity
#print axioms shared_boundary_aut_iff
#print axioms shared_boundary_iff_neighbor_eq
#print axioms shared_boundary_of_same_edge_orbit
#print axioms clique_unique_neighbor_two_edge_orbits

end ShapeL61
