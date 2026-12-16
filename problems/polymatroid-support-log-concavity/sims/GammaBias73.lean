import Std

namespace GammaBias73

-- The exact rational lower bound on the expected square of a 3x3
-- determinant: e,o count its available even and odd permutations.
-- The factor 1/sqrt(2) in the expectation is bounded below by 2/3.
theorem third_minor_lower (e o : Int)
    (he : 0 ≤ e ∧ e ≤ 3) (ho : 0 ≤ o ∧ o ≤ 3)
    (hn : 1 ≤ e+o) :
    3*(e+o-e*o)+e*(e-1)+o*(o-1) ≥ 3 := by
  have he' : e = 0 ∨ e = 1 ∨ e = 2 ∨ e = 3 := by omega
  have ho' : o = 0 ∨ o = 1 ∨ o = 2 ∨ o = 3 := by omega
  rcases he' with he'|he'|he'|he' <;> rcases ho' with ho'|ho'|ho'|ho' <;>
    subst e <;> subst o <;> omega

-- Newton's normalization by the actual degree is the stronger one.
theorem normalization (r q : Int) (hq : r ≤ q) :
    (q-1)*(r-2) ≤ (r-1)*(q-2) := by
  grind

-- Three-point cut and equilateral metrics give PSD quadratics.
def sq (x : Int) : Int := x*x

theorem cut_square (s t : Int) :
    2*sq (s+t)-6*s*t = sq s+sq t+sq (s-t) := by
  simp only [sq]
  grind

theorem equilateral_square (x y z : Int) :
    3*(sq x+sq y+sq z)-sq (x+y+z) =
      sq (x-y)+sq (y-z)+sq (z-x) := by
  simp only [sq]
  grind

-- Case sum of distances <= 2, using doubled cut weights.
theorem small_metric_mixture (a b c u : Int)
    (h : 2*u=a+b+c) :
    (a+b-c)+(a+c-b)+(b+c-a)=2*u ∧
    (a+b-c)+(a+c-b)=2*a ∧
    (a+b-c)+(b+c-a)=2*b ∧
    (a+c-b)+(b+c-a)=2*c := by
  omega

-- Case sum of distances >= 2, after scaling the unit length to d.
theorem large_metric_mixture (a b c d : Int) :
    (a+b+c-2*d)+(d-c)+(d-b)+(d-a)=d ∧
    (a+b+c-2*d)+(d-c)+(d-b)=a ∧
    (a+b+c-2*d)+(d-c)+(d-a)=b ∧
    (a+b+c-2*d)+(d-b)+(d-a)=c := by
  omega

#print axioms third_minor_lower
#print axioms normalization
#print axioms cut_square
#print axioms equilateral_square
#print axioms small_metric_mixture
#print axioms large_metric_mixture

end GammaBias73
