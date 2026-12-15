import Lean

namespace SharedUnitThirdCore137

theorem reduced_level (C X Y : Int) :
    (C*X)^4+(C*Y)^4-10*((C*X)^2+(C*Y)^2) =
      C^2*(C^2*(X^4+Y^4)-10*(X^2+Y^2)) := by grind

theorem equal_reduced_level (C X Y X' Y' : Int)
    (h : C^2*(X^4+Y^4)-10*(X^2+Y^2) =
         C^2*(X'^4+Y'^4)-10*(X'^2+Y'^2)) :
    10*((X^2+Y^2)-(X'^2+Y'^2)) =
      C^2*((X^4+Y^4)-(X'^4+Y'^4)) := by grind

-- Explicit Bezout witness; no division or cancellation at a zero modulus.
theorem fourth_core (C A B u v : Int)
    (h : C^2*u+10*v=1) (h' : 10*A=C^2*B) :
    C^2*A=C^4*(u*A+v*B) := by
  calc
    C^2*A = C^2*(C^2*u+10*v)*A := by rw [h]; grind
    _ = C^4*u*A+C^2*v*(10*A) := by grind
    _ = C^4*u*A+C^2*v*(C^2*B) := by rw [h']
    _ = C^4*(u*A+v*B) := by grind

theorem gaussian_flip (a b : Int) :
    (a*a-b*b)^2+(-2*a*b)^2=(a*a+b*b)^2 := by grind

theorem real_flip (a b : Int) :
    (a*a+2*b*b)^2-2*(-2*a*b)^2=(a*a-2*b*b)^2 := by grind

theorem chord_determinant (a b c d : Int) :
    a*(c+d)-c*(a+b)=a*d-b*c := by grind

theorem third_certificate_factor_products :
    (269 : Nat)*3022813*70380631047989=57229073863137423952333 ∧
    (1409 : Nat)*860569*1510323588791711=1831330363620397566474631 ∧
    (2 : Nat)*3*232567^2*5643119723309=1831330363620397566474606 := by decide

theorem third_certificate_core_height :
    (232567 : Nat)^4>2*1163299^2 := by decide

theorem third_certificate_level :
    (232567 : Nat)^4+1162835^4-10*(232567^2+1162835^2)=1831330363620397566474606 := by decide

theorem epsilon_cube_mod5 :
    (99 : Nat)%5=4 ∧ (70 : Nat)%5=0 := by decide

#print axioms reduced_level
#print axioms equal_reduced_level
#print axioms fourth_core
#print axioms gaussian_flip
#print axioms real_flip
#print axioms chord_determinant
#print axioms third_certificate_factor_products
#print axioms third_certificate_core_height
#print axioms third_certificate_level
#print axioms epsilon_cube_mod5

end SharedUnitThirdCore137
