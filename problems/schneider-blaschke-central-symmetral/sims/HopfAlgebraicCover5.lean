import Std

namespace HopfAlgebraicCover5
open Lean.Grind

theorem normalIndicial {R : Type u} [CommRing R] (k a : R) :
    k*(k-1)+2*a*k = k*(k+2*a-1) := by grind

theorem sharedSimpleElimination {R : Type u} [CommRing R] (k kap : R) :
    (4*k+1)^2*(kap^2-1+8*k*(k+1)) - 48*k^2*(k+1)*(3*k+1)
    = ((4*k+1)*kap+4*k^2-1)*((4*k+1)*kap-4*k^2+1) := by grind

theorem densityLeading {R : Type u} [CommRing R] (k q c : R) :
    c*(q^2*k*(k-1)*c*(k*(k-1)*c)-(q*k*(k-1)*c)^2)
      +(q*k*c)^2*(k*(k-1)*c)+(k*c)^2*(q^2*k*(k-1)*c)
      +2*(q*k*c)*(k*c)*(q*k*(k-1)*c)
    = 4*q^2*k^3*(k-1)*c^3 := by grind

theorem noZero (j : Int) (h : 0 = 2*j+1) : False := by omega
theorem noOne (r j : Int) (h : 2*r = 2*j+1) : False := by omega
theorem noShift (r a j : Int) (h : 2*r-4*a = 2*j+1) : False := by omega
theorem noTwo (r j : Int) (h : 4*r = 2*j+1) : False := by omega
theorem noCubicPole (a : Int) (h : 3*a = -2) : False := by omega
theorem oddDegreeObstruction (n l : Int) (h : 4*l = 2*(2*n+1)) : False := by omega
theorem spinDegreeObstruction (n l : Int) (h : 4*(2*l) = 2*(4*n+2)) : False := by omega

end HopfAlgebraicCover5
#print axioms HopfAlgebraicCover5.normalIndicial
#print axioms HopfAlgebraicCover5.sharedSimpleElimination
#print axioms HopfAlgebraicCover5.densityLeading
#print axioms HopfAlgebraicCover5.noZero
#print axioms HopfAlgebraicCover5.noOne
#print axioms HopfAlgebraicCover5.noShift
#print axioms HopfAlgebraicCover5.noTwo
#print axioms HopfAlgebraicCover5.noCubicPole
#print axioms HopfAlgebraicCover5.oddDegreeObstruction
#print axioms HopfAlgebraicCover5.spinDegreeObstruction
