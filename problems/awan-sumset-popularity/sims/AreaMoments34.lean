import Std

theorem selector_values :
    (0 - (1:Int))^2 = 1 ∧ (1 - (1:Int))^2 = 0 ∧ (2 - (1:Int))^2 = 1 := by decide

theorem area_trace_zero (e t : Int) (he : 0 ≤ e) (ht : 0 ≤ t)
    (hf : e > 0 → t ≥ 2*e+2) (hz : 2*e-t=0) : e=0 ∧ t=0 := by omega

theorem contraction_identity (x a : Int) : x^2*(a-1)^2 = x^2*a^2-2*x^2*a+x^2 := by grind

theorem edge_selector (p q : Int) : p^2+q^2-(p+q)^2 = -2*p*q := by grind

theorem full_triangle_cancel (r p q : Int) :
    (r+p+q)^2+(r+p-q)^2-2*(r+p)^2=2*q^2 := by grind

theorem determinant_plucker (a b c d e f g h : Int) :
    (a*d-b*c)*(e*h-f*g)-(a*f-b*e)*(c*h-d*g)+(a*h-b*g)*(c*f-d*e)=0 := by grind

theorem parallelogram_area (a b c d : Int) :
    a*(b+d)-b*(a+c)+(a+c)*d-(b+d)*c=2*(a*d-b*c) := by grind

theorem paired_det_nonzero (a b c d x y : Int) (h : a*d-b*c≠0)
    (h1 : a*x+b*y=0) (h2 : c*x+d*y=0) : x=0 ∧ y=0 := by
  have hx : (a*d-b*c)*x=0 := by grind
  have hy : (a*d-b*c)*y=0 := by grind
  exact ⟨(Int.mul_eq_zero.mp hx).resolve_left h, (Int.mul_eq_zero.mp hy).resolve_left h⟩

#print axioms selector_values
#print axioms area_trace_zero
#print axioms contraction_identity
#print axioms edge_selector
#print axioms full_triangle_cancel
#print axioms determinant_plucker
#print axioms parallelogram_area
#print axioms paired_det_nonzero
