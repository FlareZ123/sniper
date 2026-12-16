import Std
open Lean.Grind

-- Algebraic kernels only. The real incidence geometry and crossing lemma
-- are proved/cited in the accompanying manuscript, not asserted in Lean.
def norm3 [CommRing R] (x y z : R) : R := x*x+y*y+z*z
def dot3 [CommRing R] (x y z a b c : R) : R := x*a+y*b+z*c

theorem commonSpherePlane [CommRing R] (x y z a b c d e f : R)
    (h1 : norm3 (x-a) (y-b) (z-c) = 1)
    (h2 : norm3 (x-d) (y-e) (z-f) = 1) :
    2*dot3 x y z (d-a) (e-b) (f-c) = norm3 d e f - norm3 a b c := by
  simp [norm3,dot3] at *
  grind

theorem circleTwoCenters [CommRing R] (r t : R) (h : r*r+t*t=1) :
    r*r+(-t)*(-t)=1 := by grind

-- q is represented as p+u. a is the numerator at p, b its increment,
-- t is the denominator at p, s its increment.
theorem projectiveNumerator [Field R] (a b t s : R) (ht : t ≠ 0)
    (hs : t+s ≠ 0) :
    (t+s)*((a+b)/(t+s)-a/t)=b-(a/t)*s := by
  have h : (t+s)*((a+b)/(t+s))=a+b := by grind
  have h2 : t*(a/t)=a := by grind
  calc
    _ = (t+s)*((a+b)/(t+s))-(t+s)*(a/t) := by grind
    _ = _ := by rw [h]; grind

theorem projectiveOddPart [CommRing R] (q t s : R) :
    (q-(t+s)^2)-(q-(t-s)^2) = -4*t*s := by grind

theorem projectiveNoOddIdentity [Field R] (q t s : R)
    (h4 : (4:R) ≠ 0) (ht : t ≠ 0)
    (hp : q=(t+s)^2) (hm : q=(t-s)^2) : s=0 := by
  have h : 4*t*s=0 := by grind
  grind

theorem polarizationKernel [CommRing R] (q t cross : R) :
    (q+t+2*cross)-(q+t-2*cross)=4*cross := by grind

theorem homogeneousMetric [CommRing R] (a b c d e f x y z : R) :
    a*(-x)^2+b*(-y)^2+c*(-z)^2+2*d*(-x)*(-y)+2*e*(-x)*(-z)+2*f*(-y)*(-z)
      = a*x^2+b*y^2+c*z^2+2*d*x*y+2*e*x*z+2*f*y*z := by grind

-- Quadratic velocity: for a homogeneous cubic L=x.Q(x), its directional
-- derivative is h.Q(x)+2*x.B(x,h), with B symmetric. At an exceptional
-- direction x.B(x,h)=0. Thus h.Q(x)=0 when L is identically zero.
theorem tangentDerivative [CommRing R] (hQ xB : R)
    (h : hQ+2*xB=0) (hB : xB=0) : hQ=0 := by grind

theorem vanishingAlongNormal [Field R] (a b : R) (ha : a ≠ 0)
    (h : a*b=0) : b=0 := by grind

theorem productConstraint [Field R] (l a b : R)
    (h1 : l*a=0) (h2 : l*b=0) : l=0 ∨ (a=0 ∧ b=0) := by
  by_cases h : l=0
  · exact Or.inl h
  · exact Or.inr ⟨by grind,by grind⟩

#print axioms commonSpherePlane
#print axioms circleTwoCenters
#print axioms projectiveNumerator
#print axioms projectiveOddPart
#print axioms projectiveNoOddIdentity
#print axioms polarizationKernel
#print axioms homogeneousMetric
#print axioms tangentDerivative
#print axioms vanishingAlongNormal
#print axioms productConstraint
