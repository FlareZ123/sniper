import Std

set_option warningAsError true

namespace FullereneCusp70

abbrev E := Int × Int

def addE (x y : E) : E := (x.1+y.1, x.2+y.2)
def mulE (x y : E) : E := (x.1*y.1-x.2*y.2, x.1*y.2+x.2*y.1+x.2*y.2)
def conjE (x : E) : E := (x.1+x.2,-x.2)
def realTwice (x : E) : Int := 2*x.1+x.2
def normE (x : E) : Int := x.1*x.1+x.1*x.2+x.2*x.2

def theta : E := (1,1)
def thetaBar : E := (2,-1)
def central : E := (1,-1)

/-- Three times the cross term of Q=h/3 on the cusp hyperbolic plane. -/
theorem cross_linear (a b c d : Int) :
    realTwice (mulE (mulE (conjE (a,b)) (c,d)) theta) =
      3 * (a*c + b*(c+d)) := by
  simp [realTwice, mulE, conjE, theta, Int.add_mul, Int.mul_add, Int.sub_mul,
    Int.neg_mul, Int.mul_neg, Int.mul_comm]
  omega

theorem central_coordinates (c d : Int) :
    mulE central (c,d) = (c+d,-c) := by
  simp [mulE, central]
  omega

def linearLevel (a b c d : Int) : Int := c*a+(c+d)*b

/-- Central translations preserve the integral level equation. -/
theorem central_invariance (a b c d k : Int) :
    linearLevel (a+k*(c+d)) (b-k*c) c d = linearLevel a b c d := by
  simp [linearLevel, Int.mul_add, Int.mul_sub,
    Int.mul_left_comm, Int.mul_comm]
  omega

/-- The divisibility condition is precisely gcd(c,d) | the right side;
    this certificate checks the equivalent elementary common-divisor condition. -/
theorem linear_divisor (c d g : Int) : (g ∣ c ∧ g ∣ d) ↔ (g ∣ c ∧ g ∣ c+d) := by
  constructor
  · intro ⟨hc,hd⟩
    obtain ⟨x,hx⟩ := hc
    obtain ⟨y,hy⟩ := hd
    refine ⟨⟨x,hx⟩,⟨x+y,?_⟩⟩
    rw [hx,hy,Int.mul_add]
  · intro ⟨hc,hs⟩
    obtain ⟨x,hx⟩ := hc
    obtain ⟨y,hy⟩ := hs
    refine ⟨⟨x,hx⟩,⟨y-x,?_⟩⟩
    rw [Int.mul_sub, ← hy, ← hx]
    omega

/-- The fixed primitive isotropic dual of the sixth cumulative star period.
    Hermitian Gram matrix has -3 diagonal and theta above the diagonal. -/
def cusp : Array E := #[
  (-1,1),(-1,2),(0,2),(1,1),(1,0),(0,0),(0,0),(0,0),(0,0),(0,0)]

def coord (v : Array E) (i : Nat) : E := v[i]?.getD (0,0)
def gramRow (v : Array E) (i : Nat) : E :=
  addE (mulE (-3,0) (coord v i))
    (addE (if i=0 then (0,0) else mulE thetaBar (coord v (i-1)))
      (mulE theta (coord v (i+1))))

theorem cusp_gram : (List.range 10).map (gramRow cusp) =
    [(0,0),(0,0),(0,0),(0,0),(0,0),(2,-1),(0,0),(0,0),(0,0),(0,0)] := by decide

theorem cusp_six_zero : coord cusp 5 = (0,0) := by decide

theorem cusp_primitive : coord cusp 4 = (1,0) := by decide

/-- Squared norm of a central shift coefficient (1-zeta) is one. -/
theorem central_unit : normE central = 1 := by decide

theorem theta_norm : normE theta = 3 := by decide

/-- The rank-16 imprimitive lift normalization and rank-20 analogue. -/
theorem imprimitive_rank16 (p r : Nat) :
    p^(15*(r+2)) = p^14 * (p^16*p^(15*r)) := by
  rw [← Nat.pow_add, ← Nat.pow_add]
  congr 1
  omega

theorem imprimitive_rank20 (p r : Nat) :
    p^(19*(r+2)) = p^18 * (p^20*p^(19*r)) := by
  rw [← Nat.pow_add, ← Nat.pow_add]
  congr 1
  omega

#print axioms cross_linear
#print axioms central_coordinates
#print axioms central_invariance
#print axioms linear_divisor
#print axioms cusp_gram
#print axioms cusp_six_zero
#print axioms cusp_primitive
#print axioms central_unit
#print axioms theta_norm
#print axioms imprimitive_rank16
#print axioms imprimitive_rank20

end FullereneCusp70
