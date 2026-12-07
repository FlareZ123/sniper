import Lean

/- Arithmetic cores of the Fourier/minimax proof. The circle pigeonhole,
   Fourier expectation and random matching arguments are proved in prose. -/

theorem signBalance (s d t : Int) (hs : -t <= s) (hs' : s <= t)
    (hd : 0 <= d) (hd' : d <= t) :
    let a := if 0 <= s then s-d else s+d;
    -t <= a /\ a <= t := by
  dsimp
  split <;> omega

theorem rankAfterSkips (i b r : Nat) (hr : r <= i+b)
    (hprotected : i <= b -> r = i) : r <= 2*i := by
  by_cases h : i <= b
  · have := hprotected h
    omega
  · omega

theorem returnEnough (m n b g : Int) (hm : 0 < m)
    (hn : m*(4*b+1) <= n) (hg : n-m <= 2*m*g) : 2*b <= g := by
  apply Classical.byContradiction
  intro h
  have hlt : g < 2*b := by omega
  have hmul := Int.mul_lt_mul_of_pos_left hlt (show 0 < 2*m by omega)
  simp only [Int.mul_add, Int.mul_one] at hn
  have heq : m*(4*b) = 2*m*(2*b) := by
    simp [Int.mul_left_comm, Int.mul_comm]
  omega

theorem lowerReturnBudget (m l j : Int) (hm : 0 < m)
    (hl : 2*l+1 < m) (hj : 2*m*m <= j+1) : m*(4*l+1) <= j+1 := by
  have h : 4*l+1 <= 2*m := by omega
  have h' := Int.mul_le_mul_of_nonneg_left h (show 0<=m by omega)
  rw [← Int.mul_assoc, Int.mul_comm m 2] at h'
  omega

theorem thresholdRemainder (k j b q m h : Int) (hk : k=2*j+1)
    (hK : b+q+4*m*m-2 <= k) (hh : 2*h <= b+q-1) :
    2*m*m <= j-h+1 := by
  have hmul : 4*m*m = 2*(2*m*m) := by
    simp only [Int.mul_assoc]
    omega
  omega

theorem fejerNumerator (m : Int) :
    8*(2*m*m+1)-3*m*m = 13*m*m+8 := by
  simp only [Int.mul_add, Int.mul_one, Int.mul_assoc]
  omega

theorem fejerConstantPositive (m : Int) (hm : 0 < m) :
    6*m*m < 13*m*m+8 := by
  have h := Int.mul_nonneg (show 0 <= m by omega) (show 0 <= m by omega)
  have heq1 : 6*m*m = 6*(m*m) := Int.mul_assoc 6 m m
  have heq2 : 13*m*m = 13*(m*m) := Int.mul_assoc 13 m m
  omega

theorem matchingCovarianceNumerator (k : Int) : k*k - k*(k-2) = 2*k := by
  rw [Int.mul_sub, Int.mul_comm k 2]
  omega

theorem gapProductBound (i r d g : Int) (hi : 0 <= d)
    (hr : r <= 2*i) (hg : i*d <= g) : r*d <= 2*g := by
  have h := Int.mul_le_mul_of_nonneg_right hr hi
  rw [Int.mul_assoc] at h
  omega

#print axioms signBalance
#print axioms rankAfterSkips
#print axioms returnEnough
#print axioms lowerReturnBudget
#print axioms thresholdRemainder
#print axioms fejerNumerator
#print axioms fejerConstantPositive
#print axioms matchingCovarianceNumerator
#print axioms gapProductBound
