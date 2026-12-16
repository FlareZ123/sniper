import Std

namespace OddStarEffective62

-- At k1 or k2 with positive effective excess, the weighted slot capacity is
-- bounded by six times the excess; a unique heavy-source bonus costs two more.
theorem low_three (D M : Int) (hM : 0 ≤ M) (h : D-M=3) :
    2*(D-2*M) ≤ 6*(D-M-2) ∧
    2*(D-2*M)+2 ≤ 8*(D-M-2) := by omega
theorem low_four (D M : Int) (hM : 0 ≤ M) (h : D-M≥4) :
    3*(D-2*M) ≤ 6*(D-M-2) ∧
    3*(D-2*M)+3 ≤ 8*(D-M-2) := by omega
theorem high_three (D M : Int) (hM : 0 ≤ M) (h : D-M=3) :
    2*(D-2*M) ≤ 4*(D-M-1) := by omega
theorem high_four (D M : Int) (hM : 0 ≤ M) (h : D-M≥4) :
    3*(D-2*M) ≤ 4*(D-M-1) := by omega

theorem aggregate (K B X a1 aP dQ Q MQ uh T T3 V Ie We Se : Int)
    (hB : B-K ≥ 3*X+3*a1+3*aP+3*(dQ-MQ)+3*uh-3*T-3*T3+27*Q+24*V+3*Ie+3*We+Se)
    (hW : 18*T+30*T3 ≤ 8*a1+6*aP+3*(dQ+2*Q-2*MQ)+4*uh)
    (hX : 0 ≤ X) (hP : 0 ≤ aP) (hdQ : 0 ≤ dQ) (hQ : 0 ≤ Q)
    (hMQ : 0 ≤ dQ+2*Q-2*MQ) (hh : 0 ≤ uh) (hT : 0 ≤ T) (hT3 : 0 ≤ T3)
    (hV : 0 ≤ V) (hI : 0 ≤ Ie) (hW' : 0 ≤ We) (hS : 0 ≤ Se) :
    B ≥ K := by omega

theorem gap (K B n m D : Int) (hK : K = D*n-2*m)
    (hB : B=28*K-12*n) (h : B≥K) : 18*m+4*n ≤ 9*D*n := by
  have h' : 9*K ≥ 4*n := by omega
  calc
    18*m+4*n ≤ 18*m+9*K := by omega
    _ = 9*(D*n) := by omega
    _ = 9*D*n := by rw [Int.mul_assoc]

end OddStarEffective62
#print axioms OddStarEffective62.low_three
#print axioms OddStarEffective62.low_four
#print axioms OddStarEffective62.high_three
#print axioms OddStarEffective62.high_four
#print axioms OddStarEffective62.aggregate
#print axioms OddStarEffective62.gap
