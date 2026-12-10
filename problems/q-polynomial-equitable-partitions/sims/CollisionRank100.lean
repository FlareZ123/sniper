import Std

set_option warningAsError true
namespace CollisionRank100

-- A list of independent nontrivial variations each costs one rank unit.
theorem variation_budget (xs : List Nat) (hpos : ∀ x ∈ xs, 1 ≤ x) :
    xs.length ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : 1 ≤ x := hpos x (by simp)
    have ht : ∀ y ∈ xs, 1 ≤ y := by
      intro y hy
      exact hpos y (by simp [hy])
    have hh := ih ht
    simp only [List.length_cons, List.sum_cons]
    omega

theorem at_most_two (xs : List Nat) (hpos : ∀ x ∈ xs, 1 ≤ x)
    (h : xs.sum ≤ 2) : xs.length ≤ 2 := by
  have := variation_budget xs hpos
  omega

-- The only negative-origin star with >=3 active edges has exactly 3,
-- and the negative multiplicity is -1.
theorem punctured_star_budget (r k : Int) (hr : 3 ≤ r) (hk : 1 ≤ k)
    (h : (r-1)*k ≤ 2) : r=3 ∧ k=1 := by
  have h1 : (r-1)*1 ≤ (r-1)*k := Int.mul_le_mul_of_nonneg_left hk (by omega)
  have hr3 : r=3 := by omega
  subst r
  omega

theorem three_star_counts (k a b c rest : Int) (hk : 1 ≤ k)
    (ha : k ≤ a) (hb : k ≤ b) (hc : k ≤ c) (hr : 0 ≤ rest)
    (h : -k+a+b+c+rest=2) : k=1 ∧ a=1 ∧ b=1 ∧ c=1 ∧ rest=0 := by omega

theorem two_star_counts (k a b rest : Int) (hk : 1 ≤ k)
    (ha : k ≤ a) (hb : k ≤ b) (hr : 1 ≤ rest)
    (h : -k+a+b+rest=2) : k=1 ∧ a=1 ∧ b=1 ∧ rest=1 := by omega

-- A distinct pair of eigenvalues cannot be separated by a nonzero
-- multiple of n if the weighted trace-of-square bound is sufficiently small.
theorem small_divisible_gap (n x y : Int) (hn : 0 < n)
    (h : (x-y)*(x-y) < n*n) (hd : n ∣ x-y) : x=y := by
  obtain ⟨q,hq⟩ := hd
  by_cases hz : q=0
  · simp [hz] at hq; omega
  · by_cases hp : 1 ≤ q
    · have hnx : n*1 ≤ n*q := Int.mul_le_mul_of_nonneg_left hp (by omega)
      have hnxy : n ≤ x-y := by omega
      have hm1 : n*n ≤ (x-y)*n := Int.mul_le_mul_of_nonneg_right hnxy (by omega)
      have hm2 : (x-y)*n ≤ (x-y)*(x-y) := Int.mul_le_mul_of_nonneg_left hnxy (by omega)
      omega
    · have hqn : q ≤ -1 := by omega
      have hnx : n*q ≤ n*(-1) := Int.mul_le_mul_of_nonneg_left hqn (by omega)
      have hnxy : n ≤ y-x := by omega
      have hm1 : n*n ≤ (y-x)*n := Int.mul_le_mul_of_nonneg_right hnxy (by omega)
      have hm2 : (y-x)*n ≤ (y-x)*(y-x) := Int.mul_le_mul_of_nonneg_left hnxy (by omega)
      have hh : (y-x)*(y-x)=(x-y)*(x-y) := by grind
      omega

#print axioms variation_budget
#print axioms at_most_two
#print axioms punctured_star_budget
#print axioms three_star_counts
#print axioms two_star_counts
#print axioms small_divisible_gap
end CollisionRank100
