import Std
import Init.Grind.Ring.Field
open Lean.Grind

/-! Scalar algebra used in the degree-nine cubic-subfield obstruction.
The determinant, Hasse--Weil, Galois descent, tensor dimensions and carrier
arguments are proved in the accompanying manuscript, not formalized here. -/
namespace SubfieldNine25
variable {F : Type} [Field F]

-- The coefficient of the W block after eliminating the cW and dW blocks.
theorem block_elimination (p0 p1 p2 t u e : F) :
    p0+t*u*e + t*(p1-u*e)+u*(p2-t*e) =
      p0+t*p1+u*p2-t*u*e := by grind

-- At an eigenvalue of P2, the identity P0+s P1=D(sI-P2)
-- forces the residual P0+P1 P2 to kill the eigenvector.
theorem eigen_residual (p0 p1v p1p2v s dv dp2v : F)
    (h : p0+s*p1v=s*dv-dp2v)
    (h1 : p1p2v=s*p1v) (h2 : dp2v=s*dv) :
    p0+p1p2v=0 := by grind

-- The ratio of two linear polynomials with proportional coefficient
-- vectors is independent of the variable, even in positive characteristic.
theorem constant_ratio (a b c d x y : F)
    (h : a*d=b*c) : (a*x+b)*(c*y+d)=(a*y+b)*(c*x+d) := by grind

-- A projective fixed-point polynomial det((z,1),G(z,1)) has
-- coefficients g21, g22-g11, -g12. Proportionality therefore means
-- H is an E-linear combination of G and the identity.
theorem fixed_poly_kernel (a b c d e f g h k : F)
    (h0 : g=k*c) (h1 : h-e=k*(d-a)) (h2 : f=k*b) :
    let s := e-k*a
    e=s+k*a ∧ f=k*b ∧ g=k*c ∧ h=s+k*d := by grind

-- In the diagonal normal form of G, dependence of I,G,B,GB forces
-- one off-diagonal entry of B to vanish (assuming a nontrivial off-diagonal
-- dependence and distinct diagonal eigenvalues).
theorem diagonal_common_line (a b x y u v : F)
    (hab : a ≠ b) (huv : u ≠ 0 ∨ v ≠ 0)
    (h1 : (u+v*a)*x=0) (h2 : (u+v*b)*y=0) :
    x=0 ∨ y=0 := by
  by_cases hx : x=0
  · exact Or.inl hx
  · by_cases hy : y=0
    · exact Or.inr hy
    · have H1 : u+v*a=0 := by grind
      have H2 : u+v*b=0 := by grind
      have H3 : v*(a-b)=0 := by grind
      have H4 : a-b ≠ 0 := by grind
      have hv : v=0 := by grind
      grind

-- In the Jordan normal form, the quotient coordinates of B and NB
-- modulo span(I,N) are (c,a-d) and (0,c), respectively.
theorem jordan_common_line (a d c u v : F)
    (huv : u ≠ 0 ∨ v ≠ 0)
    (h1 : u*c=0) (h2 : u*(a-d)+v*c=0) : c=0 := by
  by_cases hc : c=0
  · exact hc
  · have hu : u=0 := by grind
    have hv : v=0 := by grind
    grind

-- A quadratic agreeing with zero at three distinct points is zero.
theorem quadratic_three_roots (a b c x y z : F)
    (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z)
    (hx : a*x*x+b*x+c=0) (hy : a*y*y+b*y+c=0)
    (hz : a*z*z+b*z+c=0) : a=0 ∧ b=0 ∧ c=0 := by
  have H1 : (x-y)*(a*(x+y)+b)=0 := by grind
  have H2 : (x-z)*(a*(x+z)+b)=0 := by grind
  have H3 : x-y ≠ 0 := by grind
  have H4 : x-z ≠ 0 := by grind
  have H5 : a*(x+y)+b=0 := by grind
  have H6 : a*(x+z)+b=0 := by grind
  have H7 : a*(y-z)=0 := by grind
  have H8 : y-z ≠ 0 := by grind
  have H9 : a=0 := by grind
  grind

end SubfieldNine25
#print axioms SubfieldNine25.block_elimination
#print axioms SubfieldNine25.eigen_residual
#print axioms SubfieldNine25.constant_ratio
#print axioms SubfieldNine25.fixed_poly_kernel
#print axioms SubfieldNine25.diagonal_common_line
#print axioms SubfieldNine25.jordan_common_line
#print axioms SubfieldNine25.quadratic_three_roots
