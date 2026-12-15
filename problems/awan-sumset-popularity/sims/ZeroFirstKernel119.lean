import Lean
open Lean.Grind Std
namespace ZeroFirstKernel119
set_option maxHeartbeats 0

def b2 (x : Rat) := 21*x^2-560*x+2352
def b3 (x : Rat) := 35*x^2-560*x+784

theorem coeffSolution (a u v b : Rat)
    (h2 : 21*u = v + 35*a + b)
    (h1 : -560*u = -16*v - 560*a - 8*b)
    (h0 : 2352*u = 64*v+784*a) :
    u = 13*a/7 ∧ v = 56*a ∧ b = -52*a := by
  grind

theorem coeffIdentity (a x : Rat) :
    (13*a/7)*b2 x = (x-8)^2*(56*a) + a*b3 x - (52*a)*x*(x-8) := by
  simp only [b2,b3]
  grind

theorem fifthMismatch (a : Rat) :
    (52*a)*(8/3)+(56*a)*(8/3-8) = -160*a := by
  grind

theorem nonzeroMismatch (a : Rat) (h : a ≠ 0) :
    (52*a)*(8/3)+(56*a)*(8/3-8) ≠ 0 := by
  rw [fifthMismatch]
  grind

theorem atEight : b2 8 = -784 ∧ b3 8 = -1456 := by simp only [b2,b3]; grind

theorem fiveRoots (a b : Rat) (h0 : b = 0) (h6 : 6*a+b=0) : a = 0 := by grind

#print axioms coeffSolution
#print axioms coeffIdentity
#print axioms fifthMismatch
#print axioms nonzeroMismatch
#print axioms atEight
#print axioms fiveRoots
end ZeroFirstKernel119
