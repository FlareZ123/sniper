import Lean
import Std

set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace HexBiPeriodic63

structure Shape where
  x : Int
  y : Int
  c : Int
  e : Int

def area (s : Shape) : Int := 2*s.x*s.y-s.c*s.c-s.e*s.e
def bil (u v : Shape) : Int := u.x*v.y+u.y*v.x-u.c*v.c-u.e*v.e
def time (s : Shape) : Int := s.x+s.y
def space (s : Shape) : Int := s.x-s.y

def minors (u v : Shape) : Int :=
  (time u*space v-time v*space u)^2 +
  2*(time u*v.c-time v*u.c)^2 +
  2*(time u*v.e-time v*u.e)^2

theorem null_minor_identity (u v : Shape) :
    minors u v = 4*time u*time v*bil u v -
      2*(time u)^2*area v - 2*(time v)^2*area u := by
  cases u; cases v; simp [minors, time, space, area, bil]; grind

theorem minors_nonneg (u v : Shape) : 0 ≤ minors u v := by
  have h1 := Int.sq_nonneg (time u*space v-time v*space u)
  have h2 := Int.sq_nonneg (time u*v.c-time v*u.c)
  have h3 := Int.sq_nonneg (time u*v.e-time v*u.e)
  unfold minors
  omega

theorem null_future_polar_nonneg (u v : Shape)
    (hu : 0 < time u) (hv : 0 < time v)
    (hqu : area u = 0) (hqv : area v = 0) : 0 ≤ bil u v := by
  have h := null_minor_identity u v
  rw [hqu,hqv] at h
  simp only [Int.mul_zero,Int.sub_zero] at h
  have hm := minors_nonneg u v
  have hp : 0 < 4*time u*time v := Int.mul_pos (Int.mul_pos (by decide) hu) hv
  apply Classical.byContradiction
  intro hn
  have hh := Int.mul_neg_of_pos_of_neg hp (show bil u v < 0 by omega)
  omega

theorem zero_square (a : Int) (h : a^2=0) : a=0 := by
  have h' : a*a=0 := by simpa [Int.pow_succ] using h
  exact (Int.mul_eq_zero.mp h').elim id id

-- In the future null cone, orthogonality implies collinearity.
theorem null_orthogonal_collinear (u v : Shape)
    (hqu : area u=0) (hqv : area v=0) (hb : bil u v=0) :
    time u*v.x=time v*u.x ∧ time u*v.y=time v*u.y ∧
    time u*v.c=time v*u.c ∧ time u*v.e=time v*u.e := by
  have h := null_minor_identity u v
  rw [hqu,hqv,hb] at h
  simp only [Int.mul_zero,Int.sub_zero] at h
  have h1 := Int.sq_nonneg (time u*space v-time v*space u)
  have h2 := Int.sq_nonneg (time u*v.c-time v*u.c)
  have h3 := Int.sq_nonneg (time u*v.e-time v*u.e)
  unfold minors at h
  have ha := zero_square _ (show (time u*space v-time v*space u)^2=0 by omega)
  have hc := zero_square _ (show (time u*v.c-time v*u.c)^2=0 by omega)
  have he := zero_square _ (show (time u*v.e-time v*u.e)^2=0 by omega)
  simp only [time, space] at ha hc he ⊢
  grind

theorem ridge_null (a l m : Int) :
    area ⟨a*l*l,a*m*m,-a*l*m,-a*l*m⟩=0 := by
  simp [area]; grind

theorem ridge_edge_weights (a l m : Int) :
    a*m*m-(-a*l*m)=a*m*(l+m) ∧
    a*l*l-(-a*l*m)=a*l*(l+m) := by grind

theorem nonzero_edge_propagates (a b k : Int) (hk : k≠0)
    (h : a*k=b*k) : a=b := by
  have hm : (a-b)*k=0 := by grind
  have hz : a-b=0 := (Int.mul_eq_zero.mp hm).resolve_right hk
  omega

-- If the highest y monomial is b*x^k*y^m, this is its Hessian
-- determinant coefficient (without b^2 and the monomial factors).
theorem highest_y_hessian_coefficient (k m : Int) :
    k*(k-1)*m*(m-1)-k*k*m*m = -k*m*(k+m-1) := by grind

theorem highest_y_hessian_nonzero (k m : Int) (hk : 0<k) (hm : 0<m) :
    k*(k-1)*m*(m-1)-k*k*m*m < 0 := by
  rw [highest_y_hessian_coefficient]
  have h : 0 < k+m-1 := by omega
  have h' := Int.mul_pos (Int.mul_pos hk hm) h
  grind

-- The next x term at a pure y^m term has strictly earlier order
-- in F_xx F_yy than any term in F_xy^2.
theorem next_x_order (k : Int) (h : 2≤k) : k-2 < 2*(k-1) := by omega

-- Weighted leading mode inequalities, with rational weights cleared.
theorem weighted_mode_gaps (d a b : Int) (ha : 0<a) (hab : a<b) :
    d-2*a-2*b < d-2*b ∧
    d-2*b-2*a < d-2*a ∧
    d-2*a-b < d-a-b ∧
    d-2*b-a < d-a-b ∧
    d-2*b < d-a-b ∧ d-2*b < d-2*a := by omega

theorem weighted_mixed_gap (d a b ydeg : Int)
    (h : ydeg < d-2*b) : (d-2*a)+ydeg < 2*(d-a-b) := by omega

#print axioms null_minor_identity
#print axioms null_future_polar_nonneg
#print axioms null_orthogonal_collinear
#print axioms ridge_null
#print axioms ridge_edge_weights
#print axioms nonzero_edge_propagates
#print axioms highest_y_hessian_coefficient
#print axioms highest_y_hessian_nonzero
#print axioms next_x_order
#print axioms weighted_mode_gaps
#print axioms weighted_mixed_gap
end HexBiPeriodic63
