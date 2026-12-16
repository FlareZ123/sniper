import Std
namespace ShiftedCluster64

-- Denominator-cleared forms for s=a*a in [0,1].
theorem weight_half (s : Rat) (h : s <= 1) : 2*s <= 1+s := by grind

-- Head square mass is bounded by twice the angular curvature.
theorem square_curvature (s : Rat) (hs : 0 <= s) (h : s <= 1) :
    s*((1+s)*(1+s)) <= 4*s := by
  have hm : (1+s)*(1+s) <= 4 := by
    have hh := Rat.mul_nonneg (show 0 <= 1-s by grind) (show 0 <= 3+s by grind)
    grind
  simpa [Rat.mul_comm (4:Rat) s] using (Rat.mul_le_mul_of_nonneg_left hm hs)

-- Weighted mass balance at a shifted, not necessarily exactly matched radius.
theorem degree_from_offset (d k K eta W T : Rat)
    (hd : 0 <= d) (he : eta <= -K) (hw : W <= d/2) (ht : 0 <= T)
    (hk : k = eta+W-T) : K+2 <= d+2-k := by grind

theorem degree_from_many (d k K eta E W T : Rat)
    (hd : 2*(K+E) <= d) (he : eta <= E) (hw : W <= d/2) (ht : 0 <= T)
    (hk : k = eta+W-T) : K+2 <= d+2-k := by grind

-- Large signed sum forces many indexed head roots via Cauchy--Schwarz.
theorem many_from_signed_mass (d K H X : Rat)
    (_hd : 0 <= d) (hH : 0 < H)
    (hcs : X*X <= d*(2*H)) (hx : 4*K*H < X*X) : 2*K < d := by
  by_cases hn : 2*K < d
  · exact hn
  · have hh := Rat.mul_nonneg (show 0 <= 2*K-d by grind) (show 0 <= 2*H by grind)
    grind

-- In the finite exponential-head saddle, h=k-1-d+u has negative real part.
theorem finite_drift_negative (k d eta u W T : Rat)
    (hd : 0 <= d) (he : eta <= -u) (hw : W <= d/2) (ht : 0 <= T)
    (hk : k = eta+W-T) : k-1-d+u <= -1 := by grind

-- At the phase choice i, the complex-envelope equation on xi=v+i*y
-- is -(y+u)*exp(y)+(y-u)*exp(-y)=0, or y*sinh(y)+u*cosh(y)=0.
theorem envelope_pair (u y ep em : Rat) :
    -(y+u)*ep + (y-u)*em = -(y*(ep-em)+u*(ep+em)) := by grind

-- The zero after the real phase shift remains in the upper half-plane.
theorem nonreal_rescale (scale y : Rat) (hs : 0 < scale) (hy : 0 < y) :
    0 < scale*y := Rat.mul_pos hs hy

-- A surviving multiple root has degree r and residual pure-derivative deficit r-2.
theorem residual_deficit (m k t r J : Int)
    (hr : r = 2-k-t) (hJ : J = m+k+t) : m-J = r-2 := by omega

theorem residual_count (r : Nat) (hr : 2 <= r) :
    r-2+2 = r := by omega

-- Endpoint mass r-3/2 cannot be supplied by at most r-2 indexed real zeros.
theorem terminal_mass (r n S : Rat) (hS : S = r-3/2) (hn : S <= n) :
    r-2 < n := by grind

-- At most r-2 zeros at the origin on the whole compact mass path.
theorem origin_degree (r n S : Rat) (hS : S <= r-3/2) (hn : n <= S) :
    n < r-1 := by grind

#print axioms weight_half
#print axioms square_curvature
#print axioms degree_from_offset
#print axioms degree_from_many
#print axioms many_from_signed_mass
#print axioms finite_drift_negative
#print axioms envelope_pair
#print axioms nonreal_rescale
#print axioms residual_deficit
#print axioms residual_count
#print axioms terminal_mass
#print axioms origin_degree
end ShiftedCluster64
