import Std
namespace OuyangDegreeDirector

/-- A complete (n+1)-by-m(n+1) bipartite graph whose selected subgraph
has left-degree cap m and right-degree cap n occupies at most one side's
normalized mass. The premise `joint` encodes the two degree caps when
both selected sides are nonempty. -/
theorem weightedCap (m n x y : Int)
    (hm : 1 ≤ m) (hn : 1 ≤ n)
    (hx : 0 ≤ x) (hy : 0 ≤ y)
    (hxl : x ≤ n+1) (hyl : y ≤ m*(n+1))
    (joint : 0 < x → 0 < y → x ≤ n ∧ y ≤ m) :
    m*(n+1)*x+(n+1)*y ≤ (n+1)*(m*(n+1)) := by
  have hn1 : 0 ≤ n+1 := by omega
  have hm1 : 0 ≤ m*(n+1) := Int.mul_nonneg (by omega) hn1
  by_cases hx0 : x = 0
  · subst x
    have h := Int.mul_le_mul_of_nonneg_left hyl hn1
    omega
  · by_cases hy0 : y = 0
    · subst y
      have h := Int.mul_le_mul_of_nonneg_left hxl hm1
      grind
    · have hxy := joint (by omega) (by omega)
      have h1 := Int.mul_le_mul_of_nonneg_left hxy.1 hm1
      have h2 := Int.mul_le_mul_of_nonneg_left hxy.2 hn1
      grind

/-- Translation averaging of the weighted biclique cap: the aggregate
weighted selected counts are r*s*a and r*s*b, not merely a bound on
unweighted occupancy. -/
theorem weightedTotals (r s a b p : Int)
    (hr : 0 < r) (hs : 0 < s)
    (h : s*(r*a)+r*(s*b) ≤ p*(r*s)) : a+b ≤ p := by
  have h1 : (r*s)*(a+b) ≤ (r*s)*p := by grind
  exact Int.le_of_mul_le_mul_left h1 (Int.mul_pos hr hs)

/-- The selected smaller side occupies at most two thirds of the field
once the number of missing sums is at least twice the degree cap. -/
theorem smallerSide (k d a b p delta : Int)
    (hd : 1 ≤ d) (hk : 2*d ≤ k) (hdel : 1 ≤ delta)
    (hab : a ≤ b) (hdef : delta=a+b-p)
    (hbudget : k*delta ≤ d*a) : 3*a ≤ 2*p := by
  have h1 : 2*d*delta ≤ k*delta := Int.mul_le_mul_of_nonneg_right hk (by omega)
  have h2 : d*(2*delta) ≤ d*a := by grind
  have h3 := Int.le_of_mul_le_mul_left h2 (by omega : 0 < d)
  omega

/-- The metric-averaging step, with the Cauchy--Davenport covering count
encoded as H*M <= 2(p-1). H=|T-T|-1, and M is the number of copies. -/
theorem metricBudget (k d a p H M : Int)
    (hp : 0 < p) (hH : 0 ≤ H) (hsize : 3*a ≤ 2*p)
    (hmean : k*(p-a) ≤ 4*d*M*p)
    (hcover : H*M ≤ 2*(p-1)) (hd : 0 ≤ d) :
    k*H ≤ 24*d*(p-1) := by
  have hkneg : k < 0 ∨ 0 ≤ k := by omega
  rcases hkneg with hk | hk
  · have h1 : k*H ≤ 0 := by
      have h := Int.mul_le_mul_of_nonneg_right (show k ≤ 0 by omega) hH
      omega
    have h2 : 0 ≤ 24*d*(p-1) := Int.mul_nonneg (by omega) (by omega)
    omega
  · have h1 : k*p ≤ k*(3*(p-a)) := Int.mul_le_mul_of_nonneg_left (by omega) hk
    have h2 : 3*(k*(p-a)) ≤ 3*(4*d*M*p) := by omega
    have h3 : k*p ≤ (12*d*M)*p := by grind
    have h4 := Int.le_of_mul_le_mul_right h3 hp
    have h5 := Int.mul_le_mul_of_nonneg_right h4 hH
    have h6 := Int.mul_le_mul_of_nonneg_left hcover (show 0 ≤ 12*d by omega)
    grind

#print axioms weightedCap
#print axioms weightedTotals
#print axioms smallerSide
#print axioms metricBudget
end OuyangDegreeDirector
