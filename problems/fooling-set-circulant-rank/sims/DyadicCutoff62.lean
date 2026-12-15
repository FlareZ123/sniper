import Std

namespace DyadicCutoff62

-- The arithmetic parts of the parity/mean and weighted allocation payments.
theorem nonparity_payment (K R e V : Int) (_h : 1 ≤ e) :
    (K-2)+(e-1)+(R-e+2)+R*(V-1)=K+R*V-1 := by grind

theorem strict_weight (E mu R s : Int) (he : 1 ≤ E) (hs : 2 ≤ s)
    (h : E+mu ≥ R) : s*E+mu ≥ R+1 := by
  have t := Int.mul_nonneg (show 0 ≤ s-2 by omega) (show 0 ≤ E by omega)
  grind

theorem large_effective_gap (a delta mu d E : Int) (ha : 2 ≤ a)
    (hd : 0 ≤ d) (hdelta : d ≤ delta) (hm : 1 ≤ mu) (he : 0 ≤ E) :
    (a-1)*delta+mu+E-d ≥ 1 := by
  have t := Int.mul_nonneg (show 0 ≤ a-2 by omega) (show 0 ≤ delta by omega)
  grind

theorem odd_gap (a delta mu d E v : Int) (ha : 1 ≤ a) (hdelta : 2 ≤ delta)
    (hm : 1 ≤ mu) (_he : 0 ≤ E) (hv : E ≥ 2*(v-a)) :
    (a-1)*delta+mu+E-d ≥ 2*v-d-1 := by
  have t := Int.mul_nonneg (show 0 ≤ a-1 by omega) (show 0 ≤ delta-2 by omega)
  grind

theorem collapsed_large_orbit (h v : Int) (hh : 4 ≤ h) (hv : 4 ≤ v) :
    (h/2-1)*v ≥ h-1 := by
  have t := Int.mul_nonneg (show 0 ≤ h/2-1 by omega) (show 0 ≤ v-4 by omega)
  have w : 4*(h/2-1) ≥ h-1 := by omega
  grind

theorem simple_cross_p3 (H P q : Int) (hp : P+3 ≤ H) (hq : 3 ≤ q) :
    2*(H-q)+(q-1)*(H-P) ≥ 2*H-1 := by
  have t := Int.mul_nonneg (show 0 ≤ q-1 by omega) (show 0 ≤ H-P-3 by omega)
  grind

theorem simple_cross_p_ge5 (H P p q : Int) (hp : P+3 ≤ H) (hq : 3 ≤ q)
    (hh : q+1 ≤ H) (hr : 5 ≤ p) :
    (p-1)*(H-q)+(q-1)*(H-P) ≥ 2*H-1 := by
  have t := Int.mul_nonneg (show 0 ≤ q-1 by omega) (show 0 ≤ H-P-3 by omega)
  have w := Int.mul_nonneg (show 0 ≤ p-5 by omega) (show 0 ≤ H-q by omega)
  grind

#print axioms nonparity_payment
#print axioms strict_weight
#print axioms large_effective_gap
#print axioms odd_gap
#print axioms collapsed_large_orbit
#print axioms simple_cross_p3
#print axioms simple_cross_p_ge5
end DyadicCutoff62
