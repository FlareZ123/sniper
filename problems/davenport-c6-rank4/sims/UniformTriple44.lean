import Lean
open Lean.Grind

set_option maxHeartbeats 1000000

namespace UniformTriple44
variable {K : Type} [Field K]

/-- The diagonal 2I-J map is injective when 2 is nonzero. -/
theorem invertible_cross (h2 : Not ((2 : K) = 0))
    (a b c d : K)
    (h0 : 2*a-(a+b+c+d)=0)
    (h1 : 2*b-(a+b+c+d)=0)
    (h2' : 2*c-(a+b+c+d)=0)
    (h3 : 2*d-(a+b+c+d)=0) :
    a=0 /\ b=0 /\ c=0 /\ d=0 := by
  have hab : 2*a=2*b := by grind
  have hac : 2*a=2*c := by grind
  have had : 2*a=2*d := by grind
  have ab : a=b := by grind
  have ac : a=c := by grind
  have ad : a=d := by grind
  have ha : 2*a=0 := by grind
  have az : a=0 := by grind
  grind

/-- Constant multiplication by the matrix 3J-2I forces constant coordinates. -/
theorem constant_coordinates (h2 : Not ((2 : K) = 0))
    (a b c d m : K)
    (h0 : 3*(a+b+c+d)-2*a=m)
    (h1 : 3*(a+b+c+d)-2*b=m)
    (h2' : 3*(a+b+c+d)-2*c=m)
    (h3 : 3*(a+b+c+d)-2*d=m) :
    a=b /\ a=c /\ a=d := by
  grind

/-- Pair-coset G4 sums plus the w=b+3a contraction force constant aa values. -/
theorem pair_sums_constant (h2 : Not ((2 : K) = 0))
    (u0 u1 u2 u3 v0 v1 v2 v3 m n : K)
    (h0 : u0+3*v0=m) (h1 : u1+3*v1=m)
    (h2' : u2+3*v2=m) (h3 : u3+3*v3=m)
    (h01 : 4-v0-v1-u2-u3=n)
    (h02 : 4-v0-v2-u1-u3=n)
    (h03 : 4-v0-v3-u1-u2=n)
    (h12 : 4-v1-v2-u0-u3=n) :
    v0=v1 /\ v0=v2 /\ v0=v3 := by
  have hd12 : u1-v1=u2-v2 := by grind
  have hd13 : u1-v1=u3-v3 := by grind
  have hd01 : u0-v0=u1-v1 := by grind
  have hd02 : u0-v0=u2-v2 := by grind
  have hd03 : u0-v0=u3-v3 := by grind
  have h01' : 2*(2*(v0-v1))=0 := by grind
  have h02' : 2*(2*(v0-v2))=0 := by grind
  have h03' : 2*(2*(v0-v3))=0 := by grind
  have hh01 : 2*(v0-v1)=0 := by grind
  have hh02 : 2*(v0-v2)=0 := by grind
  have hh03 : 2*(v0-v3)=0 := by grind
  grind

/-- Three equal diagonal sums force the common value 1/3 without using division. -/
theorem diagonal_sums (a b c d : K)
    (h0 : b+c+d=1) (h1 : a+c+d=1)
    (h2 : a+b+d=1) (h3 : a+b+c=1) :
    3*a=1 /\ 3*b=1 /\ 3*c=1 /\ 3*d=1 := by
  grind

/-- Scalar final contradiction: b=lambda*a is impossible if b differs from a
    and T(a,a,a)=T(b,a,a)=1. -/
theorem collinear_finish (lambda t : K) (h0 : t=1)
    (h1 : lambda*t=1) : lambda=1 := by grind

#print axioms invertible_cross
#print axioms constant_coordinates
#print axioms pair_sums_constant
#print axioms diagonal_sums
#print axioms collinear_finish
end UniformTriple44
