import Std

/-! Rational identities for sharp d=3,5 minima and the local Hessian in
all d>=4. The spherical integrations and real calculus are in the manuscript. -/
namespace SphereExtrema38
set_option maxHeartbeats 2000000

/-- The nonnegative factor governing the d=3 derivative. -/
theorem d3_product (A B C : Rat) (hAB : A ≤ B) (hBC : B ≤ C) :
    C * (A+B-C) ≤ A*B := by
  have h := Rat.mul_nonneg (by grind : 0 ≤ C-B) (by grind : 0 ≤ C-A)
  grind

theorem d3_product_strict (A B C : Rat) (hAB : A ≤ B) (hBC : B < C) :
    C * (A+B-C) < A*B := by
  have h := Rat.mul_pos (by grind : 0 < C-B) (by grind : 0 < C-A)
  grind

/-- The degree-five candidate probability, after multiplication by 420 c^3,
with b=1, x=a^2, y=c^2. The cap term uses v^2=(1+x-y)/x. -/
def n5 (x y : Rat) : Rat := -16*x^3+(117+9*y)*x^2-126*(1+y)*x+105-315*y

def c5 (x v : Rat) : Rat := x^2*v^5*(63-9*(x+1)*v^2-11*x*v^4)

def a5 (x y : Rat) : Rat := 48*x^3-(351+9*y)*x^2+(378+126*y)*x-315+315*y

def d5poly (x v : Rat) : Rat :=
  (-66*v^9+63*v^7+63*v^5+9*v^2+39)*x^2+
  (63*v^7+252*v^5-315*v^3-126*v^2-234)*x+
  63*v^5-315*v^3-315*v^2+819

theorem derivative_identity (x v : Rat) :
    a5 x (1+x*(1-v^2)) - x*(1+x*(1-v^2))*v^3*
      (315-63*(x+1)*v^2-99*x*v^4)-3*c5 x v = x*d5poly x v := by
  unfold a5 c5 d5poly
  grind

/-- Bernstein polynomial written without the binomial factors: the integer
list contains the already multiplied Bernstein coefficients. -/
def bern (v : Rat) : List Nat → Rat
  | [] => 0
  | a::as => (a:Rat)*(1-v)^as.length + v*bern v as

theorem bern_nonneg (v : Rat) (h0 : 0 ≤ v) (h1 : v ≤ 1) (cs : List Nat) :
    0 ≤ bern v cs := by
  induction cs with
  | nil => simp [bern]
  | cons a as ih =>
    rw [bern]
    apply Rat.add_nonneg
    · apply Rat.mul_nonneg
      · exact_mod_cast Nat.zero_le a
      · exact Rat.pow_nonneg (by grind)
    · exact Rat.mul_nonneg h0 ih

def row0 : List Nat := [819,7371,29169,66276,94689,87507,51723,18522,3528,252]
def row1 : List Nat := [1404,12636,49788,111699,155358,136647,74088,22824,3312,144]
def row2 : List Nat := [624,5616,22032,48762,65772,54432,26208,6336,576,0]

theorem bernstein_identity (x v : Rat) : d5poly x v =
    (1-x)^2*bern v row0 + x*(1-x)*bern v row1 + x^2*bern v row2 := by
  simp only [row0,row1,row2,bern,List.length_cons,List.length_nil]
  unfold d5poly
  grind

theorem derivative_nonneg (x v : Rat) (hx0 : 0 ≤ x) (hx1 : x ≤ 1)
    (hv0 : 0 ≤ v) (hv1 : v ≤ 1) : 0 ≤ d5poly x v := by
  rw [bernstein_identity]
  have h0 := bern_nonneg v hv0 hv1 row0
  have h1 := bern_nonneg v hv0 hv1 row1
  have h2 := bern_nonneg v hv0 hv1 row2
  apply Rat.add_nonneg (Rat.add_nonneg (Rat.mul_nonneg (Rat.pow_nonneg (by grind)) h0)
    (Rat.mul_nonneg (Rat.mul_nonneg hx0 (by grind)) h1))
  exact Rat.mul_nonneg (Rat.pow_nonneg hx0) h2

/-- The region above the Pythagorean cutoff has no third cap. -/
theorem outside_cutoff_nonneg (x y : Rat) (hx0 : 0 ≤ x) (hx1 : x ≤ 1)
    (hy : 1 ≤ y) : 0 ≤ a5 x y := by
  have h1 : 0 ≤ 2*x*x-15*x+21 := by
    have h := Rat.mul_nonneg hx0 hx0
    grind
  have h2 : 0 ≤ -9*x*x+126*x+315 := by
    have h := Rat.mul_nonneg hx0 (by grind : 0 ≤ 1-x)
    grind
  have he : a5 x y = 24*x*(2*x*x-15*x+21)+(y-1)*(-9*x*x+126*x+315) := by
    unfold a5
    grind
  rw [he]
  exact Rat.add_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (by decide) hx0) h1)
    (Rat.mul_nonneg (by grind) h2)

theorem boundary_minimum (x : Rat) (hx : x ≤ 1) :
    17/70 ≤ 1+(n5 x 1+c5 x 1)/420 := by
  have he : 1+(n5 x 1+c5 x 1)/420-17/70 = 3*(3-x)*(x-1)^2/35 := by
    unfold n5 c5
    grind
  have h : 0 ≤ 3*(3-x)*(x-1)^2 := by
    have hs : 0 ≤ (1-x)^2 := Rat.pow_nonneg (by grind)
    exact Rat.mul_nonneg (Rat.mul_nonneg (by decide) (by grind)) (by grind)
  have hi : 0 < (35:Rat)⁻¹ := Rat.inv_pos.mpr (by decide)
  have h' := Rat.mul_nonneg h (show 0 ≤ (35:Rat)⁻¹ from Rat.le_of_lt hi)
  grind

/-- Exact beta-moment reduction for the logarithmic Hessian. -/
theorem hessian_moment (k : Rat) (hk : 0 < k) :
    let a := k+1/2
    let b := 2*k
    (6*k+3)*a*(a+1)/((a+b)*(a+b+1))-(4*k+3)*a/(a+b)+2*k
      = 8*k^2/(6*k+1) := by
  dsimp
  have h0 : k+1/2+2*k ≠ 0 := by grind
  have h1 : k+1/2+2*k+1 ≠ 0 := by grind
  have h2 : 6*k+1 ≠ 0 := by grind
  grind

/-- All three thresholds have a common positive denominator, so their order
is exactly the order of the squared radii. -/
theorem common_threshold_order (A B C t d : Rat) (hd : 0 < d)
    (hAB : A ≤ B) (hBC : B ≤ C) :
    (A-t)/d ≤ (B-t)/d ∧ (B-t)/d ≤ (C-t)/d := by
  have hi := Rat.inv_pos.mpr hd
  constructor
  · rw [Rat.div_def, Rat.div_def]
    exact Rat.mul_le_mul_of_nonneg_right (by grind) (Rat.le_of_lt hi)
  · rw [Rat.div_def, Rat.div_def]
    exact Rat.mul_le_mul_of_nonneg_right (by grind) (Rat.le_of_lt hi)

/-- The nonnegative numerator of the derivative in r of
r(r-t)/sqrt(r^2+1-2rt), on r>=t, |t|<=1. -/
theorem smallest_threshold_derivative (r t : Rat) (hr : 0 ≤ r)
    (hrt : t ≤ r) (ht0 : -1 ≤ t) (ht1 : t ≤ 1) :
    0 ≤ (2*r-t)*(r^2+1-2*r*t)-r*(r-t)^2 := by
  have h1 := Rat.mul_nonneg (by grind : 0 ≤ 1-t) (by grind : 0 ≤ 1+t)
  have h2 := Rat.mul_nonneg (by grind : 0 ≤ 2*r-t) (by grind : 0 ≤ 1-t^2)
  have h3 : 0 ≤ (r-t)^3 := Rat.pow_nonneg (by grind)
  grind

#print axioms common_threshold_order
#print axioms smallest_threshold_derivative
#print axioms d3_product
#print axioms d3_product_strict
#print axioms derivative_identity
#print axioms bernstein_identity
#print axioms derivative_nonneg
#print axioms outside_cutoff_nonneg
#print axioms boundary_minimum
#print axioms hessian_moment
end SphereExtrema38
