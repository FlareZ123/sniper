import Std

namespace FlatBoundaryAgent20

def pos (x : Rat) : Rat := if 0 ≤ x then x else 0

/-- Exact hinge Bregman remainder for a point strictly in the positive half-space. -/
theorem pos_remainder_positive (x x0 : Rat) (h0 : 0 < x0) :
    pos x - pos x0 - (x - x0) = pos (-x) := by
  have h0' : 0 ≤ x0 := Rat.le_of_lt h0
  simp only [pos, ite_eq_left h0']
  split <;> split <;> grind

/-- Exact hinge Bregman remainder at a point in the negative half-space. -/
theorem pos_remainder_negative (x x0 : Rat) (h0 : x0 < 0) :
    pos x - pos x0 = pos x := by
  have hh : ¬ 0 ≤ x0 := by grind
  simp only [pos, ite_eq_right hh]
  grind

/-- At the crease, either orientation can occur with nonnegative coefficients. -/
theorem pos_remainder_crease (x t : Rat) :
    pos x - t*x = (1-t)*pos x + t*pos (-x) := by
  unfold pos
  split <;> split <;> grind

/-- Moment of two endpoint intervals on a segment of length a. -/
theorem edge_endpoint_moment (a u v l : Rat) (h : u+v=l) :
    u*u/2 + a*v-v*v/2 = l*l/2 + v*(a-l) := by
  grind

/-- Exact barycenter correction, coordinatewise (therefore any dimension). -/
theorem barycenter_correct (theta z b x : Rat)
    (h : theta*(z-x) = (1-theta)*(x-b)) :
    (1-theta)*b + theta*z = x := by
  grind

/-- Two-positive, one-negative hinge on a triangle, compared to best affine test.
    Here a,b,c are opposite side lengths (a largest), x,y positive fractions,
    A=x^2/(1-x), B=y^2/(1-y). -/
theorem triangle_affine_difference (a b c x y A B : Rat) :
    (b+c)*(A+B+x*y) - ((b+c)*A+(a+c)*B+c*(x+y)) =
      (b-a)*B+(b+c)*x*y-c*(x+y) := by
  grind

/-- Sharp one-variable maximum used in the triangle affine/nonlinear phase test.
    r represents sqrt((a-b)/a), p=1-y, B=y^2/(1-y). -/
theorem triangle_threshold_square (a b y B r : Rat)
    (hr : a*r*r=a-b) (hB : (1-y)*B=y*y) :
    (1-y)*(2*a-b-2*a*r-(b*y-(a-b)*B)) =
      a*(1-y-r)*(1-y-r) := by
  grind

/-- Symmetrization identity for the isosceles triangle's two-positive hinge.
    p=1-x, q=1-y, t=1-(x+y)/2. -/
theorem reciprocal_symmetrization (p q Ap Aq Am : Rat)
    (hp : p*Ap=1) (hq : q*Aq=1) (hm : (p+q)*Am=2) :
    p*q*(p+q)*(Ap+Aq-2*Am) = (p-q)*(p-q) := by
  grind

/-- The diagonal isosceles maximum is a perfect square, no numerical optimization. -/
theorem isosceles_optimal_square (l s z w : Rat)
    (hz : s*(3-2*z)=l*z*z) :
    (3-2*z)*(l*w+s) - l*w*(3-w) = l*(w-z)*(w-z) := by
  grind

/-- The interior hinge optimum dominates the affine endpoint test. -/
theorem isosceles_affine_gap (l s z : Rat)
    (hz : s*(3-2*z)=l*z*z) :
    (3-2*z)*(l+s)-2*l = l*(1-z)*(1-z) := by
  grind

/-- Positive-band mass and first moment identities, normalized by area.
    t=1-z, yc=1-2z/3, base atom mass z^2/3. -/
theorem isosceles_band_mass (z t yc : Rat)
    (ht : t=1-z) (hy : 3*yc=3-2*z) :
    2*yc*z+z*z/3 = 1-t*t := by
  grind

theorem isosceles_band_moment (z t yc : Rat)
    (ht : t=1-z) (hy : 3*yc=3-2*z) :
    yc*(1-t*t)+z*z/3 = 2*(1-t*t*t)/3 := by
  grind

/-- Any affine-hinge gap that is nonnegative on both outer intervals and
    nonpositive in the middle multiplies the corresponding density sign. -/
theorem sign_product (gap diff : Rat)
    (h : (0 ≤ gap ∧ 0 ≤ diff) ∨ (gap ≤ 0 ∧ diff ≤ 0)) :
    0 ≤ gap*diff := by
  rcases h with h | h
  · exact Rat.mul_nonneg h.1 h.2
  · have hg : 0 ≤ -gap := by grind
    have hd : 0 ≤ -diff := by grind
    have hh := Rat.mul_nonneg hg hd
    grind

/-- The nonaffine triangle extremum is globally certified by three squares.
    a,b,c opposite side lengths, R the inverse normalized capacity.
    x,y positive fractions; p=(1-x)/x, r=(1-y)/y;
    A=x^2/(1-x)=x/p, B=y^2/(1-y)=y/r.
    u,v are the two nonnegative extremal ratios. -/
theorem triangle_global_certificate (a b c R x y p r A B u v : Rat)
    (hx : p*x=1-x) (hy : r*y=1-y)
    (hA : p*A=x) (hB : r*B=y)
    (hu : b+c-R=c*u*u) (hv : a+c-R=c*v*v) :
    p*r*((b+c)*A+(a+c)*B+c*(x+y)-R*(A+B+x*y)) =
      c*x*y*(r*(p-u)*(p-u)+p*(r-v)*(r-v)+(u*r-v*p)*(u*r-v*p)) +
      p*r*x*y*(2*c*(1+u)*(1+v)-R) := by
  grind

/-- The phase threshold can be expressed without square roots. -/
theorem triangle_phase_identity (a b c : Rat) :
    (b+c)*(b+c)-4*a*c = (b-c)*(b-c)-4*c*(a-b) := by
  grind

/-- The chord transport on the negative triangle satisfies the required cap
    because its defect is a product of nonnegative factors. -/
theorem triangle_chord_gap (b c R u v : Rat)
    (hb : b+c-R=c*u*u) (hR : R=2*c*(1+u)*(1+v)) :
    2*b-6*c*(1+u)*v = 2*c*(1+u)*(1+u-v) := by
  grind

/-- The sum-of-squares certificate is nonnegative under its exact sign assumptions. -/
theorem triangle_sos_nonneg (p r u v : Rat) (hp : 0 ≤ p) (hr : 0 ≤ r) :
    0 ≤ r*(p-u)*(p-u)+p*(r-v)*(r-v)+(u*r-v*p)*(u*r-v*p) := by
  have h1 : 0 ≤ (p-u)*(p-u) := by
    by_cases h : 0 ≤ p-u
    · exact Rat.mul_nonneg h h
    · have h' : 0 ≤ -(p-u) := by grind
      have hh := Rat.mul_nonneg h' h'
      grind
  have h2 : 0 ≤ (r-v)*(r-v) := by
    by_cases h : 0 ≤ r-v
    · exact Rat.mul_nonneg h h
    · have h' : 0 ≤ -(r-v) := by grind
      have hh := Rat.mul_nonneg h' h'
      grind
  have h3 : 0 ≤ (u*r-v*p)*(u*r-v*p) := by
    by_cases h : 0 ≤ u*r-v*p
    · exact Rat.mul_nonneg h h
    · have h' : 0 ≤ -(u*r-v*p) := by grind
      have hh := Rat.mul_nonneg h' h'
      grind
  have h4 := Rat.mul_nonneg hr h1
  have h5 := Rat.mul_nonneg hp h2
  grind

#print axioms triangle_global_certificate
#print axioms triangle_phase_identity
#print axioms triangle_chord_gap
#print axioms triangle_sos_nonneg

#print axioms pos_remainder_positive
#print axioms pos_remainder_negative
#print axioms pos_remainder_crease
#print axioms edge_endpoint_moment
#print axioms barycenter_correct
#print axioms triangle_affine_difference
#print axioms triangle_threshold_square
#print axioms reciprocal_symmetrization
#print axioms isosceles_optimal_square
#print axioms isosceles_affine_gap
#print axioms isosceles_band_mass
#print axioms isosceles_band_moment
#print axioms sign_product

end FlatBoundaryAgent20
