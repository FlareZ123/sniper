import Std

namespace SquareCoreResidues3

-- All denominators in the square-core telescoper are cleared.
theorem telescope (r s t u : Int) :
  let A := (r+1)*(r+2)
  let B := (s+1)*(s+2)
  let q := fun v : Int => ((r+2)*t+r-(r+1)*v)*((s+2)*t+s-(s+1)*v)
  (u+r)*(u+s)*q (u+1)-(u-1)*(u-1)*q u =
    (t-u)*(t-u)*(A*B+(u-1)*((r+2)*B+(s+2)*A))+
      (t-u)*(u-1)*((u+r)*B+(u+s)*A) := by
  dsimp
  grind

theorem single_arm (t u : Int) :
  -3*(t-u)*(u+1)*(u+2)-(u+1)*(u+2)*(2*u+3)+
  (t-u-1)*(t-u)*(t-u+1)+(t+1)*(t+2)*(2*t+3) =
  3*(t+1)*(t+2)*(t-u) := by grind

theorem fifth_identity (t k a b c d e : Int) :
    let s1 := a+b+c+d+e
    let s2 := a*b+a*c+a*d+a*e+b*c+b*d+b*e+c*d+c*e+d*e
    let s3 := a*b*c+a*b*d+a*b*e+a*c*d+a*c*e+a*d*e+b*c*d+b*c*e+b*d*e+c*d*e
    let s4 := a*b*c*d+a*b*c*e+a*b*d*e+a*c*d*e+b*c*d*e
    (t+a)*(t+b)*(t+c)*(t+d)*(t+e) =
      (t+k)*(t^4+(s1-k)*t^3+(s2-k*s1+k^2)*t^2+
        (s3-k*s2+k^2*s1-k^3)*t+(s4-k*s3+k^2*s2-k^3*s1+k^4))+
      (a-k)*(b-k)*(c-k)*(d-k)*(e-k) := by
  dsimp
  grind

theorem radix_five (z q a b c d e : Int) :
    q*z*z*z*z*z+z*z*z*z*a+z*z*z*b+z*z*c+z*d+e =
      q*z^5+a*z^4+b*z^3+c*z^2+d*z+e := by grind

end SquareCoreResidues3
#print axioms SquareCoreResidues3.telescope
#print axioms SquareCoreResidues3.single_arm
#print axioms SquareCoreResidues3.fifth_identity
#print axioms SquareCoreResidues3.radix_five
