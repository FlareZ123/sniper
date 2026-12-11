import Std

namespace SecondBandZero43

/-- The two omitted rows have at most k+1 terms. -/
theorem singular_mass (p r k : Int) (hk : k=2*p+r) (hr : r<p) :
    p+2*r+2 ≤ k+1 := by omega

/-- The small-D and large-D coset inequalities both fail for k>=144.
    We clear denominators by 6 after using sqrt(k)<=k/12. -/
theorem coset_gap (k : Int) (hk : 144≤k) :
    (k+1)*(2*k-7)> k*k+72*k+48 := by
  have h := Int.mul_nonneg (show 0≤k by omega) (show 0≤k-144 by omega)
  grind

/-- The top two block sizes force M<=0 when the odd complement is composite. -/
theorem top_zero (p K : Int) (hp : 5≤p) (hK : 4≤K) :
    2*(2*p*p-2*p)-K*p*(p-1) ≤ 0 := by
  have h := Int.mul_nonneg (show 0≤K-4 by omega) (Int.mul_nonneg (show 0≤p by omega) (show 0≤p-1 by omega))
  grind

theorem top_negative (p K : Int) (hp : 5≤p) (hK : 4≤K) :
    2*(2*p*p-2)-K*(p*(p+1)-2)<0 := by
  have h0 := Int.mul_nonneg (show 0≤p by omega) (show 0≤p+1 by omega)
  have h1 := Int.mul_le_mul_of_nonneg_right (show 5≤p by omega) (show 0≤p+1 by omega)
  have h := Int.mul_nonneg (show 0≤K-4 by omega) (show 0≤p*(p+1)-2 by omega)
  grind

/-- In the large-D quotient-one case r^2<8p implies r<p/8. -/
theorem short_r (p r : Int) (hp : 512≤p) (hr : 0≤r) (hm : r*r<8*p) :
    8*r<p := by
  by_cases h : 8*r<p
  · exact h
  · have h1 : 0 ≤ 8*r-p := by omega
    have h2 : 0 ≤ 8*r+p := by omega
    have h3 := Int.mul_nonneg h1 h2
    have h4 := Int.mul_nonneg (show 0≤p by omega) (show 0≤p-512 by omega)
    grind

/-- The sum of the two incomplete-fiber deviations factors exactly. -/
theorem fiber_low (q u A C : Int) :
    q*A*u-A*u*u-C*(q-u)*(q-u)=(q-u)*(A*u-C*(q-u)) := by grind

theorem fiber_high (q u A C : Int) :
    q*C*(q-u)-A*u*u-C*(q-u)*(q-u)=-u*(A*u-C*(q-u)) := by grind

/-- Relation between top periodization weights, including their sign correction.
    The rational formula in the text is here cleared by p*L*d. -/
theorem weight_gap (p L d q u k b c A C s : Int)
    (hk : k+1=d*(q*L+u)) (hb : L*b=(p-1-L)*c)
    (hA : p*A=b-s*(L+1)) (hC : p*C=c+s*L) :
    p*L*d*(A*u-C*(q-u))=c*(p*d*u-(k+1))-s*L*(k+1) := by grind

/-- Proper prime-power discrepancy: the weighted ratio cannot cancel. -/
theorem proper_gap (m k d u : Int) (hm : 0≤m) (hd : 0<d)
    (hu : 1≤u) (hk : 3*(k+1)≤m*d) :
    3*(m*d*u-(k+1))≥2*m*d := by
  have hh := Int.mul_nonneg (Int.mul_nonneg hm (show 0≤d by omega)) (show 0≤u-1 by omega)
  grind

/-- Uniform residues in a prime-power lift are forced by the width-two bound. -/
theorem width_two (q x y a : Int) (hq : 3≤q) (hlo : -2≤x-y)
    (hhi : x-y≤2) (hm : x-y=q*a) : x=y := by
  by_cases ha : a≤ -1
  · have h := Int.mul_le_mul_of_nonneg_left ha (show 0≤q by omega)
    omega
  · by_cases hb : 1≤a
    · have h := Int.mul_le_mul_of_nonneg_left hb (show 0≤q by omega)
      omega
    · have : a=0 := by omega
      grind

/-- The aligned total of the two geometric progressions is -3p mod d. -/
theorem aligned_total (p k : Int) :
    (k-p+1)+(k-2*p+1)=2*(k+1)-3*p := by omega

/-- Large-quotient Vandermonde scalar comparisons, with denominators cleared. -/
theorem dominance_cubic (m : Int) (hm : 1536≤m) :
    m*m*m>576*m*m := by
  have h := Int.mul_pos (Int.mul_pos (show 0<m by omega) (show 0<m by omega)) (show 0<m-576 by omega)
  grind

theorem dominance_quintic (m : Int) (hm : 1536≤m) :
    m*m*m*m*m>7680*m*m*m := by
  have h1 := Int.mul_nonneg (show 0≤m by omega) (show 0≤m-1536 by omega)
  have h2 : 7680<m*m := by grind
  have h3 := Int.mul_pos (Int.mul_pos (Int.mul_pos (show 0<m by omega) (show 0<m by omega)) (show 0<m by omega)) (show 0<m*m-7680 by omega)
  grind

#print axioms singular_mass
#print axioms coset_gap
#print axioms top_zero
#print axioms top_negative
#print axioms short_r
#print axioms fiber_low
#print axioms fiber_high
#print axioms weight_gap
#print axioms proper_gap
#print axioms width_two
#print axioms aligned_total
#print axioms dominance_cubic
#print axioms dominance_quintic
end SecondBandZero43
