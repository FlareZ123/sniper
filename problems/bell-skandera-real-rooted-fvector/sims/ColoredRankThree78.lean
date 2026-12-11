import Std

namespace ColoredRankThree78

-- The degree-four derivative envelope in homogeneous coordinates.
theorem cubicDeficit (m v : Int) :
    m^3 - (m-v)^2 * (m+2*v) = 3*m*v^2 - 2*v^3 := by grind

theorem quarticDeficit (m v : Int) :
    m^4 - (m-v)^3 * (m+3*v) = 6*m^2*v^2 - 8*m*v^3 + 3*v^4 := by grind

theorem residualIdentity (m v : Int) :
    2*m*(m^3-(m-v)^2*(m+2*v)) - (m^4-(m-v)^3*(m+3*v))
      = 4*m*v^3 - 3*v^4 := by grind

-- Rational inequalities in the analytic cutoff proof. Square only
-- positive quantities; the square-root monotonicity remains in the manuscript.
theorem constants :
    (3 : Nat)*64 < 25*8 ∧
    (27 : Nat)*1200 < 659*50 ∧
    (11 : Nat)*7600 < 1701*50 ∧
    (750 : Nat)*25 < 9*2197 ∧
    (45 : Nat)*400 < 289*64 ∧
    (485809 : Nat)*16 < 361*21600 ∧
    (462275 : Nat)*100 < 2401*19683 ∧
    (1025 : Nat)*4 < 3*1458 ∧
    (389 : Nat)*1 < 1*400 ∧
    (9 : Nat)*25000000 < 11616001*20 ∧
    (279841 : Nat)*8748 < 212059*11664 ∧
    (6724 : Nat)*4 < 225*125 ∧
    (82 : Nat)*1 < 6*15 ∧
    (81 : Nat)*1 < 1*100 := by decide

#print axioms cubicDeficit
#print axioms quarticDeficit
#print axioms residualIdentity
#print axioms constants

end ColoredRankThree78
