import Lean

namespace FixedSpaceDivisibility

/-- The triangular exponent j(j-1)/2, recursively to avoid division. -/
def tri : Nat → Nat
  | 0 => 0
  | j+1 => tri j + j

/-- Gaussian coefficients, using the recurrence q^k [n-1,k]+[n-1,k-1]. -/
def gb (q : Int) : Nat → Nat → Int
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | n+1, k+1 => q^(k+1) * gb q n (k+1) + gb q n k

/-- Alternating gsum Gaussian-binomial sum through degree m. -/
def gsum (q : Int) (n : Nat) : Nat → Int
  | 0 => gb q n 0
  | m+1 => gsum q n m + (-1 : Int)^(m+1) * q^(tri (m+1)) * gb q n (m+1)

theorem gb_zero (q : Int) (n : Nat) : gb q n 0 = 1 := by
  cases n <;> rfl

theorem gb_outside (q : Int) (n k : Nat) (h : n < k) : gb q n k = 0 := by
  induction n generalizing k with
  | zero => cases k <;> simp_all [gb]
  | succ n ih =>
    cases k with
    | zero => omega
    | succ k =>
      rw [gb, ih (k+1) (by omega), ih k (by omega)]
      simp

/-- Exact gsum q-binomial identity producing the large q-power. -/
theorem partial_gaussian (q : Int) (n m : Nat) :
    gsum q (n+1) m = (-1 : Int)^m * q^(tri (m+1)) * gb q n m := by
  induction m with
  | zero => simp [gsum, gb_zero, tri]
  | succ m ih =>
    rw [gsum, ih, gb]
    rw [show q^(tri (m+1+1)) = q^(tri (m+1)) * q^(m+1) by
          rw [show tri (m+1+1) = tri (m+1) + (m+1) by rfl, Int.pow_add],
        show (-1 : Int)^(m+1) = (-1 : Int)^m * (-1) by rw [Int.pow_succ]]
    grind

/-- Complete alternating sum vanishes in every positive dimension. -/
theorem complete_gaussian (q : Int) (n : Nat) : gsum q (n+1) (n+1) = 0 := by
  rw [partial_gaussian, gb_outside q n (n+1) (by omega)]
  simp

/-- Divisibility is preserved by finite sums, including negative summands. -/
theorem list_dvd_sum (d : Int) (xs : List Int) (h : ∀ x ∈ xs, d ∣ x) : d ∣ xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.sum_cons]
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    obtain ⟨a, ha⟩ := hx
    obtain ⟨b, hb⟩ := ht
    exact ⟨a+b, by rw [ha,hb,Int.mul_add]⟩

/-- A common power of q divides a product with exponent at least that power. -/
theorem exponent_dvd (q x : Int) (e b : Nat) (h : e ≤ b) : q^e ∣ q^b * x := by
  have he : b = e + (b-e) := by omega
  refine ⟨q^(b-e)*x, ?_⟩
  calc
    q^b * x = q^(e+(b-e)) * x := congrArg (fun z : Nat => q^z * x) he
    _ = q^e * (q^(b-e)*x) := by rw [Int.pow_add, Int.mul_assoc]

/-- Twice d times the continuous lower bound; x = k-r, m = n-r. -/
def scaled (d r m x : Int) : Int :=
  d*x*(x+1) + 2*(d-1)*(r+x)*(m-x)

theorem interpolation (d r m x : Int) :
    m*scaled d r m x - (m-x)*scaled d r m 0 - x*scaled d r m m =
      (d-2)*m*x*(m-x) := by
  unfold scaled
  grind

theorem endpoint_bound (d r m x : Int) (hd : 2 ≤ d) (hx : 0 ≤ x) (hxm : x ≤ m) :
    min (scaled d r m 0) (scaled d r m m) ≤ scaled d r m x := by
  have hm : 0 ≤ m := by omega
  by_cases hz : m = 0
  · have he : x = 0 := by omega
    simp [he, hz]
  · have hmp : 0 < m := by omega
    have hmx : 0 ≤ m-x := by omega
    have hq : 0 ≤ (d-2)*m*x*(m-x) := by
      apply Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg (by omega) hm) hx) hmx
    have hi := interpolation d r m x
    have h0 := Int.mul_le_mul_of_nonneg_left (Int.min_le_left (scaled d r m 0) (scaled d r m m)) hmx
    have h1 := Int.mul_le_mul_of_nonneg_left (Int.min_le_right (scaled d r m 0) (scaled d r m m)) hx
    have h2 : (m-x)*min (scaled d r m 0) (scaled d r m m) + x*min (scaled d r m 0) (scaled d r m m) = m*min (scaled d r m 0) (scaled d r m m) := by grind
    have h3 : m*min (scaled d r m 0) (scaled d r m m) ≤ m*scaled d r m x := by omega
    exact Int.le_of_mul_le_mul_left h3 hmp

#print axioms partial_gaussian
#print axioms complete_gaussian
#print axioms list_dvd_sum
#print axioms exponent_dvd
#print axioms interpolation
#print axioms endpoint_bound
end FixedSpaceDivisibility
