import Std

namespace SmoothCluster124

/-- The arithmetic cancellation behind the pairwise gcd bound. -/
theorem common_dvd_difference {d a b B x : Int}
    (h1 : d ∣ x * a + 1) (h2 : d ∣ x * B * b + 1) :
    d ∣ B * b - a := by
  obtain ⟨u, hu⟩ := h1
  obtain ⟨v, hv⟩ := h2
  refine ⟨B * b * u - a * v, ?_⟩
  grind

/-- Ordered pairwise minimum sum, counting each unordered pair once. -/
def pairMin : List Nat → Nat
  | [] => 0
  | x :: xs => (xs.map (fun y => min x y)).sum + pairMin xs

def maxVal : List Nat → Nat
  | [] => 0
  | x :: xs => max x (maxVal xs)

theorem min_maxVal_le_sum_min (x : Nat) (xs : List Nat) :
    min x (maxVal xs) ≤ (xs.map (fun y => min x y)).sum := by
  induction xs with
  | nil => simp [maxVal]
  | cons y ys ih =>
    simp only [maxVal, List.map_cons, List.sum_cons]
    omega

/-- Valuation-wise Bonferroni inequality, with no bound on list length. -/
theorem sum_le_maxVal_add_pairMin (xs : List Nat) :
    xs.sum ≤ maxVal xs + pairMin xs := by
  induction xs with
  | nil => simp [maxVal, pairMin]
  | cons x ys ih =>
    have h := min_maxVal_le_sum_min x ys
    simp only [List.sum_cons, maxVal, pairMin]
    omega

/-- Capping exponents cannot increase pairwise minima. -/
theorem min_cap_le (x y k : Nat) :
    min (min x k) (min y k) ≤ min x y := by omega

#print axioms common_dvd_difference
#print axioms min_maxVal_le_sum_min
#print axioms sum_le_maxVal_add_pairMin
#print axioms min_cap_le

end SmoothCluster124
