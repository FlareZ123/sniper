import Std

/-! Agent151: exact arithmetic underpinning the first-zero-one four-pair
spectral reductions.  These theorems do not assert the graph-to-spectrum
bridge; that bridge and the endpoint identities are hypotheses of the
finite checker and the auxiliary reflection theorem. -/
namespace ThresholdMomentProduct151

/-- The middle mass times the two adjacent gaps is fixed by the moments. -/
theorem middle_mass (x y z c e g : Int) :
    (x+z)*(x*c+y*e+z*g) - (x*x*c+y*y*e+z*z*g) - x*z*(c+e+g)
      = (y-x)*(z-y)*e := by
  grind

/-- Once the middle mass is known, the first moment determines the last. -/
theorem last_mass (x y z c e g : Int) :
    (x*c+y*e+z*g) - x*(c+e+g) - (y-x)*e = (z-x)*g := by
  grind

/-- The oriented endpoint equation follows by eliminating the two positive
endpoint products. This is purely polynomial and uses no division. -/
theorem endpoint_elimination (b h bp hp t ell ellp : Int)
    (h1 : ellp*((t-2)*hp-t) = ell*((t-2)*h-t))
    (h2 : (b+1)*h*ell*bp = (bp+1)*hp*ellp*b) :
    ell * (t*((bp-b)*h*(hp-1)-b*(bp+1)*(h-hp)) - 2*h*hp*(bp-b)) = 0 := by
  grind

/-- D16's moment-compatible pair fails the raw zero endpoint equality. -/
theorem D16_product_obstruction :
    (154440 : Int)*((36-2)*4-36) ≠ 48384*((36-2)*9-36) := by decide

/-- The exact cleared auxiliary-polynomial difference identity.  Q=4D+t,
W=2D+1; the determinant formula gives 4 Q W n=(t-2)T m.
The normalized difference has common factor z^2+W z+2D-T/W. -/
theorem auxiliary_difference_cleared (z t D m T : Int) :
    -2*z*((2*z-t)*(16*t*(2*D-1)*m*(2*D+1)*(z*z-1)+32*t*T*m)
      -t*(z+1)*(16*m*(4*D+t)*(2*D+1)*(z*z-1)-16*(t-2)*T*m))
    = (z-1)*32*t*(t+2)*m*z*((2*D+1)*(z*z+(2*D+1)*z+2*D)-T) := by
  grind

/-- At a zero of H, the reflected H is nonzero (unless W or R is zero). -/
theorem quadratic_coprime_value (z W R : Rat)
    (hW : W ≠ 0) (hR : R ≠ 0) (h : z*z+W*z-R = 0) :
    z ≠ 0 ∧ z*z-W*z-R ≠ 0 := by
  constructor
  · intro hz
    subst z
    grind
  · intro hn
    have hz : W*z = 0 := by grind
    rcases Rat.mul_eq_zero.mp hz with hw | hz
    · exact hW hw
    · subst z
      grind

/-- The factor left after cancelling the common quadratic is reflected. -/
theorem reflected_value (a b k z : Rat) (hk : k ≠ 0) (hz : z ≠ 0)
    (h : (a+k*z)*(b-k*z) = a*b) : b = a+k*z := by
  have h0 : k*z*(b-a-k*z) = 0 := by grind
  rcases Rat.mul_eq_zero.mp h0 with h1 | h2
  · rcases Rat.mul_eq_zero.mp h1 with h3 | h3
    · exact False.elim (hk h3)
    · exact False.elim (hz h3)
  · grind

#print axioms quadratic_coprime_value
#print axioms reflected_value
#print axioms middle_mass
#print axioms last_mass
#print axioms endpoint_elimination
#print axioms D16_product_obstruction
#print axioms auxiliary_difference_cleared
end ThresholdMomentProduct151
