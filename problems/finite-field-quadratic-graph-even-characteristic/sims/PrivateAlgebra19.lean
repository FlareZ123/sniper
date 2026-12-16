import Std
open Lean.Grind
namespace PrivateCycles19

-- All fields here have characteristic two.  The subfield descent is
-- analytic, but these are the algebraic identities it uses.
theorem reciprocal_trace_identity {K : Type} [Field K] (w : K)
    (h2 : (2 : K) = 0) (hw : w ≠ 0) (h1 : 1+w ≠ 0) :
    (w+w⁻¹)⁻¹ = (1+w)⁻¹ + (1+w)⁻¹*(1+w)⁻¹ := by
  have h : w+w⁻¹ ≠ 0 := by grind
  grind

theorem coset_collision {K : Type} [Field K] (a b c d u : K)
    (h2 : (2 : K) = 0) (hu : u ≠ 0)
    (he : a*u+b*u⁻¹ = c*u+d*u⁻¹) :
    (a+c)*u*u=b+d := by grind

-- Two distinct cycle intersections give v=A*u+B/u, v^-1=C*u+D/u.
theorem two_intersections {K : Type} [Field K] (A B C D u v : K)
    (hu : u ≠ 0) (hv : v ≠ 0)
    (h : v=A*u+B*u⁻¹) (h' : v⁻¹=C*u+D*u⁻¹) :
    A*C*(u*u)*(u*u)+(A*D+B*C-1)*(u*u)+B*D=0 := by grind

theorem zero_polynomial_cases {K : Type} [Field K] (A B C D : K)
    (h1 : A*C=0) (h2 : B*D=0) (h3 : A*D+B*C=1) :
    (B=0 ∧ C=0 ∧ A*D=1) ∨ (A=0 ∧ D=0 ∧ B*C=1) := by grind

#print axioms reciprocal_trace_identity
#print axioms coset_collision
#print axioms two_intersections
#print axioms zero_polynomial_cases
end PrivateCycles19
