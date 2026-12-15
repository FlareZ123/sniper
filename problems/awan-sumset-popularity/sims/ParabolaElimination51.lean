import Lean

namespace ParabolaElimination51

theorem leading6 (a d A : Int) : a*A^3+d*A^2 = A^2*(a*A+d) := by grind

theorem triangular_pivot (a d A : Int) (h : a*A+d=0) :
    3*a*A^2+2*d*A = a*A^2 := by grind

theorem coefficient5 (a d A B e f : Int) (h : a*A+d=0) :
    3*a*A^2*B + 2*d*A*B + e*A^2 + f*A =
      a*A^2*B + e*A^2 + f*A := by grind

theorem coefficient4 (a d A B C e f g j l : Int) (h : a*A+d=0) :
    a*(3*A^2*C+3*A*B^2) + d*(2*A*C+B^2) +
      2*e*A*B + f*B + g*A^2 + j*A + l =
    a*A^2*C + 2*a*A*B^2 + 2*e*A*B + f*B + g*A^2+j*A+l := by grind

theorem norm_completion (Delta E F Y R : Int)
    (h : R^2 = Delta*Y^2 + E*Y + F) :
    (2*Delta*Y+E)^2 - Delta*(2*R)^2 = E^2-4*Delta*F := by grind

theorem complete_square (a b c d e f x y : Int)
    (h : a*x^2+b*x*y+c*y^2+d*x+e*y+f=0) :
    (2*a*x+b*y+d)^2 = (b^2-4*a*c)*y^2 +
      (2*b*d-4*a*e)*y + d^2-4*a*f := by grind

#print axioms leading6
#print axioms triangular_pivot
#print axioms coefficient5
#print axioms coefficient4
#print axioms norm_completion
#print axioms complete_square

end ParabolaElimination51
