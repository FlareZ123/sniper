import Std

set_option warningAsError true

namespace Saturated82

/-- The arithmetic contradiction for a singly saturated endpoint. -/
theorem single_impossible (D b c q h : Int)
    (hD : 11 <= D) (hb : D + 8 <= 2*b) (hc : D + 8 <= 2*c)
    (hq1 : b + 1 <= q) (hq2 : q <= c + 3)
    (hh0 : 0 <= h) (hh : h <= D - c + 1)
    (hprod : b*c - D - 1 <= h*q) : False := by
  have hbc : b <= c + 2 := by omega
  have hh5 : h <= b - 5 := by omega
  have hq0 : 0 <= q := by omega
  have hb5 : 0 <= b - 5 := by omega
  have hmul1 : h*q <= (b-5)*q := Int.mul_le_mul_of_nonneg_right hh5 hq0
  have hmul2 : (b-5)*q <= (b-5)*(c+3) := Int.mul_le_mul_of_nonneg_left hq2 hb5
  have he : (b-5)*(c+3) = b*c + 3*b - 5*c - 15 := by
    simp only [Int.sub_mul, Int.mul_add]
    omega
  omega

/-- The intersecting endpoint grids force the two forward degrees equal. -/
theorem double_balance (D m i j n : Int)
    (hD : 11 <= D) (hi : 0 <= i ∧ i <= 3) (hj : 0 <= j ∧ j <= 3)
    (hbi : D + 8 <= 2*(m-i)) (hcj : D + 8 <= 2*(m-j))
    (hl : m*m - (i+1)*(j+1) <= n)
    (hui : n <= m*(m-i-1)+D+1) (huj : n <= m*(m-j-1)+D+1) : i = 0 ∧ j = 0 := by
  have him : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by omega
  have hjm : j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 := by omega
  rcases him with rfl | rfl | rfl | rfl <;>
    rcases hjm with rfl | rfl | rfl | rfl <;>
    simp only [Int.mul_sub, Int.sub_zero, Int.reduceAdd, Int.reduceMul,
      Int.mul_one, Int.one_mul] at * <;> first | exact ⟨True.intro, True.intro⟩ | omega

/-- Scalar consequences of the pure balanced regime. -/
theorem pure_bounds (D m n s : Int)
    (_hm : 10 <= m) (hD : D <= 2*m-8) (hs : 0 <= s)
    (hn : n = m*m+s+1) (hmax : n-1-D <= m*(m-1)) :
    s <= D-m ∧ n <= m*m+m-7 ∧ m*m-2*m+8 <= n-1-D := by
  rw [Int.mul_sub, Int.mul_one] at hmax
  omega

/-- A nontrivial lower degree stratum cannot fit the endpoint hole set. -/
theorem low_stratum_impossible (D m h : Int)
    (hD : D <= 2*m-8) (hl : m-1 <= h) (hu : h <= D-m+1) : False := by omega

/-- In the distinct-component case, the common blue cross degree must be one. -/
theorem component_count (D m k V U n : Int)
    (hm : 10 <= m) (hD : D <= 2*m-8) (hk : 0 <= k)
    (hV : m+1 <= V) (hVD : V <= D+1)
    (hrow : m*(k+1)-1 <= V)
    (hcross : U-1 = m*V) (htot : U+V <= n)
    (hn : n <= m*m+m-7) : False := by
  have hkm : k = 0 := by
    by_cases hk0 : k = 0
    · exact hk0
    · have hk2 : 2 <= k+1 := by omega
      have hmul : m*2 <= m*(k+1) := Int.mul_le_mul_of_nonneg_left hk2 (by omega)
      omega
  have hmul : m*(m+1) <= m*V := Int.mul_le_mul_of_nonneg_left hV (by omega)
  rw [Int.mul_add, Int.mul_one] at hmul
  omega

#print axioms single_impossible
#print axioms double_balance
#print axioms pure_bounds
#print axioms low_stratum_impossible
#print axioms component_count

end Saturated82
