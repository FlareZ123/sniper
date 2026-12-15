import Std

/-! Literal projective evaluation equations for the two odd-degree reversal
states in lane + at lambda = -3 = 2 mod 5. Variables are the values at
(1,0),...,(1,4),(0,1). This checks the finite descent kernel, not the
polynomial divisibility or characteristic-zero reduction step. -/
namespace Mod5Descent4

-- m=1 mod 4, J=+1. The coefficients in the hypotheses come from the
-- two shears (x,y) -> (x,x+y), (x+y,y) and reversal (x,y)->(y,x).
theorem state1 (a0 a1 a2 a3 a4 ai : Int)
    (r0 : (ai-a0)%5 = 0)
    (r4 : (2*a4)%5 = 0)
    (h0 : (2*a0-a0-a1)%5 = 0)
    (h1 : (2*a1-2*a2)%5 = 0)
    (r2 : (a2-2*a3)%5 = 0)
    (h2 : (2*a2-a3-3*a4)%5 = 0) :
    a0%5=0 ∧ a1%5=0 ∧ a2%5=0 ∧ a3%5=0 ∧ a4%5=0 ∧ ai%5=0 := by
  omega

-- m=3 mod 4, J=-1. 3^3 = 2 mod 5 and -2^3 = 2 mod 5.
theorem state3 (a0 a1 a2 a3 a4 ai : Int)
    (r0 : (ai+a0)%5 = 0)
    (r1 : (2*a1)%5 = 0)
    (h0 : (2*a0-a0-a1)%5 = 0)
    (h4 : (2*a4-2*a0)%5 = 0)
    (r2 : (a2-2*a3)%5 = 0)
    (h2 : (2*a2-a3-2*a4)%5 = 0) :
    a0%5=0 ∧ a1%5=0 ∧ a2%5=0 ∧ a3%5=0 ∧ a4%5=0 ∧ ai%5=0 := by
  omega

#print axioms state1
#print axioms state3
end Mod5Descent4
