import Std

/- Arithmetic cores for the moment-polynomial and geometric-lattice identities.
   Infinite products, moment existence and measure approximation are analytic. -/
namespace MomentLattice96

theorem pairedExponent (k m : Int) :
    k*(k-1-2*m) = (2*m+1-k)*((2*m+1-k)-1-2*m) := by grind

theorem pairedParity (k m : Int) :
    (2*m+1-k)%2 = 1-k%2 := by omega

theorem pairedNoFixed (k m : Int) : k ≠ 2*m+1-k := by omega

theorem nodeDifference (x y u v : Rat) (hx : x*u=1) (hy : y*v=1) :
    (x+u-2)-(y+v-2) = (x-y)*(1-u*v) := by
  have h1 := congrArg (fun z : Rat => z*v) hx
  have h2 := congrArg (fun z : Rat => z*u) hy
  grind

theorem firstCoefficient (a Q x : Rat) :
    (a+Q)^2*x - Q*x*(a*x+Q) - a*(a*x+Q) = -a*Q*(x-1)^2 := by grind

theorem tailExponent (j N : Int) :
    -j*(j-1)+2*N*j-N*(N+1) = -(j-N)*(j-N-1) := by grind

theorem momentTailExponent (j : Int) :
    j*(j+1)-2*j*j = -j*(j-1) := by grind

theorem secondDifference (x u q v : Rat) :
    (x*q+u*v-2)+(x*v+u*q-2)-2*(x+u-2) = (x+u)*(q+v-2) := by grind

theorem differencePositive (x u q v : Rat) (hx : 0 < x+u) (hq : 2 < q+v) :
    0 < (x*q+u*v-2)+(x*v+u*q-2)-2*(x+u-2) := by
  rw [secondDifference]
  exact Rat.mul_pos hx (by grind)

theorem subtractAtom (A B eps P R t w : Rat)
    (hA : 0 ≤ A) (hB : 0 ≤ B) (he : 0 ≤ eps) (hw : 0 ≤ w)
    (ht : 0 ≤ t) (hP : 0 ≤ P) (hR : 0 ≤ R)
    (ha : w ≤ A*P) (hb : t*w ≤ B*R)
    (hea : eps*A ≤ 1) (heb : eps*B ≤ 1) :
    0 ≤ P-eps*w ∧ 0 ≤ R-eps*t*w := by
  have h1 := Rat.mul_le_mul_of_nonneg_left ha he
  have h2 := Rat.mul_le_mul_of_nonneg_left hb he
  have h3 := Rat.mul_le_mul_of_nonneg_right hea hP
  have h4 := Rat.mul_le_mul_of_nonneg_right heb hR
  constructor <;> grind

#print axioms pairedExponent
#print axioms pairedParity
#print axioms pairedNoFixed
#print axioms nodeDifference
#print axioms firstCoefficient
#print axioms tailExponent
#print axioms momentTailExponent
#print axioms secondDifference
#print axioms differencePositive
#print axioms subtractAtom
end MomentLattice96
