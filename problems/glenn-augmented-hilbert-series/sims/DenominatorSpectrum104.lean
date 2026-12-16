import Std

namespace DenominatorSpectrum104

/-- Subadditivity on integer representatives (periodic residue weights are
    the intended application). -/
theorem subadd_sum (w : Int -> Int)
    (hsub : forall x y, w (x+y) <= w x + w y)
    (x : Int) (L : List Int) :
    w (x+L.sum) <= w x + (L.map w).sum := by
  induction L generalizing x with
  | nil => simp
  | cons a L ih =>
    simp only [List.sum_cons, List.map_cons]
    rw [show x + (a + L.sum) = (x+a) + L.sum by omega]
    have h1 := ih (x+a)
    have h2 := hsub x a
    omega

/-- A strictly positive Apéry slack is at least the multiplicity: both
    candidate weights represent the same residue. -/
theorem strict_residue_gap (m s a : Int) (w : Int -> Int)
    (hcong : forall x, w x % m = x % m)
    (hstrict : w s < w (s-a) + w a) :
    m <= w (s-a) + w a - w s := by
  have he : (w (s-a) + w a) % m = w s % m := by
    calc
      (w (s-a) + w a) % m = ((w (s-a)) % m + (w a) % m) % m := Int.add_emod ..
      _ = ((s-a) % m + a % m) % m := by rw [hcong, hcong]
      _ = (s-a+a) % m := (Int.add_emod ..).symm
      _ = w s % m := by rw [show s-a+a=s by omega, hcong]
  have hd := Int.dvd_of_emod_eq_zero (Int.emod_eq_emod_iff_emod_sub_eq_zero.mp he)
  exact Int.le_of_dvd (by omega) hd

/-- The nonempty tail has one strictly forbidden deletion. It supplies a
    full multiplicity gap even after arbitrary remaining tail summands. -/
theorem tail_gap (m s a : Int) (L : List Int) (w : Int -> Int)
    (hcong : forall x, w x % m = x % m)
    (hsub : forall x y, w (x+y) <= w x+w y)
    (hstrict : w s < w (s-a)+w a) :
    m <= w (s-a-L.sum) + w a + (L.map w).sum - w s := by
  have hg := strict_residue_gap m s a w hcong hstrict
  have h := subadd_sum w hsub (s-a-L.sum) L
  rw [show s-a-L.sum+L.sum=s-a by omega] at h
  omega

/-- Scale by c >= the number of tail atoms. The original slack then
    dominates the entire length credit. This is the pure-m-ray upper bound. -/
theorem scaled_intercept (m c s a : Int) (L : List Int) (w : Int -> Int)
    (hm : 0 <= m) (hc : 0 <= c)
    (hlen : (L.length : Int)+1 <= c)
    (hcong : forall x, w x % m = x % m)
    (hsub : forall x y, w (x+y) <= w x+w y)
    (hstrict : w s < w (s-a)+w a) :
    c*w s - (c*(w a+(L.map w).sum)-m*((L.length : Int)+1)) <=
      c*w (s-a-L.sum) := by
  have hg := tail_gap m s a L w hcong hsub hstrict
  have hs := Int.mul_le_mul_of_nonneg_left hg hc
  have hb := Int.mul_le_mul_of_nonneg_left hlen hm
  rw [Int.mul_comm c m] at hs
  simp only [Int.mul_sub, Int.mul_add] at hs
  simp only [Int.mul_add, Int.mul_one] at hb
  simp only [Int.mul_add]
  omega

/-- Integral version of the normalized Ramanujan-product inequality for
    inputs supported in disjoint CRT coordinates. -/
theorem disjoint_product (K X Y Z : Int)
    (hK : 0 < K) (hX : X <= K) (hY : Y <= K)
    (hprod : K*Z = X*Y) :
    K-Z <= (K-X)+(K-Y) := by
  have hn := Int.mul_nonneg (show 0 <= K-X by omega) (show 0 <= K-Y by omega)
  simp only [Int.mul_sub, Int.sub_mul] at hn
  rw [Int.mul_comm X K, <- hprod] at hn
  have ht : 0 <= K*(K-X-Y+Z) := by
    simp only [Int.mul_sub, Int.mul_add]
    omega
  by_cases hh : 0 <= K-X-Y+Z
  · omega
  · have hlt : K-X-Y+Z < 0 := by omega
    have hneg := Int.mul_neg_of_pos_of_neg hK hlt
    omega

/-- A large coordinate-occupancy charge absorbs any bounded negative slack
    of the primitive-period perturbations; on disjoint supports the latter
    already have nonnegative slack. -/
theorem combine_slack (m M B O P : Int)
    (hm : 0 <= m) (hM : 0 <= M) (hB : 0 <= B)
    (h : (0 <= O /\ 0 <= P) \/ (1 <= O /\ -M <= P)) :
    0 <= B + m*(M*O+P) := by
  have hq : 0 <= M*O+P := by
    rcases h with h | h
    · have h1 := Int.mul_nonneg hM h.1
      omega
    · have h1 := Int.mul_le_mul_of_nonneg_left h.1 hM
      rw [Int.mul_one] at h1
      omega
  have hn := Int.mul_nonneg hm hq
  omega

#print axioms subadd_sum
#print axioms strict_residue_gap
#print axioms tail_gap
#print axioms scaled_intercept
#print axioms disjoint_product
#print axioms combine_slack
end DenominatorSpectrum104
