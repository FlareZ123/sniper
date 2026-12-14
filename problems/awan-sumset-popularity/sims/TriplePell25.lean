import Lean

set_option maxHeartbeats 2000000

namespace TriplePell25

/-- Cleared-denominator same-Gram rank-one compatibility factors. -/
theorem compatibility_factor (k u : Int) :
    let s := 1+u
    let L := 1+(4*k-1)*u
    let tr := 8*k*u+4*k-3*u-1
    let dt := (2*k-1)*L
    let hn := 4*k*k*u+4*k*k-k*u-3*k+1
    let an := 16*k*k*k*u*u+32*k*k*k*u+16*k*k*k-8*k*k*u*u-36*k*k*u-20*k*k+k*u*u+18*k*u+9*k-3*u-1
    let wn := -(12*k*u+8*k-3*u-1)
    let zn := 16*s*hn-wn*wn
    let bn := hn*tr*an-2*s*dt*hn*hn-an*an
    let qn := wn*(hn*tr-2*an)-8*s*hn*hn
    let f1 := 20*k*u+16*k-9*u-7
    let f2 := 16*k*k*u*u-8*k*u*u+24*k*u+16*k+u*u-10*u-7
    let f3 := 64*k*k*u*u+64*k*k*u+16*k*k-48*k*u*u-24*k*u+8*k+9*u*u-2*u-7
    (wn*wn-zn)^2*bn-zn*qn^2 = L*f1*hn^2*f2*f3 := by
  dsimp
  grind

/-- The discriminant of the final quadratic in k. -/
theorem final_discriminant (u : Int) :
    let a := 16*(2*u+1)^2
    let b := -48*u*u-24*u+8
    let c := 9*u*u-2*u-7
    b*b-4*a*c = 512*(u+1)^3 := by
  dsimp
  grind

/-- Norm conic + integrality congruence: exact polynomial certificate, no division. -/
theorem modular_identity (n t w x y : Int) :
    let a := 2*n*(n+t)
    let b := t*w
    let A := 6*n*n-2*t*n
    let B := 4*n*w
    let C := 6*n*n+2*t*n
    let l := a*x+b*y
    b*b*(A*x*x+B*x*y+C*y*y) =
      (-2*n*t*(4*n*n+n*t+t*t)*(w*w-8*n*n) +
       8*n^3*(3*n-t)*(t*t+n*n))*x*x +
      l*((B*b-2*C*a)*x+C*l) := by
  dsimp
  grind

/-- Discriminant square for a quadratic root. -/
theorem discriminant_to_square (a b c k : Int)
    (h : a*k*k+b*k+c=0) :
    (2*a*k+b)^2 = b*b-4*a*c := by
  grind

#print axioms compatibility_factor
#print axioms final_discriminant
#print axioms modular_identity
#print axioms discriminant_to_square
end TriplePell25
