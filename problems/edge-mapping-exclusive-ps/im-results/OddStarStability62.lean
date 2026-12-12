import Std

namespace OddStarStability62

-- Use Int because the slack variables are defined by subtraction.
theorem strengthened_slack (K E I X N2 N20 H ED EW S : Int)
    (hK : K ≤ X + 3*N2 - N20 + H + ED + EW)
    (hE : 3*E = 3*I + 6*N2 + 3*ED + 3*EW + 2*H + S)
    (hI : 2*X ≤ I) :
    3*E - 2*K ≥ 2*I + ED + EW + 2*N20 + S := by omega

theorem high_deficit_slack (B H I ED EW N20 S : Int)
    (hB : B ≥ 2*I + ED + EW + 2*N20 + S)
    (hH : H ≤ 15*I + 12*ED + 6*N20 + S)
    (hI : 0 ≤ I) (hED : 0 ≤ ED) (hEW : 0 ≤ EW)
    (hN : 0 ≤ N20) (hS : 0 ≤ S) : H ≤ 12*B := by omega

theorem large_k_slack (k q h L : Int)
    (hk : k ≥ 4) (hq : q ≤ 4*k) (hh : q + 7*h ≤ 5*k)
    (hL : L = 12*k - 4 - (2*q+h)) : 3*L - 8*k ≥ k := by omega

theorem nonmax_three_slack (q h L : Int)
    (hq : q ≤ 7) (hh : q + 7*h ≤ 15)
    (hL : L = 32 - (2*q+h)) : 3*L - 24 ≥ 3 := by omega

end OddStarStability62
#print axioms OddStarStability62.strengthened_slack
#print axioms OddStarStability62.high_deficit_slack
#print axioms OddStarStability62.large_k_slack
#print axioms OddStarStability62.nonmax_three_slack
