import Std

namespace ForestSinksAgent32

-- Given the good-block mass lower bound and at least two zero components,
-- the integer inequality on the number of good blocks follows.
theorem sink_mass_bound (k g L S Sprime z : Int)
    (hk : 1 ≤ k) (hz : 2 ≤ z) (hs : Sprime ≤ S)
    (h : k*g - k*Sprime + (k-1)*z + 1 ≤ L-1) :
    k*(g-S+2) ≤ L := by
  have h1 : 0 ≤ k*(S-Sprime) := Int.mul_nonneg (by omega) (by omega)
  have h2 : 0 ≤ (k-1)*(z-2) := Int.mul_nonneg (by omega) (by omega)
  rw [Int.mul_sub] at h1
  simp only [Int.mul_sub, Int.sub_mul, Int.one_mul] at h2 h
  simp only [Int.mul_add, Int.mul_sub]
  omega

-- For a proper nonempty ideal missing both private sinks, the mass and
-- number-of-components bounds ensure its negative exponent is at least D_n.
theorem private_pair_alpha (r M c W a b : Int)
    (hr : 1 ≤ r) (hm : 0 < M) (hc : 2 ≤ c) (hw : a+b ≤ W) :
    (r-1)*M+a+b ≤ (r*(c-1)-1)*M+W := by
  have h1 : 0 ≤ (c-2)*M := Int.mul_nonneg (by omega) (by omega)
  have h2 := Int.mul_nonneg (show 0 ≤ r by omega) h1
  have h3 : r*(2*M) = 2*(r*M) := by
    rw [← Int.mul_assoc, Int.mul_comm r 2, Int.mul_assoc]
  simp only [Int.sub_mul, Int.mul_sub, Int.one_mul, Int.mul_one, Int.mul_assoc] at h2 ⊢
  rw [h3] at h2
  omega

-- Reflecting a two-source tie below a+b so that a is the larger endpoint
-- forces the inward path on its side to have just one cut.
theorem two_source_below_single (a b X Y P : Int)
    (h : b ≤ a) (hx : a+1 ≤ X) (hy : a+1 ≤ Y)
    (hp : X+Y ≤ P) : ¬ P < a+b := by omega

-- Root constant in the three-arm spider is twice a unit, and the least
-- pair mass is strictly below the full total mass.
theorem spider_pair_lt_total (a b d W1 W2 W3 c M : Int)
    (ha : a ≤ W1) (hb : b ≤ W2) (hd : 0 < d) (hdw : d ≤ W3)
    (hc : 0 < c) (hM : M = W1+W2+W3+c) : a+b < M := by omega

end ForestSinksAgent32
