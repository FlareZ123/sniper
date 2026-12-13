import Std
open Lean.Grind

/- Scalar kernels for the simultaneous-diagonal two-dimensional
   square-kernel classification.  The incidence theorem, rank arguments,
   positive dependence and convex geometry are proved in prose. -/
namespace GaleCompression59

theorem nonparallelCombination [Field R] (x y u v a b : R)
    (hd : x*v-y*u ≠ 0)
    (hx : a*x+b*u=0) (hy : a*y+b*v=0) : a=0 ∧ b=0 := by
  have ha : a*(x*v-y*u)=0 := by grind
  have hb : b*(x*v-y*u)=0 := by grind
  constructor <;> grind

theorem pairProportional [Field R] (x x0 y y0 a : R)
    (h : y-y0=a*(x-x0)) : y-a*x=y0-a*x0 := by grind

theorem supportedPairCancels [Field R] (h1 h2 g1 g2 k1 k2 : R)
    (hh : h1 ≠ 0)
    (hr : h1*k2=h2*k1) (hg : h1*g1+h2*g2=0) :
    k1*g1+k2*g2=0 := by
  have hz : h1*(k1*g1+k2*g2)=0 := by grind
  grind

theorem complementaryPairCancels [CommRing R] (a b c d : R)
    (h : a+b+c+d=0) (h12 : a+b=0) : c+d=0 := by grind

theorem residualRatio [Field R] (h1 h2 k1 k2 c : R)
    (hk1 : k1 ≠ 0) (hk2 : k2 ≠ 0)
    (he : h1/k1-c=h2/k2-c) : h1*k2=h2*k1 := by
  have h : h1/k1=h2/k2 := by grind
  grind

theorem repeatedNonzero [Field R] (c d : R)
    (hc : c ≠ 0) (hd : d ≠ 0) : -(c/d) ≠ 0 := by grind

theorem squareBranch [Field R] (x y a : R)
    (h : x*x=(a*y)*(a*y)) : x=a*y ∨ x= -(a*y) := by
  have hz : (x-a*y)*(x+a*y)=0 := by grind
  grind

theorem affineSquareBranch [Field R] (x x0 y y0 a : R)
    (h : y-y0=a*(x-x0)) (hc : y0-a*x0=0) : y=a*x := by grind

theorem completeFiberSquare [CommRing R] (qw qv cross base plus delta : R)
    (hp : plus=qw+2*cross+qv) (hd : delta=qw+2*cross+base) :
    delta=plus+base-qv := by grind

theorem metricScalar [Field R] (g h : R)
    (hh : h ≠ 0) (he : g*h=1) : g=1/h := by grind

theorem normalizedMomentPencil [CommRing R] (q0 q1 q2 r0 r1 r2 s p : R)
    (h0 : q0=r0) (h1 : q1=r1) (h2 : q2=r2) :
    q2-s*q1+p*q0=r2-s*r1+p*r0 := by grind

-- A dyadic pair multiplies a projected exponent gamma by its smaller
-- occupancy b: gamma>=1 means b^(1-gamma)<=1.  Numerator checks for
-- gamma=4/3 and 15/11.
theorem simpleFiberExponent : (3:Int)-4 < 0 := by decide

theorem repeatedFiberExponent : (11:Int)-15 < 0 := by decide

#print axioms nonparallelCombination
#print axioms pairProportional
#print axioms supportedPairCancels
#print axioms complementaryPairCancels
#print axioms residualRatio
#print axioms repeatedNonzero
#print axioms squareBranch
#print axioms affineSquareBranch
#print axioms completeFiberSquare
#print axioms metricScalar
#print axioms normalizedMomentPencil
#print axioms simpleFiberExponent
#print axioms repeatedFiberExponent
end GaleCompression59
