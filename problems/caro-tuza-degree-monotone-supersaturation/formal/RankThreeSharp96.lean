import Lean
namespace RankThreeSharp96

-- Exact surplus coefficient comparison on the small branch (cleared denominators).
theorem smallBranchCoefficient (k d : Int) (hd : 8 <= d)
    (hdk : 2*d <= k) : 2*d*d+8*k <= d*(k+16) := by
  have h := Int.mul_nonneg (show 0 <= d-8 by omega) (show 0 <= k-2*d by omega)
  have he : (d-8)*(k-2*d) = d*(k+16)-(2*d*d+8*k) := by grind
  rw [he] at h
  omega

-- Degree-sum constraint allows at most one near-maximal vertex.
-- h=k/32; multiply comparisons by 8 or 16 to avoid fractions.
theorem nearMaxUnique (k D t a b : Int) (hk : 100 <= k)
    (hD : 2*k <= D) (ht : t <= 3*k+5)
    (ha : 16*D-k < 16*a) (hb : 16*D-k < 16*b) : t+1 < a+b := by omega

theorem nearMaxMissing (k D a b : Int)
    (ha : 16*D-k < 16*a) (hb : 2*a+b <= 2*D) : 8*b < k := by omega

-- Once a lower bound S-mM >= -34k sqrt(k) and upper bound
-- <=9k sqrt(k)-k^2/128+195840k are obtained, their combination
-- is impossible for sqrt(k)>=10000. Here r is an exact square root
-- parameter in the perfect-square case; see the independent interval
-- form below for arbitrary k (using a rational upper bound on sqrt(k)).
theorem largeBranchContradiction (k r : Int) (hr : 10000 <= r)
    (hk : 10000*r <= k) : 128*(43*r+195840) < k := by omega

-- An integer interval version applies with r=ceil(sqrt(k)), for k>=10^8.
-- It is enough that k >= 9999*r, which follows from r-1 < sqrt(k)
-- and r>=10001, or directly for r=10000,k=10^8.
theorem ceilRootComparison (k r : Int) (hr : 10000 <= r)
    (hk : 100000000 <= k) (hs : (r-1)*(r-1) < k) : 9998*r <= k := by
  by_cases h : r = 10000
  · omega
  · have hp := Int.mul_nonneg (show 0 <= r by omega) (show 0 <= r-10000 by omega)
    have he : (r-1)*(r-1) = r*(r-10000)+9998*r+1 := by grind
    rw [he] at hs
    omega

theorem largeBranchContradictionCeil (k r : Int) (hr : 10000 <= r)
    (hk : 9998*r <= k) : 128*(43*r+195840) < k := by omega

-- Lower bound on the weighted clique coefficient after t<=k+7.
theorem weightBound (k M w : Int) (hk : 100 <= k)
    (hM : 2*k+2 <= M)
    (h : w*(M*M-17*M-20) <= k*(M*M+3*M+2)) : w <= k+10 := by
  by_cases hn : w <= k+10
  · exact hn
  exfalso
  have h0 : 0 < M*M-17*M-20 := by
    have hp := Int.mul_nonneg (show 0 <= M-202 by omega) (show 0 <= M by omega)
    have he : (M-202)*M = M*M-202*M := by grind
    rw [he] at hp
    omega
  have h1 := Int.mul_le_mul_of_nonneg_right (show k+11 <= w by omega) (show 0 <= M*M-17*M-20 by omega)
  have h2 := Int.mul_le_mul_of_nonneg_right (show 2*k <= M by omega) (show 0 <= 10*M+11 by omega)
  have h3 := Int.mul_nonneg (show 0 <= M-202 by omega) (show 0 <= M by omega)
  have he1 : (k+11)*(M*M-17*M-20) - k*(M*M+3*M+2) = 11*M*M-187*M-220-k*(20*M+22) := by grind
  have he2 : (2*k)*(10*M+11) = k*(20*M+22) := by grind
  have he3 : M*(10*M+11) = 10*M*M+11*M := by grind
  have he4 : (M-202)*M = M*M-202*M := by grind
  have h2' : k*(20*M+22) <= 10*M*M+11*M := by
    calc
      _ = (2*k)*(10*M+11) := he2.symm
      _ <= M*(10*M+11) := h2
      _ = _ := he3
  have h3' : 0 <= M*M-202*M := by
    calc
      0 <= (M-202)*M := h3
      _ = _ := he4
  have hdiff : 0 < (k+11)*(M*M-17*M-20)-k*(M*M+3*M+2) := by
    calc
      0 < 11*M*M-187*M-220-k*(20*M+22) := by
        have ha : 11*M*M = 11*(M*M) := by grind
        have hb : 10*M*M = 10*(M*M) := by grind
        rw [ha]
        rw [hb] at h2'
        omega
      _ = _ := he1.symm
  omega

-- Complete exact finite offset check. L=2 is the only possible equality
-- z+1=2L, and only the residue-two tuple (-1,0,3) attains it.
theorem offsetSharp (x y z u K L : Int)
    (hx : -4 <= x ∧ x <= 4) (hy : -4 <= y ∧ y <= 4)
    (hz : -4 <= z ∧ z <= 4) (hxy : x < y) (hyz : y < z)
    (hu : x+y+z=u) (hK : (u=0 ∧ K=2) ∨ (u=1 ∧ K=5) ∨ (u=2 ∧ K=6))
    (hL : 2 <= L ∧ L <= 7) (hs : x*x+y*y+z*z=K+2*L) :
    z+1 <= 2*L ∧ (z+1 = 2*L → u=2 ∧ L=2 ∧ x=(-1) ∧ y=0 ∧ z=3) := by
  have hx0 : 0 <= x*x := by
    have hh := Int.sq_nonneg x
    have he : x^2=x*x := by grind
    rw [he] at hh
    exact hh
  have hy0 : 0 <= y*y := by
    have hh := Int.sq_nonneg y
    have he : y^2=y*y := by grind
    rw [he] at hh
    exact hh
  have hK0 : K <= 6 := by omega
  constructor
  · by_cases h : L = 2
    · have hzz : z <= 3 := by
        by_cases hz4 : z = 4
        · subst z
          omega
        · omega
      omega
    · omega
  · intro he
    have hl : L = 2 := by omega
    have hzz : z = 3 := by omega
    subst L
    subst z
    have xs : x=(-4) ∨ x=(-3) ∨ x=(-2) ∨ x=(-1) ∨ x=0 ∨ x=1 ∨ x=2 ∨ x=3 ∨ x=4 := by omega
    have ys : y=(-4) ∨ y=(-3) ∨ y=(-2) ∨ y=(-1) ∨ y=0 ∨ y=1 ∨ y=2 ∨ y=3 ∨ y=4 := by omega
    rcases xs with h|h|h|h|h|h|h|h|h <;> subst x <;>
      rcases ys with h|h|h|h|h|h|h|h|h <;> subst y <;>
      omega

-- Nonexceptional defect comparison. Integers s,beta are both small.
theorem defectExcluded (k M s beta : Int) (hk : 1000 <= k)
    (hM : 2*k+2 <= M) (hs : 1 <= s ∧ s <= 10)
    (hb : 0 <= beta ∧ beta < 2*s) :
    0 < s*M*M-(k+s)*(beta*M+54) := by
  have h0 := Int.mul_nonneg (show 0 <= s by omega) (show 0 <= M-(2*k+2) by omega)
  have h1 := Int.mul_nonneg (show 0 <= 2*s-beta-1 by omega) (show 0 <= k by omega)
  have h2 := Int.mul_le_mul_of_nonneg_right (show s <= 10 by omega) (show 0 <= beta by omega)
  have h3 := Int.mul_le_mul_of_nonneg_left (show beta <= 20 by omega) (show 0 <= (10:Int) by decide)
  have h4 : k-200 <= s*M-(k+s)*beta := by
    have he0 : s*(M-(2*k+2)) = s*M-2*s*k-2*s := by grind
    have he1 : (2*s-beta-1)*k = 2*s*k-beta*k-k := by grind
    have he2 : (k+s)*beta = beta*k+s*beta := by grind
    rw [he0] at h0
    rw [he1] at h1
    rw [he2]
    omega
  have h5 := Int.mul_le_mul_of_nonneg_right h4 (show 0 <= M by omega)
  have h6 := Int.mul_le_mul_of_nonneg_right (show 2*k+2 <= M by omega) (show 0 <= k-200 by omega)
  have h7 := Int.mul_nonneg (show 0 <= k-1000 by omega) (show 0 <= k by omega)
  have he : s*M*M-(k+s)*(beta*M+54) = (s*M-(k+s)*beta)*M-54*(k+s) := by grind
  have he6 : (2*k+2)*(k-200) = 2*k*k-398*k-400 := by grind
  have he7 : (k-1000)*k = k*k-1000*k := by grind
  have he8 : M*(k-200)=(k-200)*M := by grind
  have h6' : 2*k*k-398*k-400 <= (k-200)*M := by
    calc
      _ = (2*k+2)*(k-200) := he6.symm
      _ <= M*(k-200) := h6
      _ = _ := he8
  have h7' : 0 <= k*k-1000*k := by simpa [he7] using h7
  have h8 : 54*(k+s) < 2*k*k-398*k-400 := by
    have he9 : 2*k*k = 2*(k*k) := by grind
    rw [he9]
    omega
  calc
    0 < (s*M-(k+s)*beta)*M-54*(k+s) := by omega
    _ = _ := he.symm

-- Exact threshold polynomial and preceding counterexample value.
theorem exceptionalDifference (k M : Int) :
    (k+2)*(M-1)*M-k*(M+1)*(M+2) = 2*(M*M-(2*k+1)*M-k) := by grind

theorem sharpUpper (k M : Int) (hk : 0 <= k) (hM : 2*k+2 <= M) :
    k*(M+1)*(M+2) < (k+2)*(M-1)*M := by
  have h := Int.mul_le_mul_of_nonneg_right (show 1 <= M-(2*k+1) by omega) (show 0 <= M by omega)
  have he : (M-(2*k+1))*M = M*M-(2*k+1)*M := by grind
  rw [he] at h
  have hd := exceptionalDifference k M
  omega

theorem sharpLower (k : Int) (hk : 0 < k) :
    (k+2)*((2*k+1)-1)*(2*k+1) < k*((2*k+1)+1)*((2*k+1)+2) := by
  have hd := exceptionalDifference k (2*k+1)
  have he : (2*k+1)*(2*k+1)-(2*k+1)*(2*k+1)-k = -k := by omega
  rw [he] at hd
  omega

#print axioms smallBranchCoefficient
#print axioms nearMaxUnique
#print axioms nearMaxMissing
#print axioms largeBranchContradiction
#print axioms ceilRootComparison
#print axioms largeBranchContradictionCeil
#print axioms weightBound
#print axioms offsetSharp
#print axioms defectExcluded
#print axioms exceptionalDifference
#print axioms sharpUpper
#print axioms sharpLower
end RankThreeSharp96
