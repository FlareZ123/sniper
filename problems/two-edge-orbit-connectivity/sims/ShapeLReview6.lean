import Std

/-!
Agent 6 review support for the shape-(L) equality argument.
Theorems below prove the all-parameter arithmetic rigidity and the actual
graph-automorphism obstruction from unique outside neighbors. Atom theory,
the extraction of the numerical parameters from a graph, and the source's
vertex-connectivity theorems remain explicitly analytic dependencies.
-/

namespace ShapeLReview6

theorem atom_edge_lower (a b r d : Nat) (ha : 2 ≤ a) (hb : 1 ≤ b)
    (hr : r < a) (hd : d = r + b) : d ≤ a * b := by
  have hfactor := Nat.mul_le_mul_left (a - 1) hb
  have hsplit : a * b = (a - 1) * b + b := by
    calc
      a * b = (a - 1 + 1) * b := by rw [Nat.sub_add_cancel (by omega)]
      _ = (a - 1) * b + b := by simp [Nat.add_mul]
  simp only [Nat.mul_one] at hfactor
  omega

theorem atom_equality_rigidity (a b r d : Nat) (ha : 2 ≤ a) (hb : 1 ≤ b)
    (hr : r < a) (hd : d = r + b) (he : a * b = d) :
    b = 1 ∧ a = d ∧ r + 1 = a := by
  have hsplit : a * b = (a - 1) * b + b := by
    calc
      a * b = (a - 1 + 1) * b := by rw [Nat.sub_add_cancel (by omega)]
      _ = (a - 1) * b + b := by simp [Nat.add_mul]
  have hb1 : b = 1 := by
    by_cases h : b = 1
    · exact h
    · have hb2 : 2 ≤ b := by omega
      have hfactor := Nat.mul_le_mul_left (a - 1) hb2
      omega
  subst b
  simp only [Nat.mul_one] at he
  omega

theorem atom_block_lower (a b r d k t κ : Nat)
    (ha : 2 ≤ a) (hb : 1 ≤ b) (hr : r < a) (hd : d = r + b)
    (ht : 0 < t) (hdegree : d = k * t) (hcount : a * b = κ * t) :
    k ≤ κ := by
  have h := atom_edge_lower a b r d ha hb hr hd
  rw [hdegree, hcount] at h
  exact Nat.le_of_mul_le_mul_right h ht

theorem atom_block_equality (a b r d k t κ : Nat)
    (ha : 2 ≤ a) (hb : 1 ≤ b) (hr : r < a) (hd : d = r + b)
    (hdegree : d = k * t) (hcount : a * b = κ * t) (heq : κ = k) :
    b = 1 ∧ a = d ∧ r + 1 = a := by
  apply atom_equality_rigidity a b r d ha hb hr hd
  rw [hcount, heq, ← hdegree]

theorem deficient_equality_fiber_size (d k t κ : Nat)
    (hdegree : d = k * t) (hdef : κ < d) (heq : κ = k) : 2 ≤ t := by
  cases t with
  | zero => simp at hdegree; omega
  | succ t =>
    cases t with
    | zero => simp at hdegree; omega
    | succ t => omega

universe u
variable {V : Type u}

/-- A graph automorphism preserving the distinguished outside vertex orbit W.
Both inverse identities are included, even though only forward preservation
is needed by the obstruction below. -/
structure OuterAut (Adj : V → V → Prop) (W : V → Prop) where
  toFun : V → V
  invFun : V → V
  left_inv : ∀ v, invFun (toFun v) = v
  right_inv : ∀ v, toFun (invFun v) = v
  adjacent : ∀ v w, Adj (toFun v) (toFun w) ↔ Adj v w
  outside : ∀ v, W (toFun v) ↔ W v

def CommonOuter (Adj : V → V → Prop) (W : V → Prop) (v w : V) : Prop :=
  ∃ z, W z ∧ Adj v z ∧ Adj w z

theorem common_outer_symm (Adj : V → V → Prop) (W : V → Prop) (v w : V)
    (h : CommonOuter Adj W v w) : CommonOuter Adj W w v := by
  rcases h with ⟨z, hz, hv, hw⟩
  exact ⟨z, hz, hw, hv⟩

theorem common_outer_map {Adj : V → V → Prop} {W : V → Prop}
    (g : OuterAut Adj W) (v w : V) (h : CommonOuter Adj W v w) :
    CommonOuter Adj W (g.toFun v) (g.toFun w) := by
  rcases h with ⟨z, hz, hv, hw⟩
  exact ⟨g.toFun z, (g.outside z).2 hz,
    (g.adjacent v z).2 hv, (g.adjacent w z).2 hw⟩

/-- Orbit equivalence of undirected edges, allowing either endpoint order. -/
def SameEdgeOrbit (Adj : V → V → Prop) (W : V → Prop)
    (v w x y : V) : Prop :=
  ∃ g : OuterAut Adj W,
    (g.toFun v = x ∧ g.toFun w = y) ∨ (g.toFun v = y ∧ g.toFun w = x)

theorem common_outer_orbit_invariant {Adj : V → V → Prop} {W : V → Prop}
    (v w x y : V) (h : SameEdgeOrbit Adj W v w x y)
    (hc : CommonOuter Adj W v w) : CommonOuter Adj W x y := by
  rcases h with ⟨g, h | h⟩
  · have hm := common_outer_map g v w hc
    simpa only [h.1, h.2] using hm
  · have hm := common_outer_map g v w hc
    have hm' : CommonOuter Adj W y x := by simpa only [h.1, h.2] using hm
    exact common_outer_symm Adj W y x hm'

def InternalEdgeTransitive (Adj : V → V → Prop) (W A : V → Prop) : Prop :=
  ∀ v w x y, A v → A w → A x → A y → Adj v w → Adj x y →
    SameEdgeOrbit Adj W v w x y

/-- A clique with a unique outside neighbor at each vertex cannot be a single
edge orbit if its neighbor map has both a collision and two distinct values.
This is the actual graph obstruction used in the equality case. -/
theorem unique_outer_clique_obstruction
    (Adj : V → V → Prop) (W A : V → Prop) (f : V → V)
    (hclique : ∀ v w, A v → A w → v ≠ w → Adj v w)
    (hex : ∀ v, A v → W (f v) ∧ Adj v (f v))
    (honly : ∀ v z, A v → W z → Adj v z → z = f v)
    (hsame : ∃ v w, A v ∧ A w ∧ v ≠ w ∧ f v = f w)
    (hdiff : ∃ x y, A x ∧ A y ∧ f x ≠ f y) :
    ¬ InternalEdgeTransitive Adj W A := by
  intro htrans
  rcases hsame with ⟨v, w, hv, hw, hvw, hfw⟩
  rcases hdiff with ⟨x, y, hx, hy, hxy⟩
  have hxyv : x ≠ y := by intro h; subst y; exact hxy rfl
  have hc : CommonOuter Adj W v w := by
    refine ⟨f v, (hex v hv).1, (hex v hv).2, ?_⟩
    rw [hfw]
    exact (hex w hw).2
  have horbit := htrans v w x y hv hw hx hy
    (hclique v w hv hw hvw) (hclique x y hx hy hxyv)
  rcases common_outer_orbit_invariant v w x y horbit hc with ⟨z, hz, hxz, hyz⟩
  exact hxy ((honly x z hx hz hxz).symm.trans (honly y z hy hz hyz))

#print axioms atom_edge_lower
#print axioms atom_equality_rigidity
#print axioms atom_block_lower
#print axioms atom_block_equality
#print axioms deficient_equality_fiber_size
#print axioms common_outer_orbit_invariant
#print axioms unique_outer_clique_obstruction

end ShapeLReview6
