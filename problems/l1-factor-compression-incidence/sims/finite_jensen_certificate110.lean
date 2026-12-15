import Lean

def sumFirst : List (Int × Int) → Int
  | [] => 0
  | z :: zs => z.1 + sumFirst zs

def sumSecond : List (Int × Int) → Int
  | [] => 0
  | z :: zs => z.2 + sumSecond zs

def countI : List (Int × Int) → Int
  | [] => 0
  | _ :: zs => 1 + countI zs

theorem sum_pairwise_bound (a t u : Int) (zs : List (Int × Int))
    (h : ∀ z, z ∈ zs → 2 * u * z.2 ≤ 2 * t * z.1 + a * (t + z.1)) :
    2 * u * sumSecond zs ≤ 2 * t * sumFirst zs + a * (countI zs * t + sumFirst zs) := by
  induction zs with
  | nil => simp [sumSecond, sumFirst, countI]
  | cons z zs ih =>
    have hz : 2 * u * z.2 ≤ 2 * t * z.1 + a * (t + z.1) := h z (by simp)
    have htail : ∀ w, w ∈ zs → 2 * u * w.2 ≤ 2 * t * w.1 + a * (t + w.1) := by
      intro w hw
      exact h w (by simp [hw])
    have hrec := ih htail
    simp only [sumSecond, sumFirst, countI]
    calc
      2 * u * (z.2 + sumSecond zs) = 2 * u * z.2 + 2 * u * sumSecond zs := by simp [Int.mul_add]
      _ ≤ (2 * t * z.1 + a * (t + z.1)) + (2 * t * sumFirst zs + a * (countI zs * t + sumFirst zs)) := Int.add_le_add hz hrec
      _ = 2 * t * (z.1 + sumFirst zs) + a * ((1 + countI zs) * t + (z.1 + sumFirst zs)) := by
        simp [Int.mul_add, Int.add_mul, Int.mul_assoc, Int.mul_comm, Int.mul_left_comm, Int.add_assoc, Int.add_comm, Int.add_left_comm]

theorem finite_sqrt_jensen_certificate (a : Int) (xs : List (Int × Int))
    (hsquare : ∀ z, z ∈ xs → z.2 * z.2 = z.1 * z.1 + a * z.1)
    (hpair : ∀ z w, z ∈ xs → w ∈ xs → 2 * z.2 * w.2 ≤ 2 * z.1 * w.1 + a * (z.1 + w.1)) :
    sumSecond xs * sumSecond xs ≤ sumFirst xs * sumFirst xs + a * countI xs * sumFirst xs := by
  induction xs with
  | nil => simp [sumSecond, sumFirst, countI]
  | cons z zs ih =>
    have hzmem : z ∈ z :: zs := by simp
    have hzt : z.2 * z.2 = z.1 * z.1 + a * z.1 := hsquare z hzmem
    have htail : ∀ w, w ∈ zs → w.2 * w.2 = w.1 * w.1 + a * w.1 := by
      intro w hw
      exact hsquare w (by simp [hw])
    have hpairHead : ∀ w, w ∈ zs → 2 * z.2 * w.2 ≤ 2 * z.1 * w.1 + a * (z.1 + w.1) := by
      intro w hw
      exact hpair z w hzmem (by simp [hw])
    have hcross := sum_pairwise_bound a z.1 z.2 zs hpairHead
    have hrec := ih (by
      intro w hw
      exact htail w hw) (by
      intro w v hw hv
      exact hpair w v (by simp [hw]) (by simp [hv]))
    simp only [sumSecond, sumFirst, countI]
    calc
      (z.2 + sumSecond zs) * (z.2 + sumSecond zs)
          = z.2 * z.2 + 2 * z.2 * sumSecond zs + sumSecond zs * sumSecond zs := by
              rw [Int.two_mul z.2, Int.add_mul]
              simp [Int.add_mul, Int.mul_add, Int.mul_assoc, Int.mul_comm, Int.mul_left_comm, Int.add_assoc, Int.add_comm, Int.add_left_comm]
      _ ≤ (z.1 * z.1 + a * z.1) + (2 * z.1 * sumFirst zs + a * (countI zs * z.1 + sumFirst zs)) + (sumFirst zs * sumFirst zs + a * countI zs * sumFirst zs) := by
              exact Int.add_le_add (Int.add_le_add (Int.le_of_eq hzt) hcross) hrec
      _ = (z.1 + sumFirst zs) * (z.1 + sumFirst zs) + a * (1 + countI zs) * (z.1 + sumFirst zs) := by
              rw [Int.two_mul z.1, Int.add_mul]
              simp [Int.add_mul, Int.mul_add, Int.mul_assoc, Int.mul_comm, Int.mul_left_comm, Int.add_assoc, Int.add_comm, Int.add_left_comm]

#print axioms sum_pairwise_bound
#print axioms finite_sqrt_jensen_certificate
