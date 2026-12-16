import Lean

/- Scalar inequalities for resistance-weighted cactus surgery. The graph
   flow averaging, pruning and application of bounded edits are analytic. -/
namespace NBCactusSurgery10

theorem variance_pair (a b : Rat) :
    (a+b)^2 <= 2*(a^2+b^2) := by
  by_cases hab : b <= a
  · have h := Rat.mul_nonneg (show 0 <= a-b by grind) (show 0 <= a-b by grind)
    grind
  · have h := Rat.mul_nonneg (show 0 <= b-a by grind) (show 0 <= b-a by grind)
    grind

theorem energy_shift (R x delta : Rat) :
    (R+1)*(R*delta^2+(x+delta)^2)-R*x^2 = ((R+1)*delta+x)^2 := by grind

theorem degree_den (d c : Rat) (hd : 4 <= d) (hc : 2*c <= d) :
    8 <= d*(d-c) := by
  have h := Rat.mul_nonneg (show 0 <= d-4 by grind) (show 0 <= d by grind)
  have h' := Rat.mul_nonneg (show 0 <= d by grind) (show 0 <= d-2*c by grind)
  grind

theorem omitted_degree (d c l : Rat) (_hd : c < d) (hl : 0 <= l) (hlc : l <= c) :
    0 <= l*(d-l)-l*(d-c) := by
  have h := Rat.mul_nonneg hl (show 0 <= c-l by grind)
  grind

theorem cycle_cubic_pair (s r : Rat) (hs : 3*s <= 1) (hr : 1 <= 6*r) :
    3*s <= 2*(s+r) := by grind

theorem cycle_one_cubic (s r : Rat) (hs : s <= 2/3) (hr : 1/6 <= r) :
    5*s <= 4*(s+r) := by grind

theorem cycle_non_cubic (q u v : Rat) (hq : q < 1/2) (hu : u <= 1/8) (hv : v <= 1/8) :
    u+v < (1-q)/2 := by grind

theorem cycle_mixed_margin (q u v : Rat) (hq : q <= 2/5) (hu : u <= 1/6) (hv : v <= 1/8) :
    u+v+1/120 <= (1-q)/2 := by grind

theorem parallel_payment (u v f : Rat) (hu : u <= 1/6) (hv : v <= 1/6) (hf : 1/6 <= f) :
    1/12 <= f+1/4-u-v := by grind

theorem prune_leaf (d : Rat) (hd : 2 <= d) :
    2 <= d*(d-1) := by
  have h := Rat.mul_nonneg (show 0 <= d-2 by grind) (show 0 <= d+1 by grind)
  grind

#print axioms variance_pair
#print axioms energy_shift
#print axioms degree_den
#print axioms omitted_degree
#print axioms cycle_cubic_pair
#print axioms cycle_one_cubic
#print axioms cycle_non_cubic
#print axioms cycle_mixed_margin
#print axioms parallel_payment
#print axioms prune_leaf
end NBCactusSurgery10
