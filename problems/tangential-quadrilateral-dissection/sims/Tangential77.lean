import Std

/- Scalar algebra shadows for the analytic pentagon radius-balance lemma.
The proofs of angular and continuity claims remain in the manuscript. -/
namespace Tangential77

theorem blocker_polynomial (a b c m n : Rat) :
    let L := a+b+2*m
    (b+m)*(a+c+2*n)^2+(a+m)*(b+c)^2-
      (a+m)*(b+m)*L-L*(m+c)^2 =
      4*(b*c*(a+m)-(b+m)*(m-n)*(m+n+a+c)) := by
  dsimp
  grind

theorem mixed_corner (m c d e : Rat) :
    (c+m)*((m+d)^2+(e-m)^2-(d+e)^2)-
      2*(e-m)*((m-d)*(c+m)+2*m*d) =
      -4*m*(e-m)*(c+d+m) := by grind

theorem bary_variance (a b c m u v : Rat) (h : u+v=1) :
    u*(a+b)^2+v*(c+b)^2-(u*(a+m)^2+v*(c+m)^2) =
      (b-m)*(2*(u*a+v*c)+b+m) := by grind

theorem blocker_lower (a b c m : Rat)
    (ha : 1 ≤ a) (hb : 1 ≤ b) (hc : 1 ≤ c) (hm : 0 ≤ m) :
    b+m ≤ b*c*(a+m) := by
  have h1 : 0 ≤ b-1 := by grind
  have h2 := Rat.mul_nonneg h1 hm
  have h3 : 0 ≤ c-1 := by grind
  have h4 : 0 ≤ a+m := by grind
  have h5 := Rat.mul_nonneg h3 h4
  have h6 : 0 ≤ b := by grind
  have h7 := Rat.mul_nonneg h6 h5
  have h8 : 0 ≤ a-1 := by grind
  have h9 := Rat.mul_nonneg h6 h8
  grind

theorem variance_bound (a c b m u v : Rat)
    (ha : a ≤ 9/8) (hc : c ≤ 9/8) (hb : b ≤ 9/8)
    (hm : 1 ≤ m) (hmb : m ≤ b) (hu : 0 ≤ u) (hv : 0 ≤ v) (hs : u+v=1) :
    (b-m)*(2*(u*a+v*c)+b+m) ≤ 9/16 := by
  have h1 : 0 ≤ 9/8-a := by grind
  have h2 : 0 ≤ 9/8-c := by grind
  have h3 := Rat.mul_nonneg hu h1
  have h4 := Rat.mul_nonneg hv h2
  have h5 : u*a+v*c ≤ 9/8 := by grind
  have h6 : 0 ≤ b-m := by grind
  have h7 : 0 ≤ 9/2-(2*(u*a+v*c)+b+m) := by grind
  have h8 := Rat.mul_nonneg h6 h7
  have h9 : 0 ≤ 1/8-(b-m) := by grind
  have h10 := Rat.mul_nonneg h9 (show (0:Rat) ≤ 9/2 by grind)
  grind

theorem small_gap_no_block (a c m n : Rat)
    (ha : a ≤ 9/8) (hc : c ≤ 9/8)
    (hm : m ≤ 3/8) (hn : 0 ≤ n) (hnm : n ≤ m) :
    (m-n)*(m+n+a+c) < 1 := by
  have hm0 : 0 ≤ m := by grind
  have h1 : 0 ≤ 3/8-m := by grind
  have h2 : 0 ≤ 3/8+m := by grind
  have h3 := Rat.mul_nonneg h1 h2
  have h4 := Rat.mul_nonneg hn hn
  have h5 : 0 ≤ m-n := by grind
  have h6 : 0 ≤ 9/4-a-c := by grind
  have h7 := Rat.mul_nonneg h5 h6
  have h8 : 0 ≤ 3/8-(m-n) := by grind
  have h9 := Rat.mul_nonneg h8 (show (0:Rat) ≤ 9/4 by grind)
  grind

theorem four_spoke (r x y z u v w : Rat)
    (h1 : u=r+x) (h2 : v=u+y+x) (h3 : w=v+z+y) (h4 : w=r-z) :
    x+y+z=0 ∧ u=r+x ∧ v=r+x-z ∧ w=r-z := by grind

theorem first_offset (q d r x : Rat)
    (h : q-2*d*x+x*x=(r+x)*(r+x)) :
    2*(d+r)*x=q-r*r := by grind

theorem last_offset (q d r z : Rat)
    (h : q-2*d*z+z*z=(r-z)*(r-z)) :
    2*(d-r)*z=q-r*r := by grind

#print axioms blocker_polynomial
#print axioms mixed_corner
#print axioms bary_variance
#print axioms blocker_lower
#print axioms variance_bound
#print axioms small_gap_no_block
#print axioms four_spoke
#print axioms first_offset
#print axioms last_offset
end Tangential77
