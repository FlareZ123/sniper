import Lean

open Lean.Grind

section Ring
variable {R : Type} [CommRing R]

-- Insert an unused anchor into a matching edge; the other factor is untouched.
theorem anchorInsert (a b u c d : R) :
    (a-b)*(c-d) = (a-u)*(c-d) - (b-u)*(c-d) := by grind

-- Repair an omitted cross difference using two allowed two-edge products.
theorem crossRepair (u v a t : R) :
    (u-a)*(v-t) - (u-t)*(v-a) = (u-v)*(a-t) := by grind

-- Exchange one exterior endpoint of a two-anchor product.
theorem anchoredExchange (z x y w : R) :
    (z-x)*(z-y) - (z-x)*(z-w) = (z-x)*(w-y) := by grind

-- The only exterior vertex without an anchor neighbor can be eliminated.
theorem missingAnchor (z t y w : R) :
    (z-t)*(y-w) = (z-y)*(t-w) - (z-w)*(t-y) := by grind

-- Swapping two used vertices changes a matching by a marked-pair product.
theorem swapUsed (u v a b : R) :
    (u-a)*(v-b) - (v-a)*(u-b) = (u-v)*(a-b) := by grind

-- The reciprocal-coordinate reduction for two internal exterior edges.
theorem reciprocalPair (a b c d ai bi ci di : R)
    (ha : a*ai = 1) (hb : b*bi = 1) (hc : c*ci = 1) (hd : d*di = 1) :
    (a*b*c*d)*(ai-bi)*(ci-di) = (b-a)*(d-c) := by
  have h1 : (a*b)*(ai-bi) = b-a := by grind
  have h2 : (c*d)*(ci-di) = d-c := by grind
  calc
    (a*b*c*d)*(ai-bi)*(ci-di) = ((a*b)*(ai-bi))*((c*d)*(ci-di)) := by grind
    _ = (b-a)*(d-c) := by rw [h1,h2]
end Ring

-- If the two residual cliques have no cross edge, the anchor pair has a
-- common neighbor in T. This is the numerical bound for delta = 1 or 2.
theorem commonNeighborBound (r delta l m : Nat)
    (hr : 3 <= r) (hd1 : 1 <= delta) (hd2 : delta <= 2)
    (hl : r + delta <= l + 1) (hm : r + delta <= m + 1) :
    r + 2 < l + m := by omega

-- A proper dual flat of rank q leaves at least r+delta-q neighbors in T.
theorem outsideFlatCount (r d delta q n : Nat)
    (h : r + delta <= n + q) (hT : n <= r + d) :
    r + d - n <= d - delta + q := by omega

-- For rank two, a rank-one class cannot hide two exterior vertices.
theorem rankTwoClass (r n : Nat) (h : r+1 <= n) :
    r+2 < n+2 := by omega

#print axioms anchorInsert
#print axioms crossRepair
#print axioms anchoredExchange
#print axioms missingAnchor
#print axioms swapUsed
#print axioms reciprocalPair
#print axioms commonNeighborBound
#print axioms outsideFlatCount
#print axioms rankTwoClass
