import Std

set_option autoImplicit false

namespace ForestCodimAgent32

-- The arithmetic consequence of two compatible bounds on a weighted sum.
-- All the weights here are represented as positive-denominator rationals;
-- clearing them is performed in the integer lemmas below.
theorem tailCutoff (target cap tail actual : Rat)
    (hActual : actual <= cap + tail) (hGap : cap + tail < target) :
    actual < target := by
  grind

-- For the universal codimension claim, the coarse geometric-series
-- upper bound at C=3 is ((l-2)*(l-1)+3)/(l*(l-1)).
theorem primitive_three_bound (l : Int) (hl : 3 <= l) :
    (l-2)*(l-1)+3 < l*(l-1) := by
  have h : 0 < 2*(l-1)-3 := by omega
  calc
    (l-2)*(l-1)+3 = l*(l-1) - (2*(l-1)-3) := by grind
    _ < l*(l-1) := by omega

-- Individual-scale deficit bounds for I=6, l=3, T=1:
-- gap=1/6. At scales 3, 9 the respective capacities are 1, 5.
theorem scale3_deficit (D : Int) (h : 2*(1-D) <= 1) : 1 <= D := by omega

theorem scale9_deficit (D : Int) (h : 2*(5-D) <= 3) : 4 <= D := by omega

-- Independent block constraints: evaluating any relation among the
-- rows L*1_B-a_B*1 at an outside vertex and at one vertex of each
-- disjoint block proves every coefficient zero.
theorem independent_rows {h : Nat} (L S : Int) (c : Fin h -> Int)
    (hL : 0 < L) (outside : S = 0)
    (inside : forall i, L * c i - S = 0) : forall i, c i = 0 := by
  intro i
  have hi : L * c i = 0 := by have := inside i; omega
  exact (Int.mul_eq_zero.mp hi).resolve_left (by omega)

-- Fixed total mass then uniquely determines one pivot mass per block.
theorem pivot_unique (L M a x y A : Int) (hL : 0 < L)
    (hx : L * (x+A) = a*M) (hy : L * (y+A) = a*M) : x = y := by
  have h : L * (x-y) = 0 := by
    rw [Int.mul_sub]
    rw [Int.mul_add] at hx hy
    omega
  have := (Int.mul_eq_zero.mp h).resolve_left (by omega)
  omega

-- Saturation at scale 3: two positive block-mass units, total < 3.
theorem scale3_masses (a b : Nat) (ha : 1 <= a) (hb : 1 <= b)
    (hs : a+b < 3) : a = 1 /\ b = 1 := by omega

-- If five blocks are required at scale 9 and all have positive mass,
-- at most three mass units remain above their mandatory unit minima.
theorem scale9_budget (a b c d e extra : Nat)
    (ha : 1 <= a) (hb : 1 <= b) (hc : 1 <= c)
    (hd : 1 <= d) (he : 1 <= e)
    (hs : a+b+c+d+e+extra < 9) : extra <= 3 := by omega

end ForestCodimAgent32

#print axioms ForestCodimAgent32.tailCutoff
#print axioms ForestCodimAgent32.primitive_three_bound
#print axioms ForestCodimAgent32.scale3_deficit
#print axioms ForestCodimAgent32.scale9_deficit
#print axioms ForestCodimAgent32.independent_rows
#print axioms ForestCodimAgent32.pivot_unique
#print axioms ForestCodimAgent32.scale3_masses
#print axioms ForestCodimAgent32.scale9_budget
