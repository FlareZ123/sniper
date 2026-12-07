import Std
namespace EllipsePentagon9
set_option maxHeartbeats 0

-- Distances are lengths (not squares). Crossing diagonals in convex position
-- have greater total length than either pair of opposite sides.
theorem outer_impossible (l m n p q h u v : Int)
    (c1 : n+l < p+u) (c2 : n+q < v+u)
    (c3 : p+m < v+h) (c4 : l+m < q+h)
    (e0 : v ≤ n ∧ n < p) (e3 : v ≤ m ∧ m < q)
    (e1 : u ≤ l ∨ q ≤ l) (e2 : h ≤ l ∨ p ≤ l)
    (e4 : u ≤ n ∨ u ≤ m ∨ h ≤ n ∨ h ≤ m) : False := by
  rcases e0 with ⟨_,_⟩
  rcases e3 with ⟨_,_⟩
  rcases e1 with e1|e1 <;> rcases e2 with e2|e2 <;>
    rcases e4 with e4|e4|e4|e4 <;> omega

theorem mixed_consequences (l m n p q h u v : Int)
    (c1 : n+q < v+u) (c2 : p+m < v+h)
    (c3 : l+m < q+h)
    (s0 : p ≤ n) (e1 : q ≤ l ∧ l < u) (s2 : h ≤ l)
    (e3 : v ≤ m ∧ m < q)
    (e4 : u ≤ n ∨ u ≤ m ∨ h ≤ n ∨ h ≤ m) :
    p < h ∧ p < l ∧ h ≤ n := by omega

-- Independent rational polynomial checks of the local minimum sign rule.
theorem normal_sign (R q B : Rat) (hR2 : 2 < R) (hR3 : R ≤ 3)
    (hq : 2*R ≤ q) (hB : B*(R+1)*q = (R-1)*q-2*R) :
    0 < B ∧ B < 1 := by
  have hpos : 0 < (R+1)*q := Rat.mul_pos (by grind) (by grind)
  have hp := Rat.mul_pos (show 0 < R-2 by grind) (show 0 < q by grind)
  have hq' := Rat.mul_nonneg (show 0 ≤ q-2*R by grind) (show 0 ≤ (1:Rat) by decide)
  have hn : 0 < (R-1)*q-2*R := by grind
  constructor
  · by_cases hb : 0 < B
    · exact hb
    have hb' := Rat.mul_nonneg (show 0 ≤ -B by grind) (show 0 ≤ (R+1)*q by grind)
    grind
  · by_cases hb : B < 1
    · exact hb
    have hb' := Rat.mul_nonneg (show 0 ≤ B-1 by grind) (show 0 ≤ (R+1)*q by grind)
    grind

theorem same_sign_min (x c B : Rat) (h : x = c*B)
    (hp : 0 < B) (h1 : B < 1) (hx : x ≤ 0) : c ≤ x := by
  have hc : c ≤ 0 := by
    by_cases hneg : c ≤ 0
    · exact hneg
    have := Rat.mul_pos (show 0 < c by grind) hp
    grind
  have hm := Rat.mul_nonneg (show 0 ≤ -c by grind) (show 0 ≤ 1-B by grind)
  grind

-- Difference of squared cross-half chord lengths. u is upper height,
-- s,t positive lower heights; multiply by s+t instead of dividing.
def F (R x u z s : Rat) := R*(x-z)*(x-z)+(u+s)*(u+s)

theorem cross_difference (R x u z s y t B : Rat)
    (hs : z*z+s*s=1) (ht : y*y+t*t=1)
    (hB : B*(s+t) = (R-1)*(s+t)-2*u) :
    (F R x u z s-F R x u y t)*(s+t) =
      (z-y)*(B*(z+y)-2*R*x)*(s+t) := by
  unfold F
  have h : (s-t)*(s+t) = (y-z)*(y+z) := by grind
  grind

theorem cross_sign (R x z y B : Rat) (hR : 0 < R)
    (hb : 0 < B) (hbR : B < R) (hzy : z < y)
    (h : B*(z+y)-2*R*x ≤ 0) :
    (z ≤ 0 → z < x) ∧ (x < 0 → z < 0 ∧ z < x) := by
  have hfirst : z ≤ 0 → z < x := by
    intro hz
    by_cases hx : z < x
    · exact hx
    have h2 := Rat.mul_nonneg (show 0 ≤ R by grind) (show 0 ≤ z-x by grind)
    have h3 := Rat.mul_pos hb (show 0 < y-z by grind)
    have h4 := Rat.mul_nonneg (show 0 ≤ R-B by grind) (show 0 ≤ -z by grind)
    grind
  refine ⟨hfirst, ?_⟩
  intro hx
  have hz : z < 0 := by
    by_cases hz' : z < 0
    · exact hz'
    have h1 := Rat.mul_pos hb (show 0 < z+y by grind)
    have h2 := Rat.mul_pos hR (show 0 < -x by grind)
    grind
  exact ⟨hz,hfirst (by grind)⟩

-- Tip separation, lower-half point v>0. The case x=0 requires equality
-- checking at R=3 and v=1; this is important for endpoint universality.
theorem tip_gap (R x u y v : Rat)
    (hR1 : 1 ≤ R) (hR3 : R ≤ 3) (hx : 0 ≤ x) (hu : 0 ≤ u)
    (hv : 0 < v) (hv1 : v ≤ 1) (hy : -1 ≤ y) (hy1 : y < 1)
    (hc : y*y+v*v=1) (hxu : 1 ≤ x+u) :
    0 ≤ 2*R*x*(1-y)+2*u*v-(R-1)*v*v := by
  have h0 := Rat.mul_nonneg (show 0 ≤ R-1 by grind) (show 0 ≤ 1-y by grind)
  have h1 := Rat.mul_nonneg (show 0 ≤ R-1 by grind) (show 0 ≤ 1-y by grind)
  have h2 := Rat.mul_nonneg (show 0 ≤ 1-y by grind) (show 0 ≤ 2*R-(R-1)*(1+y) by
    have h := Rat.mul_nonneg (show 0 ≤ R-1 by grind) (show 0 ≤ 1-y by grind)
    grind)
  have h3 := Rat.mul_nonneg (show 0 ≤ v by grind) (show 0 ≤ 2-(R-1)*v by
    have h := Rat.mul_nonneg (show 0 ≤ R-1 by grind) (show 0 ≤ 1-v by grind)
    grind)
  have h4 := Rat.mul_nonneg hx (show 0 ≤ 2*R*(1-y)-(R-1)*v*v by grind)
  have h5 := Rat.mul_nonneg hu (show 0 ≤ 2*v-(R-1)*v*v by grind)
  have h6 := Rat.mul_nonneg (show 0 ≤ x+u-1 by grind) (show 0 ≤ (R-1)*v*v by
    have h := Rat.mul_nonneg (show 0 ≤ R-1 by grind) (show 0 ≤ v by grind)
    exact Rat.mul_nonneg (by grind) (by grind))
  grind

theorem upper_difference (R x z w s t u : Rat)
    (hR : 1 < R) (hxz : z < x) (hneg : x+z < 0)
    (hw : 0 ≤ w) (hs : 0 ≤ s) (ht : 0 ≤ t) (hu : 0 ≤ u) :
    0 < (x-z)*(2*R*w-(R-1)*(x+z))+2*s*(t+u) := by
  have h1 := Rat.mul_pos (show 0 < R-1 by grind) (show 0 < -(x+z) by grind)
  have h2 := Rat.mul_nonneg (show 0 ≤ R by grind) hw
  have h3 := Rat.mul_pos (show 0 < x-z by grind) (show 0 < 2*R*w-(R-1)*(x+z) by grind)
  have h4 := Rat.mul_nonneg hs (show 0 ≤ t+u by grind)
  grind

#print axioms outer_impossible
#print axioms mixed_consequences
#print axioms normal_sign
#print axioms same_sign_min
#print axioms cross_difference
#print axioms cross_sign
#print axioms tip_gap
#print axioms upper_difference
end EllipsePentagon9
