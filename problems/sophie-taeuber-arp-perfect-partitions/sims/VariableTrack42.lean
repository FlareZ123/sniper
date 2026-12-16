import Std

namespace Roldan42Variable

-- Axial determinant; the area in unit triangles is the cyclic sum.
def det (x y X Y : Int) : Int := x*Y-y*X

def area (a b c t : Int) : Int :=
  det 0 0 (a+t) 0 +
  det (a+t) 0 (a+t) b +
  det (a+t) b (a-c) (b+c+t) +
  det (a-c) (b+c+t) (-c) (b+c+t) +
  det (-c) (b+c+t) (-c) c +
  det (-c) c 0 0

theorem normal_area (a b c t : Int) :
    area a b c t = t*t+2*t*(a+b+c)+2*(a*b+b*c+c*a) := by
  unfold area det
  grind

theorem closure_differences (u v w U V W : Int)
    (hx : u-w-U+W=0) (hy : v+w-V-W=0) :
    u-U=w-W ∧ V-v=w-W := by omega

-- Doubled differences of opposite midpoint coordinates.
theorem u_delta (a b c t : Int) :
    (a-2*c)-(a+t) = -(2*c+t) ∧
    2*(b+c+t)-0 = 2*(b+c+t) := by omega

theorem v_delta (a b c t : Int) :
    -2*c-2*(a+t) = -2*(a+c+t) ∧
    (2*c+b+t)-b = 2*c+t := by omega

theorem w_delta (a b c t : Int) :
    -c-(2*a+t-c) = -(2*a+t) ∧
    c-(2*b+c+t) = -(2*b+t) := by omega

-- A missing short side gives the hyperbola factorization; in general
-- the third short width makes the area at least the two-factor term.
theorem acute_factor (a b t : Int) :
    area a b 0 t + t*t = 2*(a+t)*(b+t) := by
  rw [normal_area]
  grind

theorem area_decomposition (a b c t : Int) :
    area a b c t + t*t = 2*(a+t)*(b+t)+2*c*(a+b+t) := by
  rw [normal_area]
  grind

-- Good-good crossing: with widths near the track maxima, the difference
-- between the maximum product and an acute product has the stated bound.
theorem product_gap (M N d x y L H : Int)
    (hd : 0 ≤ d) (hdM : d ≤ M) (hdN : d ≤ N)
    (hx0 : 0 ≤ x) (hy0 : 0 ≤ y)
    (hx : x ≤ M) (hy : y ≤ N)
    (hc : (M-d)*(N-d) ≤ L+H) (ha : L ≤ x*y) :
    (M-x)*N ≤ H+d*(M+N) ∧ (N-y)*M ≤ H+d*(M+N) := by
  have h1 : x*y ≤ x*N := Int.mul_le_mul_of_nonneg_left hy hx0
  have h2 : x*y ≤ M*y := Int.mul_le_mul_of_nonneg_right hx hy0
  have h3 := Int.mul_nonneg hd hd
  grind

-- Linear Taylor remainder for the hyperbola: denominator-cleared identity.
theorem hyperbola_remainder (L x z : Int) :
    L*x*x-L*x*z+L*(z-x)*z = L*(z-x)*(z-x) := by
  grind

-- Determinants of three integral points are integral; if bounded by 1
-- in absolute value then they vanish.
theorem det_small (x1 y1 x2 y2 x3 y3 : Int)
    (hlo : -1 < (x2-x1)*(y3-y1)-(x3-x1)*(y2-y1))
    (hhi : (x2-x1)*(y3-y1)-(x3-x1)*(y2-y1) < 1) :
    (x2-x1)*(y3-y1)=(x3-x1)*(y2-y1) := by omega

-- Along a lattice line the product is quadratic in its integer parameter.
theorem line_product (x y u v k : Int) :
    (x+u*k)*(y+v*k) = x*y+(x*v+y*u)*k+(u*v)*k*k := by
  grind

-- If the short-side parameter is nonnegative, any band in t^2 bounds
-- the square of the difference of two parameters by the same band width.
theorem square_band (x d H : Nat) (h : (x+d)*(x+d) ≤ x*x+H) : d*d ≤ H := by
  rw [Nat.add_mul, Nat.mul_add, Nat.mul_add] at h
  omega

-- Endpoint/crossing counting, including arbitrary noncentral hexagons.
theorem track_ledger (r P A m T : Nat)
    (hp : 2*P ≤ A) (he : 2*m ≤ 2*A+6+3*T)
    (hc : 9*r ≤ m*m+6*P) :
    36*r ≤ (2*A+6+3*T)*(2*A+6+3*T)+12*A := by
  have hs := Nat.mul_self_le_mul_self he
  have hsq : (2*m)*(2*m) = 4*(m*m) := by
    calc
      (2*m)*(2*m) = 2*(m*(2*m)) := by rw [Nat.mul_assoc]
      _ = 2*(2*(m*m)) := by rw [Nat.mul_left_comm m 2 m]
      _ = 4*(m*m) := by omega
  rw [hsq] at hs
  omega

#print axioms normal_area
#print axioms closure_differences
#print axioms u_delta
#print axioms v_delta
#print axioms w_delta
#print axioms acute_factor
#print axioms area_decomposition
#print axioms product_gap
#print axioms hyperbola_remainder
#print axioms det_small
#print axioms line_product
#print axioms square_band
#print axioms track_ledger
end Roldan42Variable
