import Std

theorem centered_quartic (u r : Int) :
    (u^2-1)*(u^2-9)-384*r = u^4-10*u^2+9-384*r := by
  grind

theorem binomial_curvature (n t : Int) :
    (n+t)*(n+1)-n*(n+t+1)=t := by
  grind

theorem phase_index (m t : Int) : (m+1)-(t+1)=m-t := by grind

theorem cubic_discriminant :
    let a : Int := 2; let b : Int := 65; let c : Int := 276; let d : Int := 327
    b*b*c*c - 4*a*c*c*c - 4*b*b*b*d - 27*a*a*d*d + 18*a*b*c*d = -5921160 := by decide +kernel

theorem tail_scalar : (16 : Nat) > 3 := by decide +kernel

#print axioms centered_quartic
#print axioms binomial_curvature
#print axioms phase_index
#print axioms cubic_discriminant
#print axioms tail_scalar
