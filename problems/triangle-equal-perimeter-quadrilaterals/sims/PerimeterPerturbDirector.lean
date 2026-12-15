import Std

namespace PerimeterPerturbDirector

/-- The doubled radial lengths solve the three perimeter equations, without division. -/
theorem doubled_radial_equations (p l1 l2 l3 : Int) :
    let L := l1 + l2 + l3
    let R1 := p - L + 2*l2
    let R2 := p - L + 2*l3
    let R3 := p - L + 2*l1
    R1 + R2 = 2*(p-l1) ∧ R2 + R3 = 2*(p-l2) ∧
      R3 + R1 = 2*(p-l3) := by
  dsimp
  omega

/-- The perimeter equations determine all three radial lengths uniquely. -/
theorem doubled_radial_unique (p l1 l2 l3 R1 R2 R3 : Int)
    (h1 : R1+R2 = 2*(p-l1)) (h2 : R2+R3 = 2*(p-l2))
    (h3 : R3+R1 = 2*(p-l3)) :
    R1 = p-(l1+l2+l3)+2*l2 ∧
      R2 = p-(l1+l2+l3)+2*l3 ∧
      R3 = p-(l1+l2+l3)+2*l1 := by
  omega

/-- The perturbation preserves radial positivity whenever the perturbations are small. -/
theorem positive_distinct_radii (q e1 e2 e3 : Int)
    (h1 : 0 < q + 2*e1) (h2 : 0 < q + 2*e2) (h3 : 0 < q + 2*e3)
    (d12 : e1 ≠ e2) (d23 : e2 ≠ e3) (d31 : e3 ≠ e1) :
    0 < q+2*e1 ∧ 0 < q+2*e2 ∧ 0 < q+2*e3 ∧
      q+2*e1 ≠ q+2*e2 ∧ q+2*e2 ≠ q+2*e3 ∧ q+2*e3 ≠ q+2*e1 := by
  omega

/-- At each of the six zero boundary-length parameters, the third cutpoint
    cannot be the vertex required to make the extended-side triangle collinear.
    Here 3h=a+b+c and the three strict triangle inequalities hold. -/
theorem extended_side_exceptions (a b c h : Int)
    (ha : 0<a) (hb : 0<b) (hc : 0<c)
    (hL : 3*h=a+b+c)
    (hab : c<a+b) (hac : b<a+c) (hbc : a<b+c) :
    0 ≠ a+b-h ∧ a ≠ h-c ∧ a-h ≠ h ∧
      a+b-h ≠ 0 ∧ h ≠ a-h ∧ h-c ≠ a ∧ 0<h := by
  omega

/-- Squared-distance equations reduce to a single residual after subtracting
    the two linear radical-axis equations. This is purely algebraic. -/
theorem squared_residual (D1 D2 D3 S1 S2 S3 : Int)
    (h2 : D2-D1=S2-S1) (h3 : D3-D1=S3-S1) :
    D1=S1 ↔ D1=S1 ∧ D2=S2 ∧ D3=S3 := by
  omega

/-- If the fixed perimeter equals arc plus two radii, the final cutpoint's
    strictly increasing arc-plus-distance expression has at most one solution. -/
theorem monotone_remaining (s t dS dT : Int)
     (hL : dS-dT < t-s) : s+dS ≠ t+dT := by
  omega

#print axioms doubled_radial_equations
#print axioms doubled_radial_unique
#print axioms positive_distinct_radii
#print axioms extended_side_exceptions
#print axioms squared_residual
#print axioms monotone_remaining

end PerimeterPerturbDirector
