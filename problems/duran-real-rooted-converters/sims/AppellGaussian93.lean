import Std

set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 2000000
open Lean.Grind Std
namespace AppellGaussian93

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]
attribute [local instance] Semiring.natCast

-- Exact scalar phase identity: imaginary part of
-- (A+B(c+i s))*(q-(c-i s)p) is s*(A*p+B*q).

-- The actual phase identity uses q-e^{-i theta}p, and f=A+B e^{i theta};
-- multiplication cancels the crossed terms even without the circle relation.
theorem phase_identity_raw (A B c s p q : R) :
    (A+B*c)*(s*p)+(B*s)*(q-c*p)=s*(A*p+B*q) := by
  grind

-- Hermite 2-vector Wronskian determinant: the O(N) part is positive on the band.
theorem derivative_determinant (A B a b x N : R) :
    A*(b+N*(A+x*B))-B*(a-N*B)=N*(A^2+x*A*B+B^2)+A*b-B*a := by
  grind

theorem modulus_identity (A B c s : R) (h : c^2+s^2=1) :
    (A+B*c)^2+(B*s)^2=A^2+2*c*A*B+B^2 := by
  grind

-- Pair of reciprocal root coordinates for z^2-x*z+1=0.
def basis (x : R) : Nat → R × R
  | 0 => (1,0)
  | n+1 => let (a,b) := basis x n; (-b,a+x*b)

theorem basis_eval (x z : R) (hz : z^2-x*z+1=0) (n : Nat) :
    (basis x n).1+(basis x n).2*z=z^n := by
  induction n with
  | zero => simp [basis]; grind
  | succ n ih =>
    simp only [basis]
    grind

-- Joukowski injectivity: multiplying the equality by uv gives
-- (u-v)*(uv-1)=0. Thus the disk branch is injective.
theorem joukowski_factor (u v iu iv : R) (hu : u*iu=1) (hv : v*iv=1)
    (h : u+iu=v+iv) : (u-v)*(u*v-1)=0 := by
  have h1 : (u+iu)*(u*v)=(v+iv)*(u*v) := by rw [h]
  grind

theorem joukowski_injective (u v iu iv : R) (hu : u*iu=1) (hv : v*iv=1)
    (h : u+iu=v+iv) (hprod : u*v ≠ 1) : u=v := by
  have hh := joukowski_factor u v iu iv hu hv h
  grind

-- The cubic Gaussian radius is exactly 2*sqrt(3)*sigma.
-- At s=sqrt(3), the discriminant polynomial factors with a double zero.
def discCubic (s a : R) : R := (3-s+6*a)^3-27*a*(s-2*a)^2

theorem cubic_boundary_factor (s a : R) (hs : s^2=3) :
    discCubic s a=108*(a-(s/3-1/2))^2*(a+2+2*s/3) := by
  unfold discCubic
  grind

theorem cubic_boundary_nonnegative (s a : R) (hs : s^2=3) (hs0 : 0<=s)
    (ha : 0<=a) : 0<=discCubic s a := by
  rw [cubic_boundary_factor s a hs]
  have h1 : 0<=(a-(s/3-1/2))^2 := OrderedRing.sq_nonneg
  have h2 : 0<=a+2+2*s/3 := by grind
  have h3 := OrderedRing.mul_nonneg h1 h2
  grind

theorem cubic_disc_monotone (s t a : R) (ha : 0<=a) (ha2 : 2*a<=s)
    (hst : s<=t) (ht : t<=3) : discCubic t a<=discCubic s a := by
  have h1 : 0<=3-t+6*a := by grind
  have h2 : 0<=3-s+6*a := by grind
  have h3 : 3-t+6*a<=3-s+6*a := by grind
  have hs2 : (3-t+6*a)^2<=(3-s+6*a)^2 := by
    have hh := OrderedRing.mul_le_mul_of_nonneg_right h3 h1
    have hh2 := OrderedRing.mul_le_mul_of_nonneg_left h3 h2
    grind
  have hcube : (3-t+6*a)^3<=(3-s+6*a)^3 := by
    have hh := OrderedRing.mul_le_mul_of_nonneg_right hs2 h1
    have hh2 := OrderedRing.mul_le_mul_of_nonneg_left h3 (OrderedRing.sq_nonneg (a:=3-s+6*a))
    grind
  have h4 : 0<=s-2*a := by grind
  have h5 : 0<=t-2*a := by grind
  have h6 : s-2*a<=t-2*a := by grind
  have hsq : (s-2*a)^2<=(t-2*a)^2 := by
    have hh := OrderedRing.mul_le_mul_of_nonneg_right h6 h4
    have hh2 := OrderedRing.mul_le_mul_of_nonneg_left h6 h5
    grind
  have h7 := OrderedRing.mul_le_mul_of_nonneg_left hsq (show 0<=27*a by grind)
  unfold discCubic
  grind

theorem cubic_threshold (s t a : R) (ht : t^2=3) (ht0 : 0<=t) (ht3 : t<=3)
    (ha : 0<=a) (ha2 : 2*a<=s) (hst : s<=t) : 0<=discCubic s a := by
  have h1 := cubic_boundary_nonnegative t a ht ht0 ha
  have h2 := cubic_disc_monotone s t a ha ha2 hst ht3
  grind

#print axioms phase_identity_raw
#print axioms derivative_determinant
#print axioms modulus_identity
#print axioms basis_eval
#print axioms joukowski_factor
#print axioms joukowski_injective
#print axioms cubic_boundary_factor
#print axioms cubic_boundary_nonnegative
#print axioms cubic_disc_monotone
#print axioms cubic_threshold
end AppellGaussian93
