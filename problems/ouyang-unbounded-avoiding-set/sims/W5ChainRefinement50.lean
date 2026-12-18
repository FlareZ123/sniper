import Lean

/- Arithmetic consequences of the strict-interior point count.
   Geometric premises are proved analytically in the A137 manuscript. -/
namespace W5ChainRefinement50

theorem strictInteriorDominatesExcess (s u v w q : Nat)
    (hs : 1 <= s) (hq : 2*q = s*(s+1)) :
    1+u+v+w <= q+s*(u+v+w)+u*v+u*w+v*w := by
  have hprod : 1*2 <= s*(s+1) := Nat.mul_le_mul hs (by omega)
  have hq1 : 1 <= q := by omega
  have hsum : u+v+w <= s*(u+v+w) := by
    calc
      u+v+w = 1*(u+v+w) := by omega
      _ <= s*(u+v+w) := Nat.mul_le_mul_right (u+v+w) hs
  omega

theorem refinedTreeCharge (X Y d2 d3 a r E G H loss S : Nat)
    (hLocal : 4*X+9+d3+2*E+2*G+2*S <= 2*Y+d2+loss)
    (hLoss : loss+2*H <= 2*d2+2*a)
    (hTriangle : 18+S <= E+G+H)
    (hCost : 2*r+3*a <= d2) :
    12*X+135+3*d3+4*r+2*S <= 6*Y+11*d2 := by omega

theorem refinedAllTriangleCharge (r d2 G S t Q : Nat)
    (hGood : 18+2*r <= d2+G)
    (hPoints : G+S+3*t <= Q) :
    18+2*r+S+3*t <= Q+d2 := by omega

#print axioms strictInteriorDominatesExcess
#print axioms refinedTreeCharge
#print axioms refinedAllTriangleCharge
end W5ChainRefinement50
