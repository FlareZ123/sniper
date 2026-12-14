import Std

/-! Rational cores of the equal-area/perimeter rigidity arguments.
The real triangle correspondence uses the Euclidean cosine and area laws
in prose; it is not asserted as an end-to-end Lean geometry theorem. -/
namespace ExtremalAngle27

theorem common_angle_sum (u v a b c d L k : Rat)
    (hL : 0 < L) (hp : a*b = c*d)
    (hu : u = a+b) (hv : v = c+d)
    (h₁ : (L-u)*(L-u) = u*u-2*a*b*(1+k))
    (h₂ : (L-v)*(L-v) = v*v-2*c*d*(1+k)) : u = v := by
  grind

theorem unordered_pair (a b c d : Rat)
    (hs : a+b=c+d) (hp : a*b=c*d) :
    (a=c ∧ b=d) ∨ (a=d ∧ b=c) := by
  have h : (a-c)*(a-d)=0 := by grind
  grind

theorem isosceles_factor (s x y : Rat) :
    x*x*(s-2*x)-y*y*(s-2*y) =
      (x-y)*(s*(x+y)-2*(x*x+x*y+y*y)) := by grind

theorem three_positive_isosceles_impossible (s x y z : Rat)
    (hx : 0 < x) (hy : 0 < y) (hz : 0 < z)
    (hxy : x ≠ y) (hyz : y ≠ z) (hxz : x ≠ z)
    (h₁ : x*x*(s-2*x)=y*y*(s-2*y))
    (h₂ : y*y*(s-2*y)=z*z*(s-2*z)) : False := by
  have hf₁ := isosceles_factor s x y
  have hf₂ := isosceles_factor s y z
  have he₁ : s*(x+y)=2*(x*x+x*y+y*y) := by
    have h : (x-y)*(s*(x+y)-2*(x*x+x*y+y*y))=0 := by grind
    grind
  have he₂ : s*(y+z)=2*(y*y+y*z+z*z) := by
    have h : (y-z)*(s*(y+z)-2*(y*y+y*z+z*z))=0 := by grind
    grind
  have hf : (x-z)*(s-2*(x+y+z))=0 := by grind
  have hs : s=2*(x+y+z) := by
    grind
  have h : x*y+z*x+z*y=0 := by grind
  have hxy' : 0 < x*y := Rat.mul_pos hx hy
  have hzx : 0 < z*x := Rat.mul_pos hz hx
  have hzy : 0 < z*y := Rat.mul_pos hz hy
  grind

-- Pure pair-counting algebra: r is the number of isosceles classes,
-- at most two. Every scalene class consumes three distinct corner/facet
-- pairs and an isosceles one at least one pair.
theorem pair_count_bound (m r C : Nat) (hr : r ≤ 2) (hm : r ≤ m)
    (hc : 3*(m-r)+r ≤ C) : 3*m ≤ C+4 := by omega

theorem midpoint_area_defect (B₁ B₂ s₁ s₂ : Rat) :
    (B₁*B₁*s₂+B₂*B₂*s₁)*(s₁+s₂)-(B₁+B₂)*(B₁+B₂)*s₁*s₂ =
      (B₁*s₂-B₂*s₁)*(B₁*s₂-B₂*s₁) := by grind

theorem equal_area_height_width (B₁ B₂ s₁ s₂ : Rat)
    (_hB₁ : 0 < B₁) (hB₂ : 0 < B₂) (hs₁ : 0 < s₁) (_hs₂ : 0 < s₂)
    (hA : B₁*B₁*s₂=B₂*B₂*s₁) (hH : B₁*s₂=B₂*s₁) : B₁=B₂ ∧ s₁=s₂ := by
  have hh : (B₁-B₂)*(B₂*s₁)=0 := by grind
  have hp : 0 < B₂*s₁ := Rat.mul_pos hB₂ hs₁
  have he : B₁=B₂ := by grind
  have hf : B₂*(s₂-s₁)=0 := by grind
  grind

theorem slope_cauchy_defect (a b : Rat) :
    (1+a*a)*(1+b*b)-(1+a*b)*(1+a*b)=(a-b)*(a-b) := by grind

theorem facet_count_bound (m r F : Nat) (hr : r ≤ 2) (hm : r ≤ m)
    (hc : 3*(m-r)+2*r ≤ F) : 3*m ≤ F+2 := by omega

#print axioms midpoint_area_defect
#print axioms equal_area_height_width
#print axioms slope_cauchy_defect
#print axioms facet_count_bound
#print axioms common_angle_sum
#print axioms unordered_pair
#print axioms isosceles_factor
#print axioms three_positive_isosceles_impossible
#print axioms pair_count_bound
end ExtremalAngle27
