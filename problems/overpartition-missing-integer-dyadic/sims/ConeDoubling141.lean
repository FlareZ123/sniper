import Std

namespace ConeDoubling141

theorem disk_dot (p r q s M : Int) (h : p*q+r*s=2*M) :
    (p^2+r^2)*q = 2*M*p-(p*s-q*r)*r ∧
    (p^2+r^2)*s = 2*M*r+(p*s-q*r)*p := by
  constructor <;> grind

theorem disk_sq_residue : ∀ p r : Fin 8,
    (p.val%2=1) → (r.val%2=1) → p*p+r*r=2 := by decide

theorem split_character : ∀ p q r s : Fin 4,
    (p*q=3) → (r*s=1) →
    ((p≠s) ↔ (q=r)) ∧ ((p≠r) ↔ (q=s)) ∧ r=s := by decide

theorem slice_dot (c A B : Int) :
    (A+B)*((c+1)*A-B)+(A-B)*((c-1)*A-B) = 2*c*A^2 := by grind

theorem slice_det (c A B : Int) :
    (A+B)*((c-1)*A-B)-((c+1)*A-B)*(A-B) = 2*(c*A*B-A^2-B^2) := by grind

theorem slice_upper (c A B l : Int) :
    ((c*A^2-(A^2+B^2))*(A+B)-(c*A*B+l*(A^2+B^2))*(A-B)) =
    (A^2+B^2)*((c-1)*A-B-l*(A-B)) := by grind

theorem chart_sum (a e w z : Int) :
    e*(w+4*z)+w*(4*a-e)=4*(a*w+e*z) := by grind

theorem chart_order (Q A e w z H : Int) (h : H=A*w+e*z) :
    w*(2*Q*A-e)-e*(w+2*Q*z) = 2*(Q*(H-2*e*z)-e*w) := by grind

theorem chart_negative_order (Q A e w z H : Int) (h : H=A*w+e*z) :
    w*e-(2*Q*A-e)*(w+2*Q*z) =
    2*(Q*(H-2*Q*A*z)-(2*Q*A-e)*w) := by grind

theorem chart_exclusion (H b A w e z : Int)
    (h1 : A*w+e*z=2*H) (h2 : b=H-e*z) :
    (A*z)*(e*w)=H^2-b^2 := by grind

theorem squares_mod4 : ∀ a b : Fin 4,
    a.val%2=1 → b.val%2=1 → a*a+b*b=2 := by decide

#print axioms disk_dot
#print axioms disk_sq_residue
#print axioms split_character
#print axioms slice_dot
#print axioms slice_det
#print axioms slice_upper
#print axioms chart_sum
#print axioms chart_order
#print axioms chart_negative_order
#print axioms chart_exclusion
#print axioms squares_mod4

end ConeDoubling141
