import Lean
open Lean.Grind

/-! Algebraic core for d=3 covering-radius results in every extension
 degree. The full theorem also uses finite-field subfields, dimension,
 trace duality, Hasse--Weil, and the published rank-five 2-club
 nonexistence. These are proved or cited in the companion manuscript,
 not introduced as custom axioms here. -/
namespace ClubThreeAllDegrees
variable {F : Type} [Field F]

-- A nonzero alternating component in the last two coordinates forces
-- both rank-one factors to have zero first coordinate, in every characteristic.
theorem alternatingPlane (a0 a1 a2 b0 b1 b2 : F)
    (h01 : a0*b1-a1*b0=0) (h02 : a0*b2-a2*b0=0)
    (h12 : a1*b2-a2*b1≠0) : a0=0 ∧ b0=0 := by
  have hA : a0*(a1*b2-a2*b1)=0 := by grind
  have hB : b0*(a1*b2-a2*b1)=0 := by grind
  grind

-- The irreducible quadratic obstruction for a 5 by 3 (or taller) coset.
-- Multiplication moments of a^2,b^2 vanish after the first-column test;
-- k is the freely varying moment of ab. The displayed rank-one minor
-- is then exactly minus a root-free quadratic.
theorem irreducibleQuadraticObstruction (s p : F)
    (rootFree : ∀ k : F, k^2-s*k+p≠0)
    (a b c d k : F) (h1 : a*c=1) (h2 : b*d= -p)
    (h3 : a*d=s-k) (h4 : b*c= -k) : False := by
  have hz : k^2-s*k+p=0 := by grind
  exact rootFree k hz

-- Rank-one displacement identity for the rectangular Hankel family.
theorem hankelDisplacement (a b c y0 y1 y2 : F) :
    a*(b*y2-c*y1) - b*((b*y1-c*y0)+(a*y2-b*y1)) +
       c*(a*y1-b*y0)=0 := by grind only

theorem hankelAvoidance (a b c y0 y1 y2 y3 : F)
    (h00 : a*y1-b*y0=1) (h01 : a*y2-b*y1=0)
    (h02 : a*y3-b*y2=1) (h10 : b*y1-c*y0=1)
    (h11 : b*y2-c*y1=0) (h12 : b*y3-c*y2=0) : False := by
  have h := hankelDisplacement a b c y0 y1 y2
  have h' := hankelDisplacement a b c y1 y2 y3
  rw [h00,h01,h10,h11] at h
  rw [h01,h02,h11,h12] at h'
  have hb : b=0 := by grind
  have hc : c=0 := by grind
  grind

-- Multiplication of Frobenius graph elements. The tensor-isomorphism
-- argument proves that A,B,C can vary independently in the cubic field;
-- this identity checks the exact ambient product expansion.
theorem graphProduct (x y xq yq beta gamma : F) :
    (x+beta*xq)*(y+gamma*yq) =
      x*y+beta*(xq*y)+gamma*(x*yq)+beta*gamma*(xq*yq) := by grind only

-- After gamma=t beta and beta quadratic, mod the E beta line the
-- product coordinate is A - t p A^q.
theorem graphQuadraticReduction (A Aq B C beta t s p : F)
    (hq : beta^2=s*beta-p) :
    A+t*beta^2*Aq+beta*B+t*beta*C =
      (A-t*p*Aq)+beta*(t*s*Aq+B+t*C) := by grind

-- If the minimal polynomial degree of beta over E exceeds two,
-- the E-independent coordinates (1,beta,beta²) separate the two terms.
-- This is the coordinate form of disjointness and injectivity.
theorem graphIndependentCoordinates (A B Aq t : F)
    (h0 : A=0) (h1 : B=0) (h2 : t*Aq=0) (ht : t≠0) :
    A=0 ∧ B=0 ∧ Aq=0 := by grind

-- Transposed 2-subfield displacement obstruction in scalar form.
-- k denotes b-a alpha, encoded by two basis coordinates; k v=-a v
-- and v !=0 imply k=-a, hence the alpha coefficient a must vanish.
theorem quadraticHeadCancellation (k v a : F) (hv : v≠0)
    (h : k*v=(-a)*v) : k= -a := by grind

-- Two distinct slopes have an actual intersection, not just a counting
-- bound. This is the only overlap fact needed for the A50 q-line argument.
theorem affineLinesIntersect (a b c d : F) (h : a≠b) :
    ∃ x y : F, y=a*x+c ∧ y=b*x+d := by
  refine ⟨(d-c)/(a-b),a*((d-c)/(a-b))+c, rfl, ?_⟩
  grind

-- Rank-one block with fixed first diagonal p != 0 determines the last
-- diagonal in terms of its two off-diagonals.
theorem forcedDiagonal (p u v l s k : F) (hp : p≠0)
    (h : p*(s-l)=(u-k)*(v-k)) : l=s-(u-k)*(v-k)/p := by grind

-- Arithmetic identity used in the count of full-length maximal-radius
-- scalar classes; e3,e4,e6 are the exact subfield divisibility indicators.
theorem maxClassCount (q g e3 e4 e6 : Int) :
    e3+e4+e6*(q^4-2*q^3+g-1)=
      e3+e4+e6*((q-2)*q^3+g-1) := by grind only

#print axioms alternatingPlane
#print axioms irreducibleQuadraticObstruction
#print axioms hankelDisplacement
#print axioms hankelAvoidance
#print axioms graphProduct
#print axioms graphQuadraticReduction
#print axioms graphIndependentCoordinates
#print axioms quadraticHeadCancellation
#print axioms affineLinesIntersect
#print axioms forcedDiagonal
#print axioms maxClassCount
end ClubThreeAllDegrees
