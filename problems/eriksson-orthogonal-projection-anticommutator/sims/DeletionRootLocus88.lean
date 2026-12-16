import Lean

/-! Exact rational certificates for the weighted-deletion reentrant witness.
    The algebraic identities hold over characteristic zero; this file does not
    formalize real analysis, root existence, or the general root-locus theorem. -/
namespace DeletionRootLocus88

def phi (u : Rat) : Rat := u*(1-u)
def f (x u : Rat) : Rat := x*x-2*u*x-phi u

def u : Rat := 1/256
def v : Rat := 1/2
def w : Rat := 3/4

def Q (x : Rat) : Rat := phi u*f x v*f x w + phi v*f x u*f x w + phi w*f x u*f x v
def R (x : Rat) : Rat := phi u*phi v*f x w + phi u*phi w*f x v + phi v*phi w*f x u

def P (c x : Rat) : Rat :=
  1851328*x^4-2414432*x^3+(-364584+203748*c)*x^2+(21432-10716*c)*x+2295*(1-c)

theorem exact_weighted_polynomial (c x : Rat) :
    4194304*(Q x+c*R x)=P c x := by
  unfold Q R P f phi u v w
  grind

theorem four_sign_brackets :
    0 < P 6 (-1/10) ∧ P 6 0 < 0 ∧ 0 < P 6 (3/10) ∧ P 6 (1/2) < 0 ∧ 0 < P 6 1 := by
  unfold P
  grind

def b : Rat := -2414432/1851328
def c (t : Rat) : Rat := (-364584+203748*t)/1851328
def d (t : Rat) : Rat := (21432-10716*t)/1851328
def e (t : Rat) : Rat := 2295*(1-t)/1851328

def s1 : Rat := -b
def s2 (t : Rat) : Rat := -b*s1-2*c t
def s3 (t : Rat) : Rat := -b*s2 t-c t*s1-3*d t
def s4 (t : Rat) : Rat := -b*s3 t-c t*s2 t-d t*s1-4*e t
def s5 (t : Rat) : Rat := -b*s4 t-c t*s3 t-d t*s2 t-e t*s1
def s6 (t : Rat) : Rat := -b*s5 t-c t*s4 t-d t*s3 t-e t*s2 t

theorem nonreal_at_two_certificate : 9*s6 2-30*s4 2+25*s2 2 < 0 := by
  unfold s6 s5 s4 s3 s2 s1 b c d e
  grind
theorem nonreal_at_ten_certificate : s2 10 < 0 := by
  unfold s2 s1 b c
  grind

-- A factorization into four roots identifies the second moment and the
-- cubic-test squared moment with these Newton expressions. These are
-- identities in a characteristic-zero field, checked here over Rat.
def E1 (r s t z : Rat) := r+s+t+z
def E2 (r s t z : Rat) := r*s+r*t+r*z+s*t+s*z+t*z
def E3 (r s t z : Rat) := r*s*t+r*s*z+r*t*z+s*t*z
def E4 (r s t z : Rat) := r*s*t*z
def ps (k : Nat) (r s t z : Rat) := r^k+s^k+t^k+z^k

theorem newton2 (r s t z : Rat) :
    ps 2 r s t z = E1 r s t z * ps 1 r s t z-2*E2 r s t z := by
  unfold ps E1 E2
  grind

theorem newton3 (r s t z : Rat) :
    ps 3 r s t z = E1 r s t z * ps 2 r s t z-E2 r s t z*ps 1 r s t z+3*E3 r s t z := by
  unfold ps E1 E2 E3
  grind

theorem newton4 (r s t z : Rat) :
    ps 4 r s t z = E1 r s t z * ps 3 r s t z-E2 r s t z*ps 2 r s t z+E3 r s t z*ps 1 r s t z-4*E4 r s t z := by
  unfold ps E1 E2 E3 E4
  grind

theorem newton5 (r s t z : Rat) :
    ps 5 r s t z = E1 r s t z * ps 4 r s t z-E2 r s t z*ps 3 r s t z+E3 r s t z*ps 2 r s t z-E4 r s t z*ps 1 r s t z := by
  unfold ps E1 E2 E3 E4
  grind

theorem newton6 (r s t z : Rat) :
    ps 6 r s t z = E1 r s t z * ps 5 r s t z-E2 r s t z*ps 4 r s t z+E3 r s t z*ps 3 r s t z-E4 r s t z*ps 2 r s t z := by
  unfold ps E1 E2 E3 E4
  grind

theorem cubic_squared_moment (r s t z : Rat) :
    (3*r^3-5*r)^2+(3*s^3-5*s)^2+(3*t^3-5*t)^2+(3*z^3-5*z)^2 =
      9*ps 6 r s t z-30*ps 4 r s t z+25*ps 2 r s t z := by
  unfold ps
  grind

#print axioms exact_weighted_polynomial
#print axioms four_sign_brackets
#print axioms nonreal_at_two_certificate
#print axioms nonreal_at_ten_certificate
#print axioms newton2
#print axioms newton3
#print axioms newton4
#print axioms newton5
#print axioms newton6
#print axioms cubic_squared_moment
end DeletionRootLocus88
