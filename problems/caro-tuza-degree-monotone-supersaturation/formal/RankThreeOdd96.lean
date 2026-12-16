import Lean
namespace RankThreeOdd96

-- The move-one-vertex branch still has only one near-maximal vertex
-- on M >= 2k-5.
theorem nearMaxUniqueOdd (k D t a b : Int) (hk : 100 <= k)
    (hD : 2*k-5 <= D) (ht : t <= 3*k+5)
    (ha : 16*D-k < 16*a) (hb : 16*D-k < 16*b) : t+1 < a+b := by omega

-- Weighted clique cap at the smaller odd threshold.
theorem weightBoundOdd (k M w : Int) (hk : 1000 <= k)
    (hM : 2*k-5 <= M)
    (h : w*(M*M-17*M-20) <= k*(M*M+3*M+2)) : w <= k+10 := by
  by_cases hn : w <= k+10
  · exact hn
  exfalso
  have hp := Int.mul_nonneg (show 0 <= M-300 by omega) (show 0 <= M by omega)
  have he : (M-300)*M = M*M-300*M := by grind
  rw [he] at hp
  have h1 := Int.mul_le_mul_of_nonneg_right (show k+11 <= w by omega) (show 0 <= M*M-17*M-20 by omega)
  have h2 := Int.mul_le_mul_of_nonneg_right (show 2*k <= M+5 by omega) (show 0 <= 10*M+11 by omega)
  have he1 : (k+11)*(M*M-17*M-20) - k*(M*M+3*M+2) = 11*M*M-187*M-220-k*(20*M+22) := by grind
  have he2 : (2*k)*(10*M+11) = k*(20*M+22) := by grind
  have he3 : (M+5)*(10*M+11) = 10*M*M+61*M+55 := by grind
  have h2' : k*(20*M+22) <= 10*(M*M)+61*M+55 := by
    calc
      _ = (2*k)*(10*M+11) := he2.symm
      _ <= (M+5)*(10*M+11) := h2
      _ = _ := by grind
  have hdiff : 0 < (k+11)*(M*M-17*M-20)-k*(M*M+3*M+2) := by
    calc
      0 < 11*M*M-187*M-220-k*(20*M+22) := by
        have ha : 11*M*M=11*(M*M) := by grind
        rw [ha]
        omega
      _ = _ := he1.symm
  omega

-- If the finite defect charge is strictly below 2s, the reduction still
-- excludes it at M >= 2k-5.
theorem defectExcludedOdd (k M s beta : Int) (hk : 1000 <= k)
    (hM : 2*k-5 <= M) (hs : 1 <= s ∧ s <= 10)
    (hb : 0 <= beta ∧ beta < 2*s) :
    0 < s*M*M-(k+s)*(beta*M+54) := by
  have h0 := Int.mul_nonneg (show 0 <= s by omega) (show 0 <= M-(2*k-5) by omega)
  have h1 := Int.mul_nonneg (show 0 <= 2*s-beta-1 by omega) (show 0 <= k by omega)
  have h2 := Int.mul_le_mul_of_nonneg_right (show s <= 10 by omega) (show 0 <= beta by omega)
  have h3 := Int.mul_le_mul_of_nonneg_left (show beta <= 20 by omega) (show 0 <= (10:Int) by decide)
  have h4 : k-250 <= s*M-(k+s)*beta := by
    have he0 : s*(M-(2*k-5)) = s*M-2*s*k+5*s := by grind
    have he1 : (2*s-beta-1)*k = 2*s*k-beta*k-k := by grind
    have he2 : (k+s)*beta = beta*k+s*beta := by grind
    rw [he0] at h0
    rw [he1] at h1
    rw [he2]
    omega
  have h5 := Int.mul_le_mul_of_nonneg_right h4 (show 0 <= M by omega)
  have h6 := Int.mul_le_mul_of_nonneg_right (show 2*k-5 <= M by omega) (show 0 <= k-250 by omega)
  have h7 := Int.mul_nonneg (show 0 <= k-1000 by omega) (show 0 <= k by omega)
  have h6' : 2*(k*k)-505*k+1250 <= (k-250)*M := by
    calc
      _ = (2*k-5)*(k-250) := by grind
      _ <= M*(k-250) := h6
      _ = _ := by grind
  have h7' : 0 <= k*k-1000*k := by
    calc
      0 <= (k-1000)*k := h7
      _ = _ := by grind
  have he : s*M*M-(k+s)*(beta*M+54) = (s*M-(k+s)*beta)*M-54*(k+s) := by grind
  calc
    0 < (s*M-(k+s)*beta)*M-54*(k+s) := by omega
    _ = _ := he.symm

-- The odd exceptional allocation is forced to use at least 3 first-part
-- edges; including the 2-0-2 paths, its minimum occurs at 3.
theorem allocationMin (k M t : Int) (hk : 7 <= k)
    (hM : 2*k-5 <= M) (ht : 3 <= t ∧ t <= k+2) :
    12*M+3*(k-1) <= t*(4*M+k+2-t) := by
  have h := Int.mul_nonneg (show 0 <= t-3 by omega) (show 0 <= 4*M+k-1-t by omega)
  have he : (t-3)*(4*M+k-1-t) = t*(4*M+k+2-t)-(12*M+3*(k-1)) := by grind
  rw [he] at h
  omega

theorem oddDifference (k M : Int) :
    (k+2)*(M-1)*M+12*M+3*(k-1)-k*(M+1)*(M+2) =
      2*M*(M-(2*k-5))+k-3 := by grind

theorem oddUpper (k M : Int) (hk : 7 <= k) (hM : 2*k-5 <= M) :
    k*(M+1)*(M+2) < (k+2)*(M-1)*M+12*M+3*(k-1) := by
  have h := Int.mul_nonneg (show 0 <= 2*M by omega) (show 0 <= M-(2*k-5) by omega)
  have hd := oddDifference k M
  omega

theorem oddLower (k : Int) (hk : 7 <= k) :
    (k+2)*((2*k-6)-1)*(2*k-6)+12*(2*k-6)+3*(k-1) < k*((2*k-6)+1)*((2*k-6)+2) := by
  have hd := oddDifference k (2*k-6)
  have he : 2*(2*k-6)*((2*k-6)-(2*k-5))+k-3 = -3*k+9 := by grind
  rw [he] at hd
  omega

#print axioms nearMaxUniqueOdd
#print axioms weightBoundOdd
#print axioms defectExcludedOdd
#print axioms allocationMin
#print axioms oddDifference
#print axioms oddUpper
#print axioms oddLower
end RankThreeOdd96
