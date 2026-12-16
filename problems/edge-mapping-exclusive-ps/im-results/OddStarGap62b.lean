import Std

namespace OddStarGap62b

-- All variables are integer charge counts; subtraction is intentional.
theorem k1_exception (d M O : Int) (hd : d ≥ 1) (hm : M ≤ d)
    (ho : O ≤ 1) : 3*d+6+3*O-5*M ≤ 7*(3*d-2*M) := by omega

theorem k2_exception (d M : Int) (hd : d ≥ 1) (hm : 2*M ≤ d+2) :
    3*d+8-5*M ≤ 4*(3*d+2-2*M) := by omega

theorem k2_unselected : (-1 : Int)+3+3*2 ≤ 4*2 := by decide

theorem high_exception (D M : Int) (hd : D ≥ 1) (hm : M ≥ 0) :
    3*D+3-5*M ≤ 2*(3*D-2*M) := by omega

theorem k1_slack_nonneg (d M : Int) (hd : d ≥ 0) (hm : M ≤ d) :
    0 ≤ 3*d-2*M := by omega

theorem k2_slack_nonneg (d M : Int) (hd : d ≥ 0) (hm : 2*M ≤ d+2) :
    0 ≤ 3*d+2-2*M := by omega

theorem high_slack_nonneg (D M : Int) (hD : D ≥ 0) (hm : 2*M ≤ D) :
    0 ≤ 3*D-2*M := by omega

theorem saturated_charge (I X : Int) (hx : 2*X ≤ I) :
    4*(15*I+X) ≤ 31*(3*I-2*X) := by omega

theorem aggregate (K B I X S EW b1 b2 bh : Int)
    (hK : K ≤ 15*I+X+S+4*EW+7*b1+4*b2+2*bh)
    (hB : B ≥ 3*I-2*X+S+EW+b1+b2+bh)
    (hX : 2*X ≤ I) (hS : 0 ≤ S) (hW : 0 ≤ EW)
    (h1 : 0 ≤ b1) (h2 : 0 ≤ b2) (hh : 0 ≤ bh) : 4*K ≤ 31*B := by omega

theorem uniform_gap (K n m D : Int) (hK : K = D*n-2*m)
    (h : 4*K ≤ 31*(28*K-12*n)) : 144*m+31*n ≤ 72*D*n := by
  have h' : 72*K ≥ 31*n := by omega
  calc
    144*m+31*n ≤ 144*m+72*K := by omega
    _ = 72*(D*n) := by omega
    _ = 72*D*n := by rw [Int.mul_assoc]

end OddStarGap62b
#print axioms OddStarGap62b.k1_exception
#print axioms OddStarGap62b.k2_exception
#print axioms OddStarGap62b.k2_unselected
#print axioms OddStarGap62b.high_exception
#print axioms OddStarGap62b.k1_slack_nonneg
#print axioms OddStarGap62b.k2_slack_nonneg
#print axioms OddStarGap62b.high_slack_nonneg
#print axioms OddStarGap62b.saturated_charge
#print axioms OddStarGap62b.aggregate
#print axioms OddStarGap62b.uniform_gap
