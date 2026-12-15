import Lean

namespace NearDiagonal125

def f (x : Int) := x^4 - 10*x^2

theorem square_completion (u v : Int) :
    f (u+v) + f (u-v) + 50 =
      2*((u^2+3*v^2-5)^2-4*v^2*(2*v^2-5)) := by
  unfold f
  grind

theorem elimination_step (t k p q r : Int) :
    (2*(8*t*p-k)*r-(3*k*p^2+40*t*p+3*k*t^2-20*k)) +
      3*(k*(p^2+t^2+6*r-20)-8*q*(2*r-5)) =
        (16*r-40)*(t*p+k-3*q) := by
  grind

theorem resultant_identity (t k p r : Int) :
    64*t^2*(2*(8*t*p-k)*r-(3*k*p^2+40*t*p+3*k*t^2-20*k)) =
      (8*t*p-k)*(128*t^2*r-3*k*(8*t*p-k)-6*k^2-320*t^2) -
      3*k*(k^2+64*t^4-320*t^2) := by
  grind

theorem pell_step (a b : Int) :
    5*(129*a+208*b)^2-13*(80*a+129*b)^2 = 5*a^2-13*b^2 := by
  grind

theorem exceptional_relation (v w p : Int)
    (h1 : 12*v^2 = 13*p+56) (h2 : 12*w^2 = 5*p-8) :
    5*v^2-13*w^2=32 := by
  grind

end NearDiagonal125
