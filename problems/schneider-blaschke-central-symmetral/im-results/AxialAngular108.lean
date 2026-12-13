import Lean

namespace AxialAngular108

theorem topTrace (l h d t : Int) :
  2*((1-l)*h-t*d)-l*(l-1)*h = (2-l*(l+1))*h-2*t*d := by grind

theorem topDet (l h d t : Int) :
  ((1-l)*h-t*d)*((1-l)*h-t*d-l*(l-1)*h) =
  ((1-l)*h-t*d)*((1-l*l)*h-t*d) := by grind

theorem coefficientRelations (l : Int) :
  (l*l-1)+(l-1) = l*(l+1)-2 := by grind
theorem coefficientGap (l : Int) :
  (l*(l+1)-2)-l*l = l-2 := by grind

theorem eliminateImag (A t v R I : Int) :
  (A*A+4*t*t*v*v)*(R+v*v) =
    A*(A*R-2*t*v*I)+2*t*v*(A*I+2*t*v*R)+
    (A*A+4*t*t*v*v)*v*v := by grind

theorem positiveNumeratorIdentity (A B C l t v m : Int) :
  A*(-l*l*v*v+m*(B*C-t*t*v*v))+
  2*t*v*(m*A*t*v)+(A*A+4*t*t*v*v)*v*v =
  A*(A-l*l)*v*v+4*t*t*v*v*v*v+A*m*(B*C+t*t*v*v) := by grind

theorem positiveNumerator (A B C l t v m : Int)
  (ha : 0 < A) (hb : 0 < B) (hc : 0 < C) (hm : 0 < m)
  (hgap : l*l <= A) :
  0 < A*(A-l*l)*v*v+4*t*t*v*v*v*v+A*m*(B*C+t*t*v*v) := by
  have h1 : 0 <= A*(A-l*l) := Int.mul_nonneg (by omega) (by omega)
  have hv : 0 <= v*v := by
    by_cases h : 0 <= v
    · exact Int.mul_nonneg h h
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
  have ht : 0 <= t*t := by
    by_cases h : 0 <= t
    · exact Int.mul_nonneg h h
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
  have h2 : 0 <= A*(A-l*l)*(v*v) := Int.mul_nonneg h1 hv
  have h3 : 0 <= 4*(t*t)*(v*v)*(v*v) := Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg (by decide) ht) hv) hv
  have h4 : 0 < B*C+t*t*(v*v) := Int.add_pos_of_pos_of_nonneg (Int.mul_pos hb hc) (Int.mul_nonneg ht hv)
  have h5 : 0 < A*m*(B*C+t*t*(v*v)) := Int.mul_pos (Int.mul_pos ha hm) h4
  grind

#print axioms topTrace
#print axioms topDet
#print axioms coefficientRelations
#print axioms coefficientGap
#print axioms eliminateImag
#print axioms positiveNumeratorIdentity
#print axioms positiveNumerator
end AxialAngular108
