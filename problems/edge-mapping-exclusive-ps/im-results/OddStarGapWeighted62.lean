import Lean

namespace OddStarGapWeighted62

-- A group of c good leaves, after the single path consumes p,
-- has either no cycle remainder or at least three remaining leaves.
def admissible (c p : Int) : Prop := 0 ≤ p ∧ p ≤ c ∧ (p = c ∨ p ≤ c-3)

-- If the two interior alternating groups have capacities four or
-- five and almost equal path counts, either both are full or neither.
-- This is the one-hole, even-order path case.
theorem even_path_full_pair (a b p q : Int)
    (ha : a = 4 ∨ a = 5) (hb : b = 4 ∨ b = 5)
    (hp : admissible a p) (hq : admissible b q)
    (h1 : p ≤ q+1) (h2 : q ≤ p+1)
    (hf : p = a ∨ q = b) : p = a ∧ q = b := by
  unfold admissible at hp hq
  omega

-- For an odd path the A-count is l and B-count l-1+x, x<=2.
-- With capacities four/five the full-group parity is again impossible.
theorem odd_path_full_pair (a b l x : Int)
    (ha : a = 4 ∨ a = 5) (hb : b = 4 ∨ b = 5)
    (hl : 2 ≤ l) (hx : 0 ≤ x ∧ x ≤ 2)
    (hp : admissible a l) (hq : admissible b (l-1+x))
    (hf : l = a ∨ l-1+x = b) : l = a ∧ l-1+x = b := by
  unfold admissible at hp hq
  omega

-- Two holes in one group, capacity three at A: the only possibility
-- has l=3, x=0, the full group A and two occurrences in B.
theorem capacity_three_A (l x : Int)
    (hl : 2 ≤ l) (hx : 0 ≤ x ∧ x ≤ 2)
    (hp : admissible 3 l) (hq : admissible 5 (l-1+x)) :
    l = 3 ∧ x = 0 := by
  unfold admissible at hp hq
  omega

-- Capacity three at B gives l=2, x=2; then the sole three-leaf
-- remainder at A cannot be paired with another three-leaf remainder.
theorem capacity_three_B (l x : Int)
    (hl : 2 ≤ l) (hx : 0 ≤ x ∧ x ≤ 2)
    (hp : admissible 5 l) (hq : admissible 3 (l-1+x)) :
    l = 2 ∧ x = 2 := by
  unfold admissible at hp hq
  omega

-- With three bad leaves, if the only path alternates without a
-- boundary anomaly, equal path counts require a full group and a
-- different group with at least three remaining vertices. The only
-- possible capacities are two and five, leaving a lone remainder 3.
theorem three_hole_alternating (a b p : Int)
    (ha : 2 ≤ a ∧ a ≤ 5) (hb : 2 ≤ b ∧ b ≤ 5)
    (hp : p = a) (hq : p ≤ b-3) : a = 2 ∧ b = 5 ∧ p = 2 := by omega

-- The weighted charge uses e for external slots, u for all slots.
-- b and c mark r=1 vertices with e=0 and e<=1 respectively.
theorem vertex_weight (r u e b c : Int)
    (hr : 0 ≤ r) (hu : 0 ≤ u) (he : 0 ≤ e) (heu : e ≤ u)
    (hb : 0 ≤ b) (hc : 0 ≤ c)
    (h0 : r = 0 → 4 ≤ u ∧ e = u)
    (h1 : r = 1 → 4 ≤ u ∧ (e = 0 → 1 ≤ b) ∧ (e ≤ 1 → 1 ≤ c))
    (h2 : r = 2 → 2 ≤ u ∧ (u = 2 → 2 ≤ e) ∧ (u = 3 → False))
    (h3 : r = 3 → 2 ≤ u ∧ (u = 2 → 1 ≤ e) ∧ (u = 3 → False))
    (h4 : r = 4 → 2 ≤ u) :
    20 ≤ 4*r+3*u+3*e+3*b+c := by
  by_cases e0 : r = 0
  · obtain ⟨h,h'⟩ := h0 e0; omega
  by_cases e1 : r = 1
  · obtain ⟨h,hb',hc'⟩ := h1 e1
    by_cases hz : e = 0
    · have := hb' hz
      have := hc' (by omega)
      omega
    by_cases hone : e = 1
    · have := hc' (by omega)
      omega
    omega
  by_cases e2 : r = 2
  · obtain ⟨h,h',h''⟩ := h2 e2
    by_cases h3 : u = 2
    · have := h' h3; omega
    by_cases h4 : u = 3
    · exact False.elim (h'' h4)
    omega
  by_cases e3 : r = 3
  · obtain ⟨h,h',h''⟩ := h3 e3
    by_cases h2 : u = 2
    · have := h' h2; omega
    by_cases h3 : u = 3
    · exact False.elim (h'' h3)
    omega
  by_cases e4 : r = 4
  · have := h4 e4; omega
  omega

-- A k=1 center has q=4 residual leaves. At most one of them
-- can have all three other leaves pointing to it: two such leaves
-- would exhaust the outgoing slots of the two remaining leaves,
-- leaving their mutual K4 edge unoriented. The finite arc check is
-- in the prose proof. High-deficit centers have at most 2q internal
-- directed arcs, hence at most 2q/4 four-arc or 2q/3 three-arc charges.
theorem high_deficit_capacity (k q b c : Int)
    (hk : 2 ≤ k) (hq : q ≤ 4*k) (hb : 4*b ≤ 2*q)
    (hc : 3*c ≤ 2*q) : b ≤ 4*(k-1) ∧ 3*(c-k) ≤ 10*(k-1) := by omega

-- Sum the vertex charges. E=K-unsat is the excess deficit.
-- B<=4E, 3C<=3K+10E follow from the preceding local capacities.
theorem weighted_global (n S R U X B C Q Z K E m D : Int)
    (hS : 20*S ≤ 4*R+3*U+3*X+3*B+C)
    (hR : R ≤ Q) (hU : U ≤ 2*Q) (hX : X ≤ Z)
    (hQ : Q ≤ 4*K) (hZ : 2*Q+Z ≤ 10*K)
    (hB : B ≤ 4*E) (hC : 3*C ≤ 3*K+10*E)
    (hE : E = K-(n-S)) (he : 0 ≤ E)
    (hK : K = D*n-2*m) : 134*m ≤ 67*(D*n)-20*n := by omega

#print axioms even_path_full_pair
#print axioms odd_path_full_pair
#print axioms capacity_three_A
#print axioms capacity_three_B
#print axioms three_hole_alternating
#print axioms vertex_weight
#print axioms high_deficit_capacity
#print axioms weighted_global
end OddStarGapWeighted62
