import Std

/-! Rational kernels for the three-hole sharpness construction.
Compactness, star-shapedness, and real convex support are proved in prose. -/
namespace PlanarSharpThreshold54

/-- The nonadjacent holes are separated by a guard hole. Its left endpoint
lies below every possible midpoint, and its right endpoint is g below
 the maximum possible midpoint. The exact projected witness interval
has radius g. -/
theorem guard_projection (l1 r1 l2 r2 l3 r3 g s : Rat)
    (hl : l2 < (l1+l3)/2) (hm : r2 = (r1+r3)/2-g)
    (hg : 0 <= g) (hw1 : 2*g < r1-l1) (hw3 : 2*g < r3-l3) :
    (exists x : Rat, ¬ (l2 < x /\ x < r2) /\
      l1 < x-s /\ x-s < r1 /\ l3 < x+s /\ x+s < r3) <->
    r2-r1 < s /\ s < r3-r2 := by
  constructor
  · rintro ⟨x, hn, h1, h2, h3, h4⟩
    have hx : l2 < x := by grind
    have hr : r2 <= x := by grind
    grind
  · rintro ⟨hs1, hs2⟩
    exact ⟨r2, by grind⟩

/-- A retained midpoint of the extreme holes lies in the guard's right
neighbor, because the whole midpoint range lies between l2 and l3. -/
theorem midpoint_location (l1 r1 l2 l3 r3 x s : Rat)
    (hlo : l2 < (l1+l3)/2) (hhi : (r1+r3)/2 < l3)
    (h1 : l1 < x-s) (h2 : x-s < r1)
    (h3 : l3 < x+s) (h4 : x+s < r3) : l2 < x /\ x < l3 := by grind

/-- All ordering and thickness estimates follow from these conservative
bounds on the moving endpoints. The quantitative margin pays for both
nonadjacent guard witnesses. -/
theorem hole_budget (q k r1 r2 r3 a1 g : Rat)
    (hq : 0 < q) (hq2 : q < 1/100) (hk : k = q/100)
    (ha : 4 <= a1) (ha2 : a1 <= 4+6*k)
    (h1 : 4 <= r1) (h1b : r1 <= a1)
    (h2 : 6+6*q-k <= r2) (h2b : r2 <= 6+6*q+8*k)
    (h3 : 8+12*q <= r3) (h3b : r3 <= 8+12*q+10*k)
    (hg : 0 <= g) (hgb : g <= k) (hm : (r1+r3)/2 = r2+g) :
    3 < 4-q /\ 2*g < r1-(4-q) /\ 2 <= a1+2-r1 /\
    a1+2 < r2 /\ 2 < 8+7*q-r2 /\ 2*g < r3-(8+7*q) /\
    r3 < 9 /\ a1+2 < ((4-q)+(8+7*q))/2 /\ (r1+r3)/2 < 8+7*q := by grind

/-- In each adjacent pair the half-difference upper endpoint is the
smallest upper bound in the projected witness formula. -/
theorem adjacent_budget (q k r1 r2 r3 a1 : Rat)
    (hq : 0 < q) (hq2 : q < 1/100) (hk : k = q/100)
    (ha : 4 <= a1) (ha2 : a1 <= 4+6*k)
    (h1 : 4 <= r1) (h1b : r1 <= a1)
    (h2 : 6+6*q-k <= r2) (h2b : r2 <= 6+6*q+8*k)
    (h3 : 8+12*q <= r3) (h3b : r3 <= 8+12*q+10*k) :
    (r2-(4-q))/2 < 2 /\ (r3-(a1+2))/2 < 2 := by grind

/-- At the final height the adjacent witness intervals overlap; their
union has lower endpoint 1 and upper endpoint t-1. -/
theorem final_overlap (q k a1 t : Rat)
    (hq : 0 < q) (hq2 : q < 1/100) (hk : k = q/100)
    (ha : 4 <= a1) (ha2 : a1 <= 4+6*k)
    (ht : 2+6*q <= t) (ht2 : t <= 2+6*q+3*k) :
    1 < (8+7*q-a1-t)/2 /\
    (8+7*q-a1-t)/2 < (a1+t-(4-q))/2 /\
    (a1+t-(4-q))/2 < t-1 := by grind

/-- A moving guard radius bounded by the distance to the closed profile
never produces a forbidden witness centered at an allowed point. -/
theorem safe_gap (a b rho s : Rat) (hlo : a-rho < s)
    (hhi : s < a+rho) (hsep : rho <= max (a-b) (b-a)) : s ≠ b := by
  intro h; subst s
  simp only [Rat.max_def] at hsep
  split at hsep <;> grind

/-- A strictly inward cap chord can have only its two endpoints in the
source. Just below the chord its forward translate exceeds the cap and
its backward translate exceeds the global horizontal bound. -/
theorem chord_witness (w w0 cap outer : Rat)
    (hstrict : w < w0) (hback : outer < 2*w-cap) :
    cap < w0+cap-w /\ outer < w0+w-cap := by grind

#print axioms guard_projection
#print axioms midpoint_location
#print axioms hole_budget
#print axioms adjacent_budget
#print axioms final_overlap
#print axioms safe_gap
#print axioms chord_witness
end PlanarSharpThreshold54
