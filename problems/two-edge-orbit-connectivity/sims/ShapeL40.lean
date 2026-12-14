import Std

/-!
# The equality obstruction for shape-(L) atoms

Independent formalization by Agent 40 of the equality step in Agent 124's
manuscript, exact source blob cfcc43684a335ba8df7ec792833b8fa6cf9be048.

Scope: this file proves the elementary atom-counting inequality and its rigid
equality case, proves a graph-theoretic obstruction using actual finite simple
graphs and their automorphisms, and combines them into a conditional strict
atom bound. It does NOT formalize vertex connectivity, the source paper's atom
theorems, the existence of the atom parameters, or extraction of the indexed
clique/fiber model from those theorems. Those remaining inputs are explicit
hypotheses of `strict_atom_bound`, not axioms, and the conclusion is not among
the hypotheses. The degree-13 theorem is outside this file's scope.

The graph is finite because its vertices are `Fin n`. `WInvariant` refers to
EVERY uncolored graph automorphism; no smaller colored subgroup is substituted
for the full automorphism group. Edges are unoriented: transitivity permits
both possible endpoint orders.
-/

namespace ShapeL40

structure FiniteSimpleGraph (n : Nat) where
  adj : Fin n → Fin n → Prop
  symmetric : ∀ x y, adj x y → adj y x
  loopless : ∀ x, ¬ adj x x

structure Automorphism {n : Nat} (G : FiniteSimpleGraph n) where
  map : Fin n → Fin n
  inv : Fin n → Fin n
  leftInverse : ∀ x, inv (map x) = x
  rightInverse : ∀ x, map (inv x) = x
  adjacency : ∀ x y, G.adj (map x) (map y) ↔ G.adj x y

def WInvariant {n : Nat} (G : FiniteSimpleGraph n) (W : Fin n → Prop) : Prop :=
  ∀ (f : Automorphism G) x, W (f.map x) ↔ W x

def CommonW {n : Nat} (G : FiniteSimpleGraph n) (W : Fin n → Prop)
    (x y : Fin n) : Prop :=
  ∃ w, W w ∧ G.adj x w ∧ G.adj y w

def InternalEdgeTransitive {n : Nat} (G : FiniteSimpleGraph n)
    (W : Fin n → Prop) : Prop :=
  ∀ x y u v,
    ¬ W x → ¬ W y → ¬ W u → ¬ W v →
    G.adj x y → G.adj u v →
    ∃ f : Automorphism G,
      (f.map x = u ∧ f.map y = v) ∨
      (f.map x = v ∧ f.map y = u)

/-- A clique, indexed by k fibers of t points, with distinct W-hubs.
    `crossing` says exactly that each indexed vertex has one W-neighbor. -/
structure CliqueFibers {n : Nat} (G : FiniteSimpleGraph n)
    (W : Fin n → Prop) (k t : Nat) where
  point : Fin k → Fin t → Fin n
  hub : Fin k → Fin n
  pointInjective : ∀ i j s q,
    point i s = point j q → i = j ∧ s = q
  hubInjective : ∀ i j, hub i = hub j → i = j
  pointOutsideW : ∀ i s, ¬ W (point i s)
  hubInW : ∀ i, W (hub i)
  complete : ∀ i s j q, (i ≠ j ∨ s ≠ q) →
    G.adj (point i s) (point j q)
  crossing : ∀ i s w, W w →
    (G.adj (point i s) w ↔ w = hub i)

theorem commonW_symm {n : Nat} (G : FiniteSimpleGraph n)
    (W : Fin n → Prop) {x y : Fin n} (h : CommonW G W x y) :
    CommonW G W y x := by
  rcases h with ⟨w, hw, hx, hy⟩
  exact ⟨w, hw, hy, hx⟩

theorem commonW_image {n : Nat} (G : FiniteSimpleGraph n)
    (W : Fin n → Prop) (hW : WInvariant G W) (f : Automorphism G)
    {x y : Fin n} (h : CommonW G W x y) :
    CommonW G W (f.map x) (f.map y) := by
  rcases h with ⟨w, hw, hx, hy⟩
  exact ⟨f.map w, (hW f w).mpr hw,
    (f.adjacency x w).mpr hx, (f.adjacency y w).mpr hy⟩

/-- The mathematical obstruction: same-fiber and different-fiber clique edges
    cannot lie in one orbit of the full graph automorphism group. -/
theorem uniform_clique_obstruction (n k t : Nat)
    (G : FiniteSimpleGraph n) (W : Fin n → Prop)
    (hk : 2 ≤ k) (ht : 2 ≤ t) (hW : WInvariant G W)
    (M : CliqueFibers G W k t) :
    ¬ InternalEdgeTransitive G W := by
  let i0 : Fin k := ⟨0, by omega⟩
  let i1 : Fin k := ⟨1, by omega⟩
  let j0 : Fin t := ⟨0, by omega⟩
  let j1 : Fin t := ⟨1, by omega⟩
  have hi : i0 ≠ i1 := by
    intro h
    have hv : (0 : Nat) = 1 := congrArg Fin.val h
    omega
  have hj : j0 ≠ j1 := by
    intro h
    have hv : (0 : Nat) = 1 := congrArg Fin.val h
    omega
  have edgeSame : G.adj (M.point i0 j0) (M.point i0 j1) :=
    M.complete i0 j0 i0 j1 (Or.inr hj)
  have edgeDifferent : G.adj (M.point i0 j0) (M.point i1 j0) :=
    M.complete i0 j0 i1 j0 (Or.inl hi)
  have commonSame : CommonW G W (M.point i0 j0) (M.point i0 j1) := by
    exact ⟨M.hub i0, M.hubInW i0,
      (M.crossing i0 j0 (M.hub i0) (M.hubInW i0)).mpr rfl,
      (M.crossing i0 j1 (M.hub i0) (M.hubInW i0)).mpr rfl⟩
  have noCommonDifferent :
      ¬ CommonW G W (M.point i0 j0) (M.point i1 j0) := by
    intro h
    rcases h with ⟨w, hw, hx, hy⟩
    have hx' : w = M.hub i0 := (M.crossing i0 j0 w hw).mp hx
    have hy' : w = M.hub i1 := (M.crossing i1 j0 w hw).mp hy
    exact hi (M.hubInjective i0 i1 (hx'.symm.trans hy'))
  intro htrans
  rcases htrans (M.point i0 j0) (M.point i0 j1)
      (M.point i0 j0) (M.point i1 j0)
      (M.pointOutsideW i0 j0) (M.pointOutsideW i0 j1)
      (M.pointOutsideW i0 j0) (M.pointOutsideW i1 j0)
      edgeSame edgeDifferent with ⟨f, hmap⟩
  have mapped := commonW_image G W hW f commonSame
  rcases hmap with hmap | hmap
  · rcases hmap with ⟨hx, hy⟩
    rw [hx, hy] at mapped
    exact noCommonDifferent mapped
  · rcases hmap with ⟨hx, hy⟩
    rw [hx, hy] at mapped
    exact noCommonDifferent (commonW_symm G W mapped)

/-- The inequality |A| b ≥ d uses only r < |A| and d = r+b. -/
theorem elementary_boundary_bound (a b r d : Nat)
    (ha : 1 ≤ a) (hb : 1 ≤ b) (hr : r < a) (hd : d = r + b) :
    d ≤ a * b := by
  obtain ⟨x, hx⟩ : ∃ x : Nat, a = x + 1 := ⟨a - 1, by omega⟩
  obtain ⟨y, hy⟩ : ∃ y : Nat, b = y + 1 := ⟨b - 1, by omega⟩
  rw [hx] at hr
  rw [hy] at hd
  rw [hx, hy]
  simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]
  omega

/-- Equality in the counting inequality forces external degree one and an
    atom of size d with internal degree d-1. -/
theorem atom_rigidity (a b r d : Nat)
    (ha : 2 ≤ a) (hb : 1 ≤ b) (hr : r < a)
    (hd : d = r + b) (hab : a * b = d) :
    b = 1 ∧ r + 1 = a ∧ a = d := by
  have hb1 : b = 1 := by
    by_cases h : b = 1
    · exact h
    · have hb2 : 2 ≤ b := by omega
      obtain ⟨x, hx⟩ : ∃ x : Nat, a = x + 2 := ⟨a - 2, by omega⟩
      obtain ⟨y, hy⟩ : ∃ y : Nat, b = y + 2 := ⟨b - 2, by omega⟩
      rw [hx] at hr
      rw [hy] at hd
      rw [hx, hy] at hab
      simp only [Nat.add_mul, Nat.mul_add] at hab
      omega
  have had : a = d := by simpa only [hb1, Nat.mul_one] using hab
  exact ⟨hb1, by omega, had⟩

theorem positive_right_multiplication (x y t : Nat)
    (hxy : x < y) (ht : 1 ≤ t) : x * t < y * t := by
  obtain ⟨z, hz⟩ : ∃ z : Nat, y = x + (z + 1) :=
    ⟨y - x - 1, by omega⟩
  rw [hz]
  simp only [Nat.add_mul, Nat.one_mul]
  omega

/-- Conditional local form of the manuscript's strict inequality κ ≥ k+1.

    The external graph-theoretic inputs are transparent:
    * the atom parameters and their two double-counting identities;
    * invariance of W and transitivity of all internal U-edges;
    * `extract`, which realizes the equality-rigid atom as the explicit finite
      clique/fiber model above.

    The file proves all arithmetic and orbit-obstruction steps from these
    inputs. Deriving these inputs from the source's atom theory, and relating
    `c` to graph vertex connectivity, remain outside this formalization. -/
theorem strict_atom_bound (n a b r d c k t : Nat)
    (G : FiniteSimpleGraph n) (W : Fin n → Prop)
    (ha : 2 ≤ a) (hb : 1 ≤ b) (hr : r < a)
    (hd : d = r + b) (hboundary : a * b = c * t)
    (hdegree : d = k * t) (hc : c < d) (hk : 2 ≤ k) (ht : 1 ≤ t)
    (hW : WInvariant G W) (htrans : InternalEdgeTransitive G W)
    (extract : b = 1 → r + 1 = a → a = d →
      Nonempty (CliqueFibers G W k t)) :
    k + 1 ≤ c := by
  have hcount : d ≤ a * b :=
    elementary_boundary_bound a b r d (by omega) hb hr hd
  have hkc : k ≤ c := by
    by_cases h : k ≤ c
    · exact h
    · have hmul := positive_right_multiplication c k t (by omega) ht
      omega
  by_cases heq : c = k
  · have hab : a * b = d := by
      calc
        a * b = c * t := hboundary
        _ = k * t := by rw [heq]
        _ = d := hdegree.symm
    rcases atom_rigidity a b r d ha hb hr hd hab with ⟨hb1, hra, had⟩
    have ht2 : 2 ≤ t := by
      by_cases ht1 : t = 1
      · rw [ht1, Nat.mul_one] at hdegree
        omega
      · omega
    rcases extract hb1 hra had with ⟨M⟩
    exact False.elim (uniform_clique_obstruction n k t G W hk ht2 hW M htrans)
  · omega

end ShapeL40
