import Std

namespace CenteredCube123

-- The exact cubic divisibility forced by the centered-height family.
theorem centered_divides_cube (T C t A : Int)
    (h : C*t*t*t + T*A = 0) : T ∣ C*t*t*t := by
  exact ⟨-A, by grind⟩

-- If the lower linear coefficient has a nonzero inverse-height term,
-- the simultaneous content divides a bounded constant.
theorem bounded_content (g T a B b : Int)
    (ha : g ∣ T*a) (hb : g ∣ T*B+b) : g ∣ a*b := by
  obtain ⟨x,hx⟩ := ha
  obtain ⟨y,hy⟩ := hb
  exact ⟨a*y-B*x, by grind⟩

-- The same argument for the constant coefficient leaves a fixed squarefree cubic.
theorem content_cubic (g T a B C t z : Int)
    (ha : g ∣ T*a) (hb : g ∣ T*B+C*t*t*t+z*t) :
    g ∣ a*(C*t*t*t+z*t) := by
  obtain ⟨x,hx⟩ := ha
  obtain ⟨y,hy⟩ := hb
  exact ⟨a*y-B*x, by grind⟩

-- Cubic divisibility lets the primitive height parameter be divided out.
theorem divide_centered (T C t A z : Int) (hT : T ≠ 0)
    (ht : C*t*t*t=T*z) (h : C*t*t*t+T*A=0) : z+A=0 := by
  have hh : T*(z+A)=0 := by grind
  exact (Int.mul_eq_zero.mp hh).resolve_left hT

-- The congruence needed for square-root spacing in the constant-modulus case.
theorem quadratic_to_square (a b d u M : Int)
    (h : M ∣ a*u*u+b*u+d) :
    M ∣ (2*a*u+b)*(2*a*u+b)-(b*b-4*a*d) := by
  obtain ⟨z,hz⟩ := h
  exact ⟨4*a*z, by grind⟩

-- After replacing t by D z, the leading cubic coefficient in the
-- discriminant is exactly -4 a C D^3/T; the lower terms do not contribute.
theorem discriminant_expansion (a b c E d e f z : Int) :
    (b*z+c)*(b*z+c)-4*a*(E*z*z*z+d*z*z+e*z+f) =
      (-4*a*E)*z*z*z+(b*b-4*a*d)*z*z+(2*b*c-4*a*e)*z+c*c-4*a*f := by
  grind

-- Two independent linear fiber coefficients give a fixed resultant divisor.
theorem linear_resultant (g a b c d t : Int)
    (h1 : g ∣ a*t+b) (h2 : g ∣ c*t+d) : g ∣ a*d-c*b := by
  obtain ⟨x,hx⟩ := h1
  obtain ⟨y,hy⟩ := h2
  exact ⟨a*y-c*x, by grind⟩

-- If a square congruence has two roots in one residue class, their difference
-- obeys the familiar factorization used by the prime-power argument.
theorem square_difference (x y D M : Int)
    (hx : M ∣ x*x-D) (hy : M ∣ y*y-D) : M ∣ (x-y)*(x+y) := by
  obtain ⟨p,hp⟩ := hx
  obtain ⟨q,hq⟩ := hy
  exact ⟨p-q, by grind⟩

#print axioms centered_divides_cube
#print axioms bounded_content
#print axioms content_cubic
#print axioms divide_centered
#print axioms quadratic_to_square
#print axioms discriminant_expansion
#print axioms linear_resultant
#print axioms square_difference
end CenteredCube123
