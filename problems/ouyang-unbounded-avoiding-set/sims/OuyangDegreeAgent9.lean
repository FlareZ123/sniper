import Std
namespace OuyangDegreeAgent9

/-- Squared form of the q=1 difference-growth improvement. -/
theorem differenceGrowth (t L s : Int)
    (_ht : 0 <= t) (hL : 0 <= L) (hs : 1 <= s)
    (h : (t*t-L)*(t*t-L) <= (s-1)*L*t*t) :
    t*t <= (s+1)*L := by
  by_cases hgoal : t*t <= (s+1)*L
  · exact hgoal
  · have hnot : (s+1)*L < t*t := Int.not_le.mp hgoal
    have hsl : 0 <= (s+1)*L := Int.mul_nonneg (by omega) hL
    have hpos : 0 < t*t := Int.lt_of_le_of_lt hsl hnot
    have hmul : (s+1)*L*(t*t) < (t*t)*(t*t) :=
      Int.mul_lt_mul_of_pos_right hnot hpos
    simp only [Int.sub_mul, Int.mul_sub] at h
    simp only [Int.add_mul] at hmul
    simp only [Int.mul_assoc] at h hmul
    rw [Int.mul_comm t L, Int.mul_left_comm t L t] at h
    have hnonneg : 0 <= L*L := Int.mul_nonneg hL hL
    omega

/-- Optimized lambda=3 Markov threshold plus q=1 difference growth. -/
theorem cubicConstant (k L d p : Int)
    (hk : 0 < k) (_hL : 2 <= L) (hd : 1 <= d) (_hp : 1 <= p)
    (hbudget : k*(L-1) <= 36*d*(p-1))
    (hdiff : 2*k*k <= 9*(2*d+1)*(L-1)) :
    k*k*k <= 162*d*(2*d+1)*(p-1) := by
  have hmul1 : 2*k*k*k <= 9*(2*d+1)*(k*(L-1)) := by
    calc
      2*k*k*k = k*(2*k*k) := by simp [Int.mul_comm, Int.mul_left_comm]
      _ <= k*(9*(2*d+1)*(L-1)) := Int.mul_le_mul_of_nonneg_left hdiff (by omega)
      _ = 9*(2*d+1)*(k*(L-1)) := by rw [Int.mul_left_comm]
  have hmul2 : 9*(2*d+1)*(k*(L-1)) <= 324*(d*(2*d+1)*(p-1)) := by
    calc
      9*(2*d+1)*(k*(L-1)) <= 9*(2*d+1)*(36*d*(p-1)) :=
        Int.mul_le_mul_of_nonneg_left hbudget (by omega)
      _ = 324*(d*(2*d+1)*(p-1)) := by
        have hnum : (9:Int)*36=324 := by decide
        calc
          9*(2*d+1)*(36*d*(p-1)) = (9*36)*(2*d+1)*(d*(p-1)) := by
            simp only [Int.mul_assoc, Int.mul_comm, Int.mul_left_comm]
          _ = 324*(2*d+1)*(d*(p-1)) := by rw [hnum]
          _ = 324*(d*(2*d+1)*(p-1)) := by
            simp only [Int.mul_assoc, Int.mul_comm, Int.mul_left_comm]
  have hbound := Int.le_trans hmul1 hmul2
  let X : Int := k*k*k
  let Y : Int := 162*d*(2*d+1)*(p-1)
  have hXY : 2*X <= 2*Y := by
    dsimp [X, Y]
    have hnum : (324:Int)=2*162 := by decide
    calc
      2*(k*k*k) <= 324*(d*(2*d+1)*(p-1)) := by
        simpa [Int.mul_assoc, Int.mul_comm, Int.mul_left_comm] using hbound
      _ = 2*(162*d*(2*d+1)*(p-1)) := by
        rw [hnum]
        simp only [Int.mul_assoc]
  have hfinal : X <= Y := by omega
  simpa [X, Y] using hfinal

end OuyangDegreeAgent9
#print axioms OuyangDegreeAgent9.differenceGrowth
#print axioms OuyangDegreeAgent9.cubicConstant
