import Lean

namespace PalindromicClusters73

-- The rational-center correction is separated on a dyadic denominator block.
-- Multiplying through denominators, for successive multiples m,n of d:
-- (a/d)(1/m^2 - 1/n^2) >= a/(8 M^3), for any positive a.
theorem dyadic_spacing_cross (M d m n : Int)
    (hM : 0 < M) (hd : 0 < d) (hm : M ≤ m)
    (hn : m+d ≤ n) (hu : n ≤ 2*M) :
    d*(m*m)*(n*n) ≤ 8*(M*M*M)*(n*n-m*m) := by
  have hm0 : 0 ≤ m := by omega
  have hn0 : 0 ≤ n := by omega
  have hM0 : 0 ≤ M := by omega
  have hd0 : 0 ≤ d := by omega
  have hm2 : m ≤ 2*M := by omega
  have h2M : 0 ≤ 2*M := by omega
  have hms : m*m ≤ (2*M)*(2*M) := by
    exact Int.le_trans (Int.mul_le_mul_of_nonneg_right hm2 hm0)
      (Int.mul_le_mul_of_nonneg_left hm2 h2M)
  have hns : n*n ≤ (2*M)*(2*M) := by
    exact Int.le_trans (Int.mul_le_mul_of_nonneg_right hu hn0)
      (Int.mul_le_mul_of_nonneg_left hu h2M)
  have hms0 : 0 ≤ m*m := Int.mul_nonneg hm0 hm0
  have hns0 : 0 ≤ n*n := Int.mul_nonneg hn0 hn0
  have hMs0 : 0 ≤ (2*M)*(2*M) := Int.mul_nonneg h2M h2M
  have hsq : (m*m)*(n*n) ≤ ((2*M)*(2*M))*((2*M)*(2*M)) := by
    exact Int.le_trans (Int.mul_le_mul_of_nonneg_right hms hns0)
      (Int.mul_le_mul_of_nonneg_left hns hMs0)
  have hupper := Int.mul_le_mul_of_nonneg_left hsq hd0
  have hl : d ≤ n-m := by omega
  have hr : 2*M ≤ n+m := by omega
  have hdiff : (n-m)*(n+m) = n*n-m*m := by
    rw [Int.sub_mul, Int.mul_add, Int.mul_add, Int.mul_comm m n]
    omega
  have hlow : d*(2*M) ≤ n*n-m*m := by
    rw [← hdiff]
    exact Int.le_trans (Int.mul_le_mul_of_nonneg_right hl h2M)
      (Int.mul_le_mul_of_nonneg_left hr (by omega))
  have hnonneg : 0 ≤ 8*(M*M*M) := by
    exact Int.mul_nonneg (by decide) (Int.mul_nonneg (Int.mul_nonneg hM0 hM0) hM0)
  have hlow' := Int.mul_le_mul_of_nonneg_left hlow hnonneg
  calc
    d*(m*m)*(n*n) = d*((m*m)*(n*n)) := by ac_rfl
    _ ≤ d*(((2*M)*(2*M))*((2*M)*(2*M))) := hupper
    _ = (8*(M*M*M))*(d*(2*M)) := by
      have h : (2:Int)*2*2*2 = 8*2 := by decide
      calc
        d*(((2*M)*(2*M))*((2*M)*(2*M))) = (2*2*2*2)*(d*M*M*M*M) := by ac_rfl
        _ = (8*2)*(d*M*M*M*M) := by rw [h]
        _ = (8*(M*M*M))*(d*(2*M)) := by ac_rfl
    _ ≤ 8*(M*M*M)*(n*n-m*m) := hlow'

-- If a group has total size T and at most U modes per cell, every cell count
-- is bounded by both.  The interpolation inequality below is the exact
-- algebraic core of the improved small-numerator bound.
theorem two_caps (c T U : Nat) (hT : c ≤ T) (hU : c ≤ U) :
    c*c ≤ T*U := Nat.mul_le_mul hT hU

theorem collision_bound (c T U : Nat) (hT : c ≤ T) (hU : c ≤ U) :
    (c*c)*(c*c) ≤ (c*c)*(T*U) :=
  Nat.mul_le_mul_left (c*c) (two_caps c T U hT hU)

-- Finite occupancy-energy lemma, with no frequency or asymptotic assumptions.
theorem occupancy_energy_le (xs : List Nat) (U : Nat)
    (h : ∀ c ∈ xs, c ≤ U) :
    (xs.map (fun c => c*c)).sum ≤ U*xs.sum := by
  induction xs with
  | nil => simp
  | cons c cs ih =>
    have hc : c ≤ U := h c (by simp)
    have ht : ∀ v ∈ cs, v ≤ U := by
      intro v hv
      exact h v (by simp [hv])
    have hcc : c*c ≤ U*c := Nat.mul_le_mul_right c hc
    simp only [List.map_cons, List.sum_cons, Nat.mul_add]
    exact Nat.add_le_add hcc (ih ht)

theorem occupancy_member_le_sum (xs : List Nat) (c : Nat)
    (hc : c ∈ xs) : c ≤ xs.sum := by
  induction xs with
  | nil => simp at hc
  | cons a as ih =>
    simp only [List.mem_cons] at hc
    simp only [List.sum_cons]
    rcases hc with rfl | hc
    · omega
    · have h := ih hc
      omega

theorem occupancy_interpolation (xs : List Nat) (U : Nat)
    (h : ∀ c ∈ xs, c ≤ U) :
    ((xs.map (fun c => c*c)).sum)*((xs.map (fun c => c*c)).sum)
      ≤ U*xs.sum*(xs.sum*xs.sum) := by
  have h1 := occupancy_energy_le xs U h
  have h2 := occupancy_energy_le xs xs.sum (occupancy_member_le_sum xs)
  exact Nat.mul_le_mul h1 h2

-- A rational group center a/d cannot be closer than 1/(4 M^2) to another
-- distinct center b/e (modulo an integer k), when d,e <= 2M.
theorem farey_cross (a b d e k M : Int)
    (hM : 0 < M) (_hd : 0 < d) (he : 0 < e)
    (hD : d ≤ 2*M) (hE : e ≤ 2*M)
    (hne : a*e-b*d-k*d*e ≠ 0) :
    d*e ≤ 4*M*M*(a*e-b*d-k*d*e).natAbs := by
  have hde : d*e ≤ (2*M)*(2*M) := by
    exact Int.le_trans (Int.mul_le_mul_of_nonneg_right hD (by omega))
      (Int.mul_le_mul_of_nonneg_left hE (by omega))
  have hn : (1:Int) ≤ ((a*e-b*d-k*d*e).natAbs : Int) := by omega
  have hpos : 0 ≤ 4*M*M := Int.mul_nonneg (Int.mul_nonneg (by decide) (by omega)) (by omega)
  have hmul := Int.mul_le_mul_of_nonneg_left hn hpos
  rw [Int.mul_one] at hmul
  calc
    d*e ≤ (2*M)*(2*M) := hde
    _ = 4*M*M := by
      calc
        (2*M)*(2*M) = (2*2)*(M*M) := by ac_rfl
        _ = 4*(M*M) := by rfl
        _ = 4*M*M := by ac_rfl
    _ ≤ _ := hmul

#print axioms dyadic_spacing_cross
#print axioms two_caps
#print axioms collision_bound
#print axioms farey_cross
#print axioms occupancy_energy_le
#print axioms occupancy_member_le_sum
#print axioms occupancy_interpolation

end PalindromicClusters73
