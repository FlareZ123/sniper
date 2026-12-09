import Std.Tactic

/- Arithmetic and logical core of the regular/quadratic-extension theorem.
   Algebraic-geometric incidence dimension and actual vector-space bridges
   are proved in the accompanying manuscript, not asserted as Lean axioms. -/
namespace C55Regular37

-- A constructible family of pairwise disjoint d-planes has the stated
-- determinantal dimension bound; this checks its two incidence consequences.
theorem incidence_bounds (m d b : Nat) (hd : 2 ≤ d) (hm : 2*d ≤ m)
    (hb : b + 2*d ≤ m+1) : b+d-1 ≤ m-2 ∧ b+d-2 ≤ m-3 := by
  omega

theorem unique_large_block (m d : Nat) (hd : 2 ≤ d) (hp : d < m) :
    d-1 ≤ m-2 ∧ d-2 ≤ m-3 := by omega

-- For a quadratic extension, a nonzero F-subspace of a K-line is either
-- an F-line or the whole K-line. The next statement isolates the numerical
-- step, not the underlying equality of subspaces at equal dimension.
theorem quadratic_line_dimension (b : Nat) (positive : 0 < b) (upper : b ≤ 2)
    (notFull : b ≠ 2) : b = 1 := by omega

-- Largest K-subspace inside a codimension-one F-subspace of a K-space.
-- z is its K-dimension; the intersection of two F-hyperplanes has
-- F-codimension at most two, and the proper K-space has positive codimension.
theorem quadratic_hyperplane_core (m z : Nat) (proper : z < m)
    (intersectionBound : 2*m ≤ 2*z+2) : z+1=m := by omega

-- Generic descent, with the geometric choices exposed as hypotheses.
-- A nonzero x with K-block inside span_K X gives its F-block in X whenever
-- the intersection of W with span_K X is X. For the other case, a generic
-- K-line and non-K-stability give the F-line case.
theorem descend_partition {P : Type} (X Y W U0 : P → Prop)
    (B KBlock KLine FLine : P → P → Prop)
    (nonzero : P → Prop)
    (inW : ∀ x y, B x y → W y)
    (inKBlock : ∀ x y, B x y → KBlock x y)
    (intersect : ∀ y, W y → Y y → X y)
    (lineInX : ∀ x y, X x → FLine x y → X y)
    (smallBlock : ∀ x, ¬ U0 x → (∀ y, KBlock x y ↔ KLine x y) →
        ∀ y, B x y → FLine x y)
    (choice : (∃ x, nonzero x ∧ X x ∧ (∀ y, KBlock x y → Y y)) ∨
        (∃ x, nonzero x ∧ X x ∧ ¬ U0 x ∧ (∀ y, KBlock x y ↔ KLine x y))) :
    ∃ x, nonzero x ∧ X x ∧ ∀ y, B x y → X y := by
  rcases choice with ⟨x, hn, hx, hc⟩ | ⟨x, hn, hx, hu, hc⟩
  · exact ⟨x, hn, hx, fun y hb => intersect y (inW x y hb) (hc y (inKBlock x y hb))⟩
  · exact ⟨x, hn, hx, fun y hb => lineInX x y hx (smallBlock x hu hc y hb)⟩

-- If all F-blocks have a common dimension >= 2 and a generic K-block
-- is a K-line of F-dimension at most two, the common dimension is two.
theorem spread_dimension (d e : Nat) (hd : 2 ≤ d) (he : e ≤ 2) (hb : d ≤ e) :
    d=2 ∧ e=2 := by omega

-- In the nonfree saturated rank argument a minimum block-dependent
-- space has K-dimension c >= 3, and a K-cocircuit cuts it in t=1 or 2.
-- The F-quotient contains enough dimensions for the pivot lift.
theorem block_lift_capacity (c t : Nat) (hc : 3 ≤ c) (ht : 1 ≤ t) (ht' : t ≤ 2) :
    c-1 ≤ 2*(c-t) := by omega

-- In a free quadratic field reduction, any F-dependent U of F-dimension
-- u > k = dim_K KU has nonzero intersection with theta U by dimension.
theorem theta_intersection (u k v : Nat) (hd : k < u)
    (dimFormula : 2*u ≤ 2*k+v) : 0 < v := by omega

-- If a loopless rank-one flat has maximal possible dimension and the
-- opposite minimal cocircuit rank is l, the geometric patch constructs
-- a hyperplane H disjoint from A whose dimension exceeds dim A^perp.
-- This is the numerical contradiction used in the supplemental theorem.
theorem maximal_block_obstruction (R S l a p h : Nat)
    (ha : a+l=S+1) (hp : p+a=R+S) (hh : h+l+1=R+S)
    (big : 2*l < S) (disjoint : h ≤ p) : False := by omega

-- Two distinct minimum-rank flats meeting nontrivially can be cut to
-- circuits with intersection one unless their sum dimension is small.
-- This checks the rearrangement of the dimension threshold.
theorem opposite_minimum_intersection (a b k l t : Nat)
    (ha : k < a) (hb : l < b) (forced : a+b ≤ k+l+t) :
    a-k+b-l ≤ t := by omega

#print axioms incidence_bounds
#print axioms unique_large_block
#print axioms quadratic_line_dimension
#print axioms quadratic_hyperplane_core
#print axioms descend_partition
#print axioms spread_dimension
#print axioms block_lift_capacity
#print axioms theta_intersection
#print axioms maximal_block_obstruction
#print axioms opposite_minimum_intersection
end C55Regular37
