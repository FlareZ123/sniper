import Std

/- Scalar identities used in the exact factorial-rank and linearization proofs.
   Infinite products, interpolation and measure existence are analytic. -/
namespace FactorialMoments96

theorem linearizationStep (x y z : Rat) :
    x*(1-y)*(1-z)+(1-x)*(1-x*y*z)=(1-x*y)*(1-x*z) := by grind

theorem nodeFactor (x y u v : Rat) (hx : x*u=1) (hy : y*v=1) :
    (x+u-2)-(y+v-2)=x*(1-y*u)*(1-u*v) := by
  have h1 := congrArg (fun z : Rat => z*v) hx
  have h2 := congrArg (fun z : Rat => z*u) hy
  grind

theorem fallingStep (x w v : Rat) (hx : 0 < x) (h : v < w) :
    1-w*x < 1-v*x := by
  have h1 := Rat.mul_lt_mul_of_pos_right h hx
  grind

theorem rankExponent (n : Int) : 2*n*n-n*(n-1)=n*(n+1) := by grind

theorem dominanceExponent (n j : Int) : j*j+j*(n-j)=j*n := by grind

theorem nextMomentGrowth (n j : Int) : n*n-j*n=n*(n-j) := by grind

theorem thresholdPhysical (D : Nat) : 2*(D+1)=2*D+2 := by omega

theorem thresholdAmbient (D : Nat) : 2*(2*D+1)=4*D+2 := by omega

theorem residueSigns (m i : Nat) (h : i < m) :
    (2*m+1-(2*i+1))%2=0 ∧ (2*m+1-(2*i+2))%2=1 := by omega

#print axioms linearizationStep
#print axioms nodeFactor
#print axioms fallingStep
#print axioms rankExponent
#print axioms dominanceExponent
#print axioms nextMomentGrowth
#print axioms thresholdPhysical
#print axioms thresholdAmbient
#print axioms residueSigns
end FactorialMoments96
