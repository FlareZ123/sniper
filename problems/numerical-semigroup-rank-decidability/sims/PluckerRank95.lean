import Std

namespace PluckerRank95

abbrev V := Int × Int

def det (v w : V) : Int := v.1*w.2-v.2*w.1

theorem alternating (v w : V) : det v w = -det w v := by
  cases v; cases w; simp [det]; grind

theorem plucker (a b c d : V) :
    det a b * det c d = det a c * det b d - det a d * det b c := by
  cases a; cases b; cases c; cases d; simp [det]; grind

-- Integer chart reconstruction multiplies all two-minors by the
-- same nonzero pivot, so divisibility constraints are unchanged.
def reconstruction (a b v : V) : V := (det v b,det a v)

theorem reconstructed_minor (a b v w : V) :
    det (reconstruction a b v) (reconstruction a b w)=det a b*det v w := by
  cases a; cases b; cases v; cases w; simp [det,reconstruction]; grind

theorem scale_dvd_iff (m a b : Int) (hm : m ≠ 0) :
    m*a ∣ m*b ↔ a ∣ b := by
  constructor
  · intro h
    obtain ⟨k,hk⟩ := h
    refine ⟨k, Int.eq_of_mul_eq_mul_left hm ?_⟩
    rw [hk]; grind
  · intro h
    obtain ⟨k,hk⟩ := h
    exact ⟨k,by rw [hk]; grind⟩

-- Rank-one membership reduces to a scalar divisibility after choosing
-- a nonvanishing complementary direction; collinearity is necessary.
theorem complementary_det_injective (v w u : V)
    (hv : det v u ≠ 0) (hcol : det v w = 0)
    (hdet : det w u=det v u) : w=v := by
  have h1 := plucker v u v w
  have h2 := plucker v u w u
  cases v with
  | mk vx vy =>
    cases w with
    | mk wx wy =>
      cases u with
      | mk ux uy =>
        simp [det] at hv hcol hdet h1 h2
        have hx : (vx*uy-vy*ux)*(wx-vx)=0 := by grind
        have hy : (vx*uy-vy*ux)*(wy-vy)=0 := by grind
        exact Prod.ext (by have := (Int.mul_eq_zero.mp hx).resolve_left hv; omega)
          (by have := (Int.mul_eq_zero.mp hy).resolve_left hv; omega)

-- If primitive s,t and Bezout elimination give common-divisor bounds
-- d | C*s^n and d | D*t^m, a fixed product C*D bounds d.
-- We formulate the core using a supplied Bezout relation between powers.
theorem two_axis_bound (d C D x y u v : Int)
    (hx : d ∣ C*x) (hy : d ∣ D*y) (hbez : u*x+v*y=1) : d ∣ C*D := by
  obtain ⟨p,hp⟩ := hx
  obtain ⟨q,hq⟩ := hy
  refine ⟨D*u*p+C*v*q,?_⟩
  calc
    C*D = C*D*(u*x+v*y) := by rw [hbez]; simp
    _ = D*u*(C*x)+C*v*(D*y) := by grind
    _ = d*(D*u*p+C*v*q) := by rw [hp,hq]; grind

-- Cancel a common polynomial factor at a nonsingular parameter value.
theorem cancel_common_factor (r h d g : Int) (hr : r ≠ 0) :
    r*h*d ∣ r*g ↔ h*d ∣ g := by
  simpa [Int.mul_assoc] using scale_dvd_iff r (h*d) g hr

-- Exact unitriangular law and commutator; rank-three exponent equations
-- can encode multiplication, unlike GL2's semilinear word constraints.
structure U3 where
  x : Int
  y : Int
  z : Int
  deriving DecidableEq, Repr

def mul (A B : U3) : U3 := ⟨A.x+B.x,A.y+B.y,A.z+B.z+A.x*B.y⟩
def e12 (x : Int) : U3 := ⟨x,0,0⟩
def e23 (y : Int) : U3 := ⟨0,y,0⟩
def e13 (z : Int) : U3 := ⟨0,0,z⟩

theorem commutator (x y : Int) :
    mul (mul (mul (e12 x) (e23 y)) (e12 (-x))) (e23 (-y))=e13 (x*y) := by
  simp [mul,e12,e23,e13]; constructor <;> grind

theorem multiplication_encoding (x y z : Int) :
    mul (mul (mul (mul (e12 x) (e23 y)) (e12 (-x))) (e23 (-y))) (e13 (-z)) = e13 0
      ↔ x*y=z := by
  rw [commutator]
  simp [mul,e13]
  omega

-- Transform a quadratic binary equation into a Pell-type norm equation.
theorem pell_transform (A B C s t : Int) :
    (2*A*s+B*t)^2-(B^2-4*A*C)*t^2=4*A*(A*s^2+B*s*t+C*t^2) := by grind

#print axioms alternating
#print axioms plucker
#print axioms reconstructed_minor
#print axioms scale_dvd_iff
#print axioms complementary_det_injective
#print axioms two_axis_bound
#print axioms cancel_common_factor
#print axioms commutator
#print axioms multiplication_encoding
#print axioms pell_transform

end PluckerRank95
