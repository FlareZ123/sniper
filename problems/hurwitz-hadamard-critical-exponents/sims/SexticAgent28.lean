import Std

namespace SexticAgent28

theorem expansion (a b z e : Int) :
    let d := a-1-z
    let k := b-e-z
    k*(d-k)-e*d*d =
      a*b-b*b-b+2*e*b+e*a-e*e-a*z+b*z+z-e*a*a-e*z*z+2*e*a*z-3*e*z := by
  dsimp
  grind

theorem rem_at_root (a b z e x : Int) (h : x*x+x+e=0) :
    x*x*x+a*x*x+b*x+e*z =
      -(a-1-z-(b-e-z))*x-e*(a-1-z) := by
  grind

theorem ratio_identity (d k e : Int) :
    d*d*e-d*k+k*k = -(k*(d-k)-e*d*d) := by grind

#print axioms expansion
#print axioms rem_at_root
#print axioms ratio_identity
end SexticAgent28
