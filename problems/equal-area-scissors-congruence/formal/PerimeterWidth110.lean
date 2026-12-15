import Std

/-! Independent scalar verification for the sharp half-perimeter chord width.
Normalized semiperimeter is 1. The Euclidean law of cosines, real square roots,
boundary geometry, and the real Archimedean scaling argument remain in the
accompanying analytic proof. These rational algebra lemmas are universal, not
finite numerical tests. -/
namespace PerimeterWidth110

/-- In a normalized nondegenerate triangle with sorted sides a >= b >= c,
    both sides incident to the smallest angle exceed half the semiperimeter. -/
theorem sorted_sides (a b c : Rat) (hs : a+b+c=2)
    (hab : b <= a) (hbc : c <= b) (ha : a < 1) :
    2/3 <= a ∧ 1/2 < b ∧ 1/2 < a := by
  grind

/-- The cosine of the angle between a and b is at least 1/2,
    using the polynomial form of the law of cosines. -/
theorem smallest_angle_cosine (a b c C : Rat) (hc : 0 < c)
    (hbc : c <= b) (hab : b <= a)
    (hlaw : 2*a*b*C = a^2+b^2-c^2) : 1/2 <= C := by
  have hb : 0 < b := by grind
  have ha : 0 < a := by grind
  have hcb : 0 <= (b-c)*(b+c) := Rat.mul_nonneg (by grind) (by grind)
  have hab' : 0 <= a*(a-b) := Rat.mul_nonneg (Rat.le_of_lt ha) (by grind)
  have habpos : 0 < 2*a*b := Rat.mul_pos (Rat.mul_pos (by decide) ha) hb
  by_cases h : 1/2 <= C
  · exact h
  · have hh : C < 1/2 := by grind
    have hlt := Rat.mul_lt_mul_of_pos_left hh habpos
    grind

/-- Squared normalized chord joining points at distances x, 1-x from a vertex. -/
def F (C x : Rat) : Rat := x^2+(1-x)^2-2*C*x*(1-x)

theorem center_value (C : Rat) : F C (1/2) = (1-C)/2 := by
  simp only [F]
  grind

theorem vertex_increment (C x : Rat) :
    F C x - F C (1/2) = 2*(1+C)*(x-1/2)^2 := by
  simp only [F]
  grind

/-- The normalized squared length increases by at least 1/12
    from the centered cut to the endpoint on a longest side. -/
theorem squared_width (a C : Rat) (ha : 2/3 <= a) (hC : 1/2 <= C) :
    F C a - F C (1/2) >= 1/12 := by
  rw [vertex_increment]
  have hx : 1/6 <= a-1/2 := by grind
  have hsq : 1/36 <= (a-1/2)^2 := by
    have hprod : 0 <= (a-1/2-1/6)*(a-1/2+1/6) :=
      Rat.mul_nonneg (by grind) (by grind)
    grind
  have hleft : 3 <= 2*(1+C) := by grind
  have hmul := Rat.mul_le_mul_of_nonneg_right hleft (show 0 <= (a-1/2)^2 by grind)
  grind

/-- A sharp root-gap comparison, expressed without a square root operation.
    Any nonnegative d satisfying d+d^2 <= 1/12 is a certified width.
    The same argument over the reals gives d = sqrt(1/3)-1/2. -/
theorem root_gap (m M d : Rat) (_hm : 0 <= m) (hM : 0 <= M)
    (hsmall : m^2 <= 1/4) (hinc : 1/12 <= M^2-m^2)
    (hd : 0 <= d) (hdcrit : d+d^2 <= 1/12) : d <= M-m := by
  have hm' : m <= 1/2 := by
    by_cases hn : m <= 1/2
    · exact hn
    · have hpos : 0 < (m-1/2)*(m+1/2) := Rat.mul_pos (by grind) (by grind)
      grind
  by_cases hh : d <= M-m
  · exact hh
  · have hlt : M < m+d := by grind
    have hprod : 0 < (m+d-M)*(m+d+M) := Rat.mul_pos (by grind) (by grind)
    have hdmul := Rat.mul_le_mul_of_nonneg_right hm' hd
    grind

/-- Concrete nonvacuous rational bound: gap >= 1/13 of the semiperimeter,
    i.e. 1/26 of the original perimeter. The exact real constant is stronger. -/
theorem chord_width_rat (a C m M : Rat) (ha : 2/3 <= a)
    (hC : 1/2 <= C) (hm : 0 <= m) (hM : 0 <= M)
    (hmdef : m^2=F C (1/2)) (hMdef : M^2=F C a) :
    1/13 <= M-m := by
  have hcenter := center_value C
  have hinc := squared_width a C ha hC
  exact root_gap m M (1/13) hm hM (by grind) (by grind) (by grind) (by grind)

/-- Equilateral case attains the limiting square-length data exactly. -/
theorem equilateral_values : F (1/2) (1/2) = 1/4 ∧ F (1/2) (2/3) = 1/3 := by
  simp only [F]
  grind

/-- Strict monotonicity on the right half of the admissible chord interval. -/
theorem chord_monotone (C x y : Rat) (hC : 1/2 <= C)
    (hx : 1/2 <= x) (hxy : x < y) : F C x < F C y := by
  have hprod : 0 < (y-x)*(x+y-1) := Rat.mul_pos (by grind) (by grind)
  have hprod' := Rat.mul_pos (show 0 < 2*(1+C) by grind) hprod
  simp only [F]
  grind

/-- A non-equilateral sorted normalized triangle gives strict increment. -/
theorem squared_width_strict (a C : Rat) (ha : 2/3 < a) (hC : 1/2 <= C) :
    F C a - F C (1/2) > 1/12 := by
  rw [vertex_increment]
  have hprod : 0 < (a-1/2-1/6)*(a-1/2+1/6) :=
    Rat.mul_pos (by grind) (by grind)
  have hsq : 1/36 < (a-1/2)^2 := by grind
  have hleft : 3 <= 2*(1+C) := by grind
  have hmul := Rat.mul_le_mul_of_nonneg_right hleft (show 0 <= (a-1/2)^2 by grind)
  grind

/-- The vertex-to-half-boundary cut has squared length
    H^2 - 4 H yz/(y+z), where H=x+y+z. This identity is multiplied
    by y+z to avoid division; the geometric Stewart identity is analytic. -/
theorem vertex_cut_numerator (x y z : Rat) :
    (x+z)^2*z + (x+y)^2*y - y*z*(y+z) =
      (x+y+z)^2*(y+z) - 4*(x+y+z)*y*z := by
  grind

/-- Harmonic pair product is coordinatewise monotone after clearing
    the two positive denominators. -/
theorem harmonic_cross (a b c : Rat) (hab : a <= b) (hc : 0 <= c) :
    a*c*(b+c) <= b*c*(a+c) := by
  have hp : 0 <= (b-a)*c*c := Rat.mul_nonneg (Rat.mul_nonneg (by grind) hc) hc
  grind

/-- Law-of-cosines expression for the centered chord squared in tangent
    variables x,y,z, normalized by semiperimeter. -/
theorem center_tangent_identity (x y z C : Rat)
    (hlaw : 2*(y+z)*(x+z)*C=(y+z)^2+(x+z)^2-(x+y)^2) :
    2*(y+z)*(x+z)*(1-C)=4*x*y := by
  grind

/-- The chord quadratic is bounded below by the unrestricted center value;
    the center need not be in the feasible side-pair interval. -/
theorem unrestricted_center_lower (C x : Rat) (hC : -1 <= C) :
    F C (1/2) <= F C x := by
  have hsq : 0 <= (x-1/2)^2 := by
    by_cases h : 0 <= x-1/2
    · have hp := Rat.mul_nonneg h h
      grind
    · have hp : 0 <= (1/2-x)*(1/2-x) := Rat.mul_nonneg (by grind) (by grind)
      grind
  have hp : 0 <= 2*(1+C)*(x-1/2)^2 := Rat.mul_nonneg (by grind) hsq
  have he := vertex_increment C x
  grind

/-- On a closed side-pair interval the maximum is at an endpoint. -/
theorem endpoint_maximum (C l x r : Rat) (hC : -1 <= C)
    (hl : l <= x) (hr : x <= r) : F C x <= F C l ∨ F C x <= F C r := by
  by_cases hx : x <= 1/2
  · left
    have hp : 0 <= (x-l)*(1-x-l) := Rat.mul_nonneg (by grind) (by grind)
    have hp' := Rat.mul_nonneg (show 0 <= 2*(1+C) by grind) hp
    simp only [F]
    grind
  · right
    have hp : 0 <= (r-x)*(r+x-1) := Rat.mul_nonneg (by grind) (by grind)
    have hp' := Rat.mul_nonneg (show 0 <= 2*(1+C) by grind) hp
    simp only [F]
    grind

end PerimeterWidth110

#print axioms PerimeterWidth110.sorted_sides
#print axioms PerimeterWidth110.smallest_angle_cosine
#print axioms PerimeterWidth110.center_value
#print axioms PerimeterWidth110.vertex_increment
#print axioms PerimeterWidth110.squared_width
#print axioms PerimeterWidth110.root_gap
#print axioms PerimeterWidth110.chord_width_rat
#print axioms PerimeterWidth110.equilateral_values
#print axioms PerimeterWidth110.chord_monotone
#print axioms PerimeterWidth110.squared_width_strict
#print axioms PerimeterWidth110.vertex_cut_numerator
#print axioms PerimeterWidth110.harmonic_cross
#print axioms PerimeterWidth110.center_tangent_identity
#print axioms PerimeterWidth110.unrestricted_center_lower
#print axioms PerimeterWidth110.endpoint_maximum
