import Std

set_option maxHeartbeats 800000

-- The single reduced rational norm defect has the product of the two
-- opposite reduced numerators as its numerator.
theorem oppositeDefect (a b n K e c a' : Int)
    (hK : K = 0 -> False) (he : b*(1+a*n)=K*e) (hc : a+b=K*c)
    (ha : b*n-1=K*a') : e-c=a*a' := by
  have h : K*(e-c-a*a')=0 := by grind
  have h' : K = 0 ∨ e-c-a*a' = 0 := Int.mul_eq_zero.mp h
  grind

-- The original norm equation gives the exact coupled product of U-V and U+V.
theorem scalarDifference (c e U V D P : Int)
    (h : c*U*U-e*V*V= -D*D*P*P*(e-c)) :
    c*(U-V)*(U+V)=(e-c)*(V*V-D*D*P*P) := by
  grind

-- The opposite normalized quadratic generators multiply to a rational
-- expression in E alone. These are the two cleared coefficient identities.
theorem coupledConstant (v v' p : Int) (hp : p=v+v') :
    (p*(v-1)+2*v')*(p*(v'-1)+2*v)+4*(p-1)*v*v'
      = p*p*((v-1)*(v'-1)+2*(p-1)) := by
  grind

theorem coupledLinear (v v' p : Int) (hp : p=v+v') :
    2*(p-1)*(p*(v-1)+2*v'+p*(v'-1)+2*v)=2*p*p*(p-1) := by
  grind

theorem digitDefect (v v' p : Int) (hp : p=v+v') :
    v*v'-(p-1)=(v-1)*(v'-1) := by
  grind

-- This exact identity makes the upper profile search invert a congruence
-- before it enumerates divisors c.
theorem profileDefect (D G K c b a n : Int)
    (h : D*D*G*K-1=a*n) (hb : b=c*K-a) :
    D*D*G*b-c=a*(c*n-D*D*G) := by
  grind

#print axioms oppositeDefect
#print axioms scalarDifference
#print axioms coupledConstant
#print axioms coupledLinear
#print axioms digitDefect
#print axioms profileDefect
