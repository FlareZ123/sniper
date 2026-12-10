import Std

-- The arithmetic of opposite-pair padding after two holes.
theorem even_padding (n k : Nat) (hn : n % 2 = 1) (hn7 : 7 <= n)
    (hk : k % 2 = 0) (hlo : 2 <= k) (hhi : k <= n-4) :
    (k-2)/2 + 2 <= (n-3)/2 := by omega

theorem odd_single_padding (n k : Nat) (hn : n % 2 = 1) (hn7 : 7 <= n)
    (hk : k % 2 = 1) (hlo : 2 <= k) (hhi : k <= n-4) :
    (k-1)/2 + 1 <= (n-3)/2 := by omega

theorem odd_triple_padding (n k : Nat) (hn : n % 2 = 1) (hn7 : 7 <= n)
    (hk : k % 2 = 1) (hlo : 2 <= k) (hhi : k <= n-4) :
    (k-3)/2 + 2 <= (n-3)/2 := by omega

theorem matching_survives (n : Nat) (hn : n % 2 = 1) (hn7 : 7 <= n) :
    0 < (n-1)/2 - 2 := by omega

-- Explicit cutoff inequalities for the independent order-three review.
theorem large_h_scalar (h : Nat) (hh : 192 <= h) : 17280 < h*h := by
  have h1 : 192*192 <= h*h := Nat.mul_le_mul hh hh
  omega

theorem small_s_scalar (h : Nat) (hh : 2048 <= h) : 1264 < h := by omega

theorem s3_scalar (h : Nat) (hh : 2048 <= h) :
    4*(33*h+132) < (h-3)*(h-4) := by
  have h1 : 2044*(h-3) <= (h-4)*(h-3) := Nat.mul_le_mul_right _ (by omega)
  rw [Nat.mul_comm (h-4)] at h1
  omega

theorem s2_scalar (h : Nat) (hh : 2048 <= h) :
    4*(24*h+72) < (h-3)*(h-14) := by
  have h1 : 2034*(h-3) <= (h-14)*(h-3) := Nat.mul_le_mul_right _ (by omega)
  rw [Nat.mul_comm (h-14)] at h1
  omega

theorem cubic_resonance (x a k : Int) (hk : k % 3 = 2) :
    (2*(x+k*a)+2*a)%3 = 0 ↔ x%3=0 := by
  have hh : k+1=3*((k+1)/3) := by omega
  have h1 : 2*(x+k*a)+2*a = 2*x+3*(2*((k+1)/3)*a) := by
    calc
      2*(x+k*a)+2*a = 2*x+2*((k+1)*a) := by grind
      _ = _ := by rw [hh]; grind
  rw [h1]
  omega

#print axioms even_padding
#print axioms odd_single_padding
#print axioms odd_triple_padding
#print axioms matching_survives
#print axioms large_h_scalar
#print axioms small_s_scalar
#print axioms s3_scalar
#print axioms s2_scalar
#print axioms cubic_resonance
