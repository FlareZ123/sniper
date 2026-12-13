import Std

namespace CurveSupport127

variable {R : Type} [Lean.Grind.CommRing R]

-- Polynomial identity underlying the Lorentz-normalized cone comparison.
theorem factorComparison (u v t : R) :
    (u*u-t)-(v*v-t) = (u-v)*(u+v) := by grind

-- Squared norm identity for a radial tangent pair; a, b are the axial
-- coordinate and the squared transverse norm, respectively.
theorem radialPolynomial (s a b : R) :
    (s-a)*(s-a) - (s*s-1)*b =
      (1-b)*s*s - 2*a*s + a*a+b := by grind

-- The cone equation, written in coordinates without norms or square roots.
theorem coneIdentity (x y z u v w : R) :
    (x*u+y*v+z*w-1)^2 - (x^2+y^2+z^2-1)*(u^2+v^2+w^2-1) =
      (x-u)^2+(y-v)^2+(z-w)^2 - ((y*w-z*v)^2+(z*u-x*w)^2+(x*v-y*u)^2) := by
  grind

-- Minkowski squared-norm difference of the reflected/scaled vector.
theorem lorentzShift (l n1 n2 n3 h x1 x2 x3 t : R) :
    ((l*n1-x1)^2+(l*n2-x2)^2+(l*n3-x3)^2-(l*h-t)^2) -
      (x1^2+x2^2+x3^2-t^2) =
      l*(l*(n1^2+n2^2+n3^2-h^2)-2*(x1*n1+x2*n2+x3*n3-t*h)) := by
  grind

-- The torus equation, with d the squared half-chord length.  The scaled
-- polynomial is valid also at the unit-pair endpoint 4*d=1.
theorem torusIdentity (s d e : R) :
    (s+d)^2 - 4*d*e - (s-e) =
      (s-d)^2-(1-4*d)*(s-e) := by grind

end CurveSupport127

namespace CurveSupport127
variable {R : Type} [Lean.Grind.Field R]

theorem lorentzLambdaUnique (l l' n k : R)
    (hn : n ≠ 0) (h1 : l*n=k) (h2 : l'*n=k) : l=l' := by grind

theorem lorentzNullForce (l n k : R) (hl : l ≠ 0) (hn : n = 0)
    (h : l*(l*n-k)=0) : k=0 := by grind

-- Three distinct collinear cone points force the line restriction to vanish.
theorem quadraticThreeRoots (a b c x y z : R)
    (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z)
    (hx : a*x*x+b*x+c=0) (hy : a*y*y+b*y+c=0)
    (hz : a*z*z+b*z+c=0) : a=0 ∧ b=0 ∧ c=0 := by
  have h1 : (x-y)*(a*(x+y)+b)=0 := by grind
  have h2 : (x-z)*(a*(x+z)+b)=0 := by grind
  have h3 : a*(x+y)+b=0 := by grind
  have h4 : a*(x+z)+b=0 := by grind
  have h5 : a*(y-z)=0 := by grind
  have ha : a=0 := by grind
  have hb : b=0 := by grind
  have hc : c=0 := by grind
  exact ⟨ha,hb,hc⟩

end CurveSupport127

#print axioms CurveSupport127.factorComparison
#print axioms CurveSupport127.radialPolynomial
#print axioms CurveSupport127.coneIdentity
#print axioms CurveSupport127.lorentzShift
#print axioms CurveSupport127.torusIdentity
#print axioms CurveSupport127.lorentzLambdaUnique
#print axioms CurveSupport127.lorentzNullForce
#print axioms CurveSupport127.quadraticThreeRoots
