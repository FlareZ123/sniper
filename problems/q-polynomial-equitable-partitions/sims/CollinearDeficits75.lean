import Std

namespace CollinearDeficits75
open Lean.Grind

-- Algebraic cancellation in the first-moment gate for a single internal edge.
theorem singleEdgeThree {R : Type} [Field R] (a b w l c : R)
    (hab : a ≠ b) (ha : b = l*a+c) (hb : a = l*b+c)
    (hw : 0 = l*w+c) : l = -1 ∧ a+b = c ∧ w = c := by
  have h : (l+1)*(a-b) = 0 := by grind
  have h' : a-b ≠ 0 := by grind
  have hl : l = -1 := by grind
  grind

-- The only subsets with the common sum c are the twin pair and its complement.
theorem threeSignature {R : Type} [Field R] (a b w : R)
    (ha : a ≠ 0) (hb : b ≠ 0) (hw : w ≠ 0)
    (haw : a ≠ w) (hbw : b ≠ w) (hs : a+b = w)
    (i j k : Bool)
    (he : (if i then a else 0)+(if j then b else 0)+(if k then w else 0) = w) :
    i = j := by
  cases i <;> cases j <;> cases k <;> simp_all <;> grind

-- In a padded quadratic neighbor polynomial, an edge and its transpose give
-- this linear relation. Two different neighbors force both antisymmetric coefficients to vanish.
theorem twoNeighborsSymmetry {R : Type} [Field R] (x y z a b c : R)
    (hy : y ≠ z) (h1 : (1-a)*(x+y) = c+b)
    (h2 : (1-a)*(x+z) = c+b) : a = 1 ∧ b = -c := by
  have h : (1-a)*(y-z) = 0 := by grind
  have h' : y-z ≠ 0 := by grind
  grind

-- Two distinct local twin pairs cannot have the same quadratic and cubic moments.
-- The pair sums come from the quadratic equation; this is the cubic-product gate.
theorem twinPairProduct {R : Type} [Field R] (a b x y k l m : R)
    (hk : k ≠ 0) (hs : a+b = x+y)
    (h1 : k*(a*a+a*b+b*b)+l*(a+b)+m = 0)
    (h2 : k*(x*x+x*y+y*y)+l*(x+y)+m = 0) :
    a*b = x*y := by
  have h : k*(a*b-x*y) = 0 := by grind
  grind

-- A true-twin pair in a triangle forces lambda=-1. A third neighbor of
-- the triangle's other vertex then has zero coordinate, which is forbidden.
theorem pawMomentImpossible {R : Type} [Field R]
    (a b w v l c : R) (hab : a ≠ b) (hv : v ≠ 0)
    (ha : b+w = l*a+c) (hb : a+w = l*b+c)
    (hw : a+b+v = l*w+c) : False := by
  have h : (l+1)*(a-b) = 0 := by grind
  have h' : a-b ≠ 0 := by grind
  have hl : l = -1 := by grind
  exact hv (by grind)

-- If the symmetric monic polynomial divides the antisymmetrized remainder,
-- the factors (X-a),(Y-a) can be canceled in the polynomial ring. At an
-- edge joining the unique deficient vertex a to its nondeficient neighbor b,
-- the remaining factor is the following scalar expression. It must vanish.
theorem uniqueDeficitRemainder {R : Type} [Field R]
    (t qa qb : R) (ha : qa ≠ 0) (hb : qb = 0)
    (he : t*(qa-qb) = 0) : t = 0 := by grind

-- Deficit staircase threshold and the two distinct grades in its conclusion.
theorem deficitGradeIndices (s D : Nat) (hs : D+3 ≤ s) :
    1 ≤ D+1 ∧ D+1 < s ∧ 1 ≤ s-1 ∧ s-1 < s ∧ D+1 ≠ s-1 ∧
    (D+1)+(s-1)=s+D := by omega

#print axioms singleEdgeThree
#print axioms threeSignature
#print axioms twoNeighborsSymmetry
#print axioms twinPairProduct
#print axioms pawMomentImpossible
#print axioms uniqueDeficitRemainder
#print axioms deficitGradeIndices

end CollinearDeficits75
