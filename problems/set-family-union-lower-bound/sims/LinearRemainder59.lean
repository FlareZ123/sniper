import Std

namespace LinearRemainder59

-- All weights are rational numbers; these lemmas clear their denominators.
theorem bernoulli_scaled (M : Int) (hM : 1 ≤ M) (n : Nat) :
    M*(M-1)^n + (n : Int)*M^n ≥ M^(n+1) := by
  induction n with
  | zero => simp [Int.pow_one]
  | succ n ih =>
    have hp : 0 ≤ M-1 := by omega
    have hmul := Int.mul_nonneg hp (show 0 ≤ M*(M-1)^n+(n:Int)*M^n-M^(n+1) by omega)
    have hnp := Int.mul_nonneg (show 0 ≤ (n:Int) by omega) (Int.pow_nonneg (m := n) (by omega : 0 ≤ M))
    simp only [Int.natCast_succ, Int.pow_succ] at hmul hnp ⊢
    grind

-- n=d-1, M>=3n. This is the strict inside-budget slack, scaled by M^(n-1).
theorem slack_scaled (M : Int) (n : Nat) (hM : 1 ≤ M) (hMn : 3*(n:Int) ≤ M) :
    2*M*(M-1)^n ≥ (M+(n:Int))*M^n := by
  have h := bernoulli_scaled M hM n
  have h2 := Int.mul_nonneg (show 0 ≤ M-3*(n:Int) by omega)
    (Int.pow_nonneg (m := n) (by omega : 0 ≤ M))
  rw [Int.pow_succ] at h
  grind

-- n=d-1. P=M^(n-1), T=(M-1)^n, k=r-d.
-- The numerator common to the level-d weights and f_d times level-(d-1) weights.
def currentNum (M n P T k : Int) : Int := (n+1)*M*P + 2*T*k
def weightedPrevNum (M n P T k : Int) : Int := n*(M-1)*P + 2*T*k

-- Crossing level r is changed to r-1, so k stays fixed.
theorem crossing_affine (M n P T k : Int) :
    currentNum M n P T k = (M+n)*P + weightedPrevNum M n P T k := by
  unfold currentNum weightedPrevNum
  grind

-- An inside edge retains level r, so k increases by one at the lower dimension.
theorem inside_slack (M n P T k : Int)
    (hslack : (M+n)*P ≤ 2*T) :
    currentNum M n P T k ≤ weightedPrevNum M n P T (k+1) := by
  unfold currentNum weightedPrevNum
  grind

-- The slack condition holds with P=M^m, T=(M-1)^(m+1), n=m+1.
theorem instantiated_slack (M : Int) (m : Nat) (hM : 1 ≤ M)
    (hMn : 3*((m:Int)+1) ≤ M) :
    (M+(m:Int)+1)*M^m ≤ 2*(M-1)^(m+1) := by
  have h := slack_scaled M (m+1) hM (by simpa using hMn)
  have he : (M+(m:Int)+1)*M^m*M ≤ (2*(M-1)^(m+1))*M := by
    simp only [Int.natCast_succ, Int.pow_succ M] at h
    grind
  exact Int.le_of_mul_le_mul_right he (by omega)

-- Sum the affine crossing identities and inside inequalities without changing denominator.
theorem combined_budget (M n P T : Int) (ins cross : List Int)
    (hslack : (M+n)*P ≤ 2*T) :
    (ins.map (currentNum M n P T)).sum + (cross.map (currentNum M n P T)).sum ≤
      (cross.length:Int)*(M+n)*P +
        (ins.map (fun k => weightedPrevNum M n P T (k+1))).sum +
        (cross.map (weightedPrevNum M n P T)).sum := by
  have h1 : (ins.map (currentNum M n P T)).sum ≤
      (ins.map (fun k => weightedPrevNum M n P T (k+1))).sum := by
    induction ins with
    | nil => simp
    | cons k ks ih =>
      have hk := inside_slack M n P T k hslack
      simp only [List.map_cons,List.sum_cons]
      omega
  have h2 : (cross.map (currentNum M n P T)).sum =
      (cross.length:Int)*(M+n)*P + (cross.map (weightedPrevNum M n P T)).sum := by
    induction cross with
    | nil => simp
    | cons k ks ih =>
      simp only [List.map_cons,List.sum_cons,List.length_cons,Int.natCast_succ]
      have hh := crossing_affine M n P T k
      grind
  omega

-- At the base d=1, linear weights fit the disjoint pair count.
theorem base_pair_weight (k : Int) (hk : 0 ≤ k) :
    2*(1+2*k) ≤ (k+1)*(k+2) := by
  have h : 0 ≤ k*(k-1) := by
    by_cases he : k = 0
    · simp [he]
    · exact Int.mul_nonneg hk (by omega)
  grind

-- An edge of higher level, projected one step without changing the minimum
-- level, pays for all of its excess over the unit crossing charge.
theorem excess_projected (M n P T k : Int)
    (hslope : 2*T ≤ (n+1)*M*P) :
    currentNum M n P T k - (n+1)*M*P ≤ currentNum M n P T (k-1) := by
  unfold currentNum
  grind

theorem pow_monotone_nonnegative (a b : Int) (ha : 0 ≤ a) (hab : a ≤ b) (n : Nat) :
    a^n ≤ b^n := by
  induction n with
  | zero => simp
  | succ n ih =>
    have hb : 0 ≤ b := by omega
    have h1 := Int.mul_nonneg ha (show 0 ≤ b^n-a^n by omega)
    have h2 := Int.mul_nonneg (show 0 ≤ b-a by omega) (Int.pow_nonneg (m := n) hb)
    simp only [Int.pow_succ]
    grind

theorem instantiated_slope_le_one (M : Int) (m : Nat) (hM : 1 ≤ M) :
    2*(M-1)^(m+1) ≤ ((m:Int)+2)*M*M^m := by
  have h := pow_monotone_nonnegative (M-1) M (by omega) (by omega) (m+1)
  have hp := Int.mul_nonneg (show 0 ≤ (m:Int) by omega) (Int.pow_nonneg (m := m+1) (by omega : 0 ≤ M))
  simp only [Int.pow_succ] at h hp ⊢
  grind

#print axioms bernoulli_scaled
#print axioms slack_scaled
#print axioms crossing_affine
#print axioms inside_slack
#print axioms instantiated_slack
#print axioms combined_budget
#print axioms base_pair_weight
#print axioms excess_projected
#print axioms pow_monotone_nonnegative
#print axioms instantiated_slope_le_one
end LinearRemainder59
