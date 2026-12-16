import Std

set_option warningAsError true
set_option linter.unusedVariables false

namespace SiegelStrip73

-- A d-ary mixed average of the two ends of a bounded vertical
-- log-section lies strictly inside the section (denominators cleared).
theorem verticalMean (d a b : Rat) (hd : 1 < d) (hab : a < b) :
    d*a < (d-1)*a+b /\ (d-1)*a+b < d*b := by
  have h := Rat.mul_pos (show 0 < d-1 by grind) (show 0 < b-a by grind)
  grind

-- The inverse branch of F applied to Fcal(c,z,...,z), in a log chart,
-- is an affine contraction toward a lift u of log(1+c).
theorem affineCenter (d v w u : Rat)
    (h : d*w = (d-1)*v+u) :
    d*(w-u) = (d-1)*(v-u) := by grind

-- Pure rational version of the convexity fact used for an infinite strip:
-- a positive concave function on the whole line must be constant.
-- No differentiability or boundedness above is needed.
def Concave (f : Rat -> Rat) : Prop :=
  forall x y t : Rat, 0 <= t -> t <= 1 ->
    (1-t)*f x+t*f y <= f ((1-t)*x+t*y)

theorem concaveNotIncreasing (f : Rat -> Rat)
    (hn : forall x, 0 <= f x) (hc : Concave f) (x y : Rat) : f y <= f x := by
  by_cases h : f y <= f x
  · exact h
  exfalso
  have hxy : f x < f y := by grind
  have hx := hn x
  have hy := hn y
  have hy1 : 0 < f y+1 := by grind
  let t := (f x+1)/(f y+1)
  have ht0 : 0 < t := by
    dsimp [t]
    apply (Rat.lt_div_iff hy1).2
    grind
  have ht1 : t < 1 := by
    dsimp [t]
    apply (Rat.div_lt_iff hy1).2
    grind
  have htEq : t*(f y+1) = f x+1 := Rat.div_mul_cancel (by grind)
  have htPos : 0 < 1-t := by grind
  have htProd : f x < t*f y := by grind
  let z := (x-t*y)/(1-t)
  have hz : z*(1-t) = x-t*y := Rat.div_mul_cancel (by grind)
  have hcomb : (1-t)*z+t*y = x := by grind
  have hpos := Rat.mul_nonneg (show 0 <= 1-t by grind) (hn z)
  have hh := hc z y t (by grind) (by grind)
  rw [hcomb] at hh
  grind

theorem concaveNonnegativeConstant (f : Rat -> Rat)
    (hn : forall x, 0 <= f x) (hc : Concave f) (x y : Rat) : f x = f y := by
  have h1 := concaveNotIncreasing f hn hc x y
  have h2 := concaveNotIncreasing f hn hc y x
  grind

-- If the width is constant, a convex lower edge and concave upper edge
-- force both edges to be affine (here expressed by equality in Jensen).
def Convex (f : Rat -> Rat) : Prop :=
  forall x y t : Rat, 0 <= t -> t <= 1 ->
    f ((1-t)*x+t*y) <= (1-t)*f x+t*f y

theorem constantWidthAffine (l u : Rat -> Rat) (W : Rat)
    (hl : Convex l) (hu : Concave u) (hW : forall x, u x = l x+W)
    (x y t : Rat) (ht0 : 0 <= t) (ht1 : t <= 1) :
    l ((1-t)*x+t*y) = (1-t)*l x+t*l y := by
  have h1 := hl x y t ht0 ht1
  have h2 := hu x y t ht0 ht1
  rw [hW, hW, hW] at h2
  grind

-- The transverse strip coordinate is y-s*x. At the left end the
-- logarithmic map has derivative tending to -d, multiplying vertical
-- separation by d; any separation dt with d*dt>W violates strip width.
theorem stripExpansion (d dt W s dx dy e : Rat) (h : W+e < d*dt)
    (herr : dy-s*dx <= -d*dt+e) : W < -(dy-s*dx) := by grind

theorem stripExpansionExact (d dt W s x1 y1 x2 y2 : Rat)
    (hd : 1 < d) (hdt : W < d*dt)
    (hx : x2-x1=0) (hy : y2-y1 = -d*dt) :
    W < (y1-s*x1)-(y2-s*x2) := by grind

-- The finite averaging IFS leaves strict margin for robust Rouché
-- coverage and contraction of the larger disk.
theorem coverageMargins (d r e1 e2 e3 : Rat) (hd : 0 < d) (hr : 0 < r)
    (h1 : d*e1 <= r/8) (h2 : d*e2 <= r/8) (h3 : d*e3 <= r/4) :
    d*(e1+e2+e3) < r := by grind

theorem largeDiskMargin (r : Rat) (hr : 0 < r) :
    (6/5)*r+(3/4)*(8*r) < 8*r := by grind

-- The cardioid multiplier map is starlike: after multiplying by
-- |d+mu|^2, its log derivative has real numerator
-- d*(d-r^2-(d-1)*x), where r=|mu| and x=Re mu.
theorem starlikeNumerator (d r x : Rat) (hd : 1 < d)
    (hr0 : 0 <= r) (hr1 : r < 1) (hx : x <= r) :
    0 < d-r*r-(d-1)*x := by
  have h1 := Rat.mul_pos (show 0 < 1-r by grind) (show 0 < d+r by grind)
  have h2 := Rat.mul_nonneg (show 0 <= d-1 by grind) (show 0 <= r-x by grind)
  grind

#print axioms starlikeNumerator
#print axioms verticalMean
#print axioms affineCenter
#print axioms concaveNotIncreasing
#print axioms concaveNonnegativeConstant
#print axioms constantWidthAffine
#print axioms stripExpansion
#print axioms stripExpansionExact
#print axioms coverageMargins
#print axioms largeDiskMargin

end SiegelStrip73
