import Lean

/- Algebraic companions only. The analytic integration, spherical harmonic
   interpretation, and Cauchy--Schwarz steps are proved in the manuscript.
   These declarations work in arbitrary commutative rings, rather than only
   checking sample integer values of the matrix variables. -/
namespace HopfMoment5

open Lean.Grind
structure CPair (R : Type) where
  re : R
  im : R

variable {R : Type} [CommRing R]
def add (a b : CPair R) : CPair R := ⟨a.re+b.re,a.im+b.im⟩
def sub (a b : CPair R) : CPair R := ⟨a.re-b.re,a.im-b.im⟩
def mul (a b : CPair R) : CPair R :=
  ⟨a.re*b.re-a.im*b.im,a.re*b.im+a.im*b.re⟩
def scl (r : R) (a : CPair R) : CPair R := ⟨r*a.re,r*a.im⟩
def timesI (a : CPair R) : CPair R := ⟨-a.im,a.re⟩
local infixl:65 " +z " => add
local infixl:65 " -z " => sub
local infixl:70 " *z " => mul

def sigmaTwo (k : R) (g p q u v w : CPair R) : CPair R :=
  let a := scl 2 v +z scl (1-k) g
  let xx := a +z u +z w
  let yy := a -z u -z w
  let xy := timesI (u -z w)
  let cx := timesI (scl (k+1) p +z scl (k-1) q)
  let cy := scl (k+1) p -z scl (k-1) q
  let zz := scl (1-k*k) g
  xx*z yy -z xy*z xy +z zz*z (xx+z yy) -z cx*z cx -z cy*z cy

def target (k : R) (g p q u v w : CPair R) : CPair R :=
  let a := scl 2 v -z scl (k*k+k-2) g
  a*z a -z scl 4 (u*z w) +z scl (4*(k*k-1)) (p*z q)
    -z scl ((k*k-1)*(k*k-1)) (g*z g)

theorem sigmaTwo_re (k : R) (g p q u v w : CPair R) :
    (sigmaTwo k g p q u v w).re = (target k g p q u v w).re := by
  simp [sigmaTwo,target,add,sub,mul,scl,timesI]
  grind

theorem sigmaTwo_im (k : R) (g p q u v w : CPair R) :
    (sigmaTwo k g p q u v w).im = (target k g p q u v w).im := by
  simp [sigmaTwo,target,add,sub,mul,scl,timesI]
  grind

theorem moment_average (k m s n : R) :
    (s+(3*k-2)*m+2*k*(k-1)*n) + (s-(k+2)*m) =
    2*(s+(k-2)*m+k*(k-1)*n) := by grind

theorem moment_difference (k m s n : R) :
    (s+(3*k-2)*m+2*k*(k-1)*n) - (s-(k+2)*m) =
    2*k*(2*m+(k-1)*n) := by grind

theorem c0_identity (k : R) :
    (k*k+k-2)*(k*k+k-2) - (k*k-1)*(k*k-1) - 4*k*(k-1) =
    (k-1)*(2*k*k-3*k-3) := by grind

theorem polynomial_barrier (k c m n : R) :
    (4*k*k*m+c*n)*(4*k*k*m+c*n) -
      16*(k*k-1)*(k*k-1)*m*(m+k*n) =
    16*(2*k*k-1)*m*m +
      (8*k*k*c-16*k*(k*k-1)*(k*k-1))*m*n+c*c*n*n := by grind

theorem weight_three_barrier (m n : R) :
    (9*m+3*n)*(9*m+3*n)-64*m*(m+3*n) =
    17*m*m-138*m*n+9*n*n := by grind

theorem weight_three_discriminant (m n : R) :
    17*(17*m*m-138*m*n+9*n*n) =
      (17*m-69*n)*(17*m-69*n)-4608*n*n := by grind

theorem variance_product (k m s n : R) :
    (s+(3*k-2)*m+2*k*(k-1)*n)*(s-(k+2)*m) =
    (s+(k-2)*m+k*(k-1)*n)*(s+(k-2)*m+k*(k-1)*n) -
      k*k*(2*m+(k-1)*n)*(2*m+(k-1)*n) := by grind

#print axioms sigmaTwo_re
#print axioms sigmaTwo_im
#print axioms moment_average
#print axioms moment_difference
#print axioms c0_identity
#print axioms polynomial_barrier
#print axioms weight_three_barrier
#print axioms weight_three_discriminant
#print axioms variance_product
end HopfMoment5
