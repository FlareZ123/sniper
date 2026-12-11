import Std

namespace CompressedCatenary

/-- Exact integer interval elimination for common submultisets. -/
theorem common_sum_iff (k y z w v c : Int)
    (hk : 1 <= k) (hc : 0 <= c) (hcy : c <= y) (hcz : c <= z)
    (hylo : y <= w) (hyhi : w <= k*y) (hzlo : z <= v) (hzhi : v <= k*z) :
    (∃ J : Int, c <= J ∧ J <= k*c ∧ y-c <= w-J ∧ w-J <= k*(y-c) ∧
       z-c <= v-J ∧ v-J <= k*(z-c)) ↔
    ((k-1)*c <= v-w+k*y-z ∧ (k-1)*c <= w-v+k*z-y) := by
  have hkc : c <= k*c := by
    have H := Int.mul_le_mul_of_nonneg_right hk hc
    simpa using H
  have hky : 0 <= k*(y-c) := Int.mul_nonneg (by omega) (by omega)
  have hkz : 0 <= k*(z-c) := Int.mul_nonneg (by omega) (by omega)
  have hylen : y-c <= k*(y-c) := by
    have H := Int.mul_le_mul_of_nonneg_right hk (show 0 <= y-c by omega)
    simpa using H
  have hzlen : z-c <= k*(z-c) := by
    have H := Int.mul_le_mul_of_nonneg_right hk (show 0 <= z-c by omega)
    simpa using H
  rw [Int.sub_mul, Int.one_mul]
  simp only [Int.mul_sub] at *
  constructor
  · rintro ⟨J, h1, h2, h3, h4, h5, h6⟩
    omega
  · rintro ⟨h1,h2⟩
    let J := max c (max (w - (k*y-k*c)) (v - (k*z-k*c)))
    refine ⟨J, ?_, ?_, ?_, ?_, ?_, ?_⟩
    all_goals dsimp [J] <;> omega

theorem cross_bound_iff (k y z w v c : Int) (hk : 2 <= k) :
    ((k-1)*c <= v-w+k*y-z ∧ (k-1)*c <= w-v+k*z-y) ↔
    (c <= (v-w+k*y-z)/(k-1) ∧ c <= (w-v+k*z-y)/(k-1)) := by
  have hp : 0 < k-1 := by omega
  constructor
  · rintro ⟨h1,h2⟩
    constructor
    · exact (Int.le_ediv_iff_mul_le hp).2 (by simpa [Int.mul_comm] using h1)
    · exact (Int.le_ediv_iff_mul_le hp).2 (by simpa [Int.mul_comm] using h2)
  · rintro ⟨h1,h2⟩
    constructor
    · simpa [Int.mul_comm] using (Int.le_ediv_iff_mul_le hp).1 h1
    · simpa [Int.mul_comm] using (Int.le_ediv_iff_mul_le hp).1 h2

theorem interpolation_rounding (s N H base err : Int)
    (hs : 1 <= s) (_hH : 0 <= H) (hN : H <= N)
    (hb : base <= N) (he : err <= H*(s-1)) :
    base + err <= s*N := by
  have hm := Int.mul_le_mul_of_nonneg_right hN (show 0 <= s-1 by omega)
  simp only [Int.mul_sub, Int.mul_one] at *
  rw [Int.mul_comm s N]
  omega

theorem max_envelope_endpoints (f g : Nat → Int) (m i : Nat)
    (hi : i <= m)
    (hf : ∀ a b, a <= b → f b <= f a)
    (hg : ∀ a b, a <= b → g a <= g b) :
    max (f i) (g i) <= max (max (f 0) (g 0)) (max (f m) (g m)) := by
  have h1 := hf 0 i (Nat.zero_le i)
  have h2 := hg i m hi
  omega

theorem min_envelope_endpoints (f g : Nat → Int) (m i : Nat)
    (hi : i <= m)
    (hf : ∀ a b, a <= b → f a <= f b)
    (hg : ∀ a b, a <= b → g b <= g a) :
    min (min (f 0) (g 0)) (min (f m) (g m)) <= min (f i) (g i) := by
  have h1 := hf 0 i (Nat.zero_le i)
  have h2 := hg i m hi
  omega

end CompressedCatenary

#print axioms CompressedCatenary.common_sum_iff
#print axioms CompressedCatenary.cross_bound_iff
#print axioms CompressedCatenary.interpolation_rounding
#print axioms CompressedCatenary.max_envelope_endpoints
#print axioms CompressedCatenary.min_envelope_endpoints
