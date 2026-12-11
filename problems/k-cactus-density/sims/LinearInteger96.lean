import Lean

/-! Cleared-denominator identities for the first two bounded-hub corrections.
These verify symbolic algebra only, not the forest enumeration or asymptotics. -/
namespace LinearInteger96

def aa (q s : Int) : Int := 6*q*s*(s-1)
def bb (q s : Int) : Int := 6*q*(q-1)*s*(s-1)*(s-2)
def cc (q s : Int) : Int := 3*q*(q-1)*s*(s-1)*(s-2)*(s-3)
def dd (q s : Int) : Int := q*(q-1)*(q-2)*s*(s-1)*(s-2)*(s-3)*(6+6*(s-4)+(s-4)*(s-5))
def first (q s T U d : Int) : Int := aa q s*(U+T-2*d)+(bb q s+cc q s)*U
def second (q s T U d : Int) : Int := aa q s*(T-d-U)+bb q s*(4*U+T-3*d)+cc q s*(3*U+T-3*d)+dd q s*U

def famT (q : Int) : Int := 8*q-q*(q-1)^2-2
def degT (q s : Int) : Int := 5*q*s-q+2*s^2+5*s-1

theorem family_first (q : Int) : first q (q+1) (famT q) 2 (4*q)=0 := by
  simp [first, aa, bb, cc, famT]
  grind

theorem family_second (q : Int) : second q (q+1) (famT q) 2 (4*q) =
    -q^2*(q-1)*(q+1)*(q^5+3*q^4-5*q^3+3*q^2-14*q-12) := by
  simp [second, aa, bb, cc, dd, famT]
  grind

theorem degree_first (q s : Int) : first q (s+1) (degT q s-4*q*s) 2 (4*s) = first q s (degT q s) 2 (4*s) := by
  simp [first, aa, bb, cc, degT]
  grind

theorem degree_second (q s : Int) :
  second q (s+1) (degT q s-4*q*s) 2 (4*s)-second q s (degT q s) 2 (4*s) =
    6*s*q*(s-1)*(3*q^2*s-3*q^2-10*q*s+14*q+7*s-3) := by
  simp [second, aa, bb, cc, dd, degT]
  grind

theorem degree_sign_factored (q s : Int) :
  3*q^2*s-3*q^2-10*q*s+14*q+7*s-3 = (3*q-7)*(q-1)*(s-1)+4*q+4 := by grind

theorem q2_sign (s : Int) :
  3*2^2*s-3*2^2-10*2*s+14*2+7*s-3=13-s := by grind

-- At q=2, s=13, K=(N+863)/26, multiply by 26 to clear K.
def excKey (s N : Int) : Int :=
  let t := N+863+26*(3-2*s)
  let Q1 := (N-2)*(N-3)*(N-4)*(N-5)
  let Q2 := (N-3)*(N-4)*(N-5)
  let Q3 := (N-4)*(N-5)
  let Q4 := N-5
  let A := 2*s*(s-1)
  let B := 2*s*(s-1)*(s-2)
  let C := s*(s-1)*(s-2)*(s-3)
  (t-26)*Q1+A*((t-52)*Q2-(t-78)*Q3)+B*((t-78)*Q3-(t-104)*Q4)+C*((t-78)*Q3-(2*t-208)*Q4+(t-130))

theorem exception_key (N : Int) : excKey 14 N-excKey 13 N=312*(1003*N-5939) := by
  simp [excKey]
  grind

theorem family_poly_shift (x : Int) :
  (x+3)^5+3*(x+3)^4-5*(x+3)^3+3*(x+3)^2-14*(x+3)-12 =
    x^5+18*x^4+121*x^3+390*x^2+598*x+324 := by grind

#print axioms family_first
#print axioms family_second
#print axioms degree_first
#print axioms degree_second
#print axioms degree_sign_factored
#print axioms q2_sign
#print axioms exception_key
#print axioms family_poly_shift
end LinearInteger96
