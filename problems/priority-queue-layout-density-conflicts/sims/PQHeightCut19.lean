import Std

namespace PQHeightCut19
abbrev Color := Fin 3

-- At a crossing a < s < c < d in anchor order, s reaches c and
-- a reaches s. With height(a) < height(c), s sees a or c.
theorem sees_endpoint (a s c : Nat) (hac : a < c) : a < s ∨ s < c := by omega

theorem third_unique (p q u v : Color)
    (hpq : p ≠ q) (hup : u ≠ p) (huq : u ≠ q)
    (hvp : v ≠ p) (hvq : v ≠ q) : u = v := by
  have h := (show ∀ p q u v : Color,
    p ≠ q → u ≠ p → u ≠ q → v ≠ p → v ≠ q → u = v from by decide)
  exact h p q u v hpq hup huq hvp hvq

-- Inside a selected height interval, both endpoint colors are excluded.
theorem interval_constant (p q u v : Color) (hpq : p ≠ q)
    (h1 : u ≠ p) (h2 : u ≠ q) (h3 : v ≠ p) (h4 : v ≠ q) : u = v :=
  third_unique p q u v hpq h1 h2 h3 h4

-- Two distinct colors in an uncovered cell force its common neighbors
-- to have one color. This kills every edge having a neighbor in the set.
theorem common_neighbors_constant (p q u v : Color) (hpq : p ≠ q)
    (h1 : u ≠ p) (h2 : u ≠ q) (h3 : v ≠ p) (h4 : v ≠ q) : u = v :=
  third_unique p q u v hpq h1 h2 h3 h4

-- Alternating witness p,q,p in increasing height: an endpoint sees
-- both colors. These are literal inequalities of the grounded-L model.
theorem alternating_witness (a c b1 b2 b3 : Nat)
    (hac : a < c) (h12 : b1 < b2) (h23 : b2 < b3) :
    (a < b2 ∧ a < b3) ∨ (b1 < c ∧ b2 < c) := by omega

-- The median branches use monotonicity of the two neighborhoods.
theorem median_left (a s t : Nat) (h : a < s) (hst : s ≤ t) : a < t := by omega

theorem median_right (c s t : Nat) (h : s < c) (hts : t ≤ s) : t < c := by omega

-- A proper greedy interval-cover chain has every other interval disjoint.
theorem alternating_cover_disjoint (l1 r1 l3 r3 : Nat)
    (h : r1 < l3) : ¬ (l1 ≤ r3 ∧ l3 ≤ r1) := by omega

-- Rank tracks: if a potential reverse defect would force a rank increase,
-- equal-rank same-color nonadjacent pairs dominate toward the left.
theorem reverse_track {V : Type} (x rank : V → Nat) (adj : V → V → Prop)
    (defect : ∀ w u v, x w < x u → x u < x v → ¬ adj u v →
       adj w v → ¬ adj w u → rank u < rank v)
    (w u v : V) (hwu : x w < x u) (huv : x u < x v)
    (hn : ¬ adj u v) (hr : rank u = rank v) (hwv : adj w v) : adj w u := by
  classical
  apply Classical.byContradiction
  intro h
  have hd := defect w u v hwu huv hn hwv h
  omega

-- Under the literal geometric edge predicate, decreasing height tracks
-- allow the earliest stored vertex to replace every later one.
theorem geometric_reverse (xw xu xv rw hw hu hv : Nat)
    (hwu : xw < xu) (huv : xu < xv) (hreach : xv < rw)
    (hheight : hw < hv) (htrack : hv ≤ hu) : xu < rw ∧ hw < hu := by omega

-- Conversely, a left-neighbor defect implies a forward height comparison.
theorem reverse_defect_height (xw xu xv rw hw hu hv : Nat)
    (huv : xu < xv) (hreach : xv < rw) (hheight : hw < hv)
    (hnon : ¬ (xu < rw ∧ hw < hu)) : hu < hv := by omega

#print axioms sees_endpoint
#print axioms third_unique
#print axioms interval_constant
#print axioms common_neighbors_constant
#print axioms alternating_witness
#print axioms median_left
#print axioms median_right
#print axioms alternating_cover_disjoint
#print axioms reverse_track
#print axioms geometric_reverse
#print axioms reverse_defect_height
end PQHeightCut19
