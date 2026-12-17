import Std

namespace WidthSync41

-- The variables are scalar parameters of actual planar constructions.
-- h is original altitude (least width), w the requested width,
-- k the number of homothetic outer strips, t the inner scale.
-- beta is the normalized width of an available three-piece fan.

theorem inverse_strip_balance (h w k t beta : Rat)
    (ht : t*h*beta=w) (hs : (1-t)*h=k*w) :
    beta*h=(k*beta+1)*w := by grind

-- Cross-multiplied inverse-width construction: theta=1/beta,
-- h/w=k+theta, inner scale t=theta*w/h.
theorem construct_strip_balance (h w k theta t beta : Rat)
    (hh : 0 < h) (hw : 0 < w) (hk : 0 ≤ k)
    (hth : 1 < theta) (hb : theta*beta=1)
    (he : h=(k+theta)*w) (ht : t*h=theta*w) :
    0 < t ∧ t ≤ 1 ∧ t*h*beta=w ∧ (1-t)*h=k*w := by
  have hp := Rat.mul_pos (show 0 < theta by grind) hw
  have hkw := Rat.mul_nonneg hk (show 0 ≤ w by grind)
  have hpos : 0 < t := by
    by_cases hn : 0 < t
    · exact hn
    · have hp' := Rat.mul_nonneg (show 0 ≤ -t by grind) (show 0 ≤ h by grind)
      grind
  have hle : t ≤ 1 := by
    by_cases hn : t ≤ 1
    · exact hn
    · have hp' := Rat.mul_pos (show 0 < t-1 by grind) hh
      grind
  exact ⟨hpos,hle,by grind,by grind⟩

-- Affine altitude synchronization for the two subtriangles:
-- h1=H*x/L1, h2=H*(D-x)/L2.  Multiplication form avoids
-- assumptions about totalized division at zero.
theorem two_altitude_identity (H D x L1 L2 h1 h2 : Rat)
    (hA : L1*h1=H*x) (hB : L2*h2=H*(D-x)) :
    L1*h1+L2*h2=H*D := by grind

theorem normalized_rotation_identity (H D x L1 L2 w u v C rho : Rat)
    (hL2 : 0 < L2) (hw : 0 < w)
    (hA : L1*w*u=H*x) (hB : L2*w*v=H*(D-x))
    (hC : L2*w*C=H*D) (hr : L2*rho=L1) :
    v=C-rho*u := by
  have hd := Rat.mul_pos hL2 hw
  have he : (L2*w)*(v-C+rho*u)=0 := by grind
  have hz : v-C+rho*u=0 := by
    by_cases hp : 0 < v-C+rho*u
    · have hpos := Rat.mul_pos hd hp; grind
    · by_cases hn : v-C+rho*u < 0
      · have hpos := Rat.mul_pos hd (show 0 < -(v-C+rho*u) by grind); grind
      · grind
  grind

-- Along a base cut interval of length ell, the normalized first
-- altitude travels length H*ell/(L1*w), which exceeds N when w small.
theorem normalized_cut_length (H ell L w N gap : Rat)
    (hL : 0 < L) (hw : 0 < w) (hgap : L*w*gap=H*ell)
    (hsmall : L*w*N < H*ell) : N < gap := by
  by_cases hn : N < gap
  · exact hn
  · have hh := Rat.mul_nonneg (Rat.mul_nonneg (show 0 ≤ L by grind) (show 0 ≤ w by grind))
      (show 0 ≤ N-gap by grind)
    grind

-- Number of strips bound: if h/w=k+theta with theta>1 then
-- the total number k+3 of strict quadrilaterals is < h/w+2.
theorem piece_upper (h w k theta : Rat) (hw : 0 < w)
    (ht : 1 < theta) (he : h=(k+theta)*w) :
    (k+3)*w < h+2*w := by
  have hp := Rat.mul_pos (show 0 < theta-1 by grind) hw
  grind

-- Universal area lower bound after summing piece-wise bounding
-- rectangle inequalities: N*D*w >= total area.
theorem area_count_lower (S D w N : Rat) (hS : 0 < S)
    (hD : 0 < D) (hw : 0 < w) (ha : S ≤ N*D*w) : 0 < N := by
  by_cases hN : 0 < N
  · exact hN
  · have h := Rat.mul_nonneg (Rat.mul_nonneg (show 0 ≤ -N by grind)
       (show 0 ≤ D by grind)) (show 0 ≤ w by grind)
    grind

-- Finite small-step covering lemma on the rational circle.  This is the
-- ordered-field / floor argument in the proof, with an explicit index bound.
-- The manuscript obtains a nonzero small step from irrational rotation by
-- pigeonhole over the real circle; no irrationality theorem is asserted here.
theorem small_step_hits_interval (a b c delta : Rat)
    (hd : 0 < delta) (hgap : delta < b-a) :
    ∃ (j m : Int), 1 ≤ j ∧ j ≤ (1/delta).floor+1 ∧
      a < c+(m : Rat)+(j : Rat)*delta ∧
      c+(m : Rat)+(j : Rat)*delta < b := by
  let m := (a-c).floor
  let y := a-c-(m : Rat)
  have hmlo := Rat.floor_le (a-c)
  have hmhi := Rat.lt_floor_add_one (a-c)
  rw [Rat.intCast_add] at hmhi
  have hy : 0 ≤ y := by dsimp [y,m]; grind
  have hy1 : y < 1 := by dsimp [y,m]; grind
  have hdn : delta ≠ 0 := by grind
  have hdiv := Rat.div_mul_cancel (a := y) hdn
  have hdiv1 := Rat.div_mul_cancel (a := (1 : Rat)) hdn
  have hq : 0 ≤ y/delta := by
    by_cases hn : 0 ≤ y/delta
    · exact hn
    · have hp := Rat.mul_pos (show 0 < -(y/delta) by grind) hd
      grind
  have hq1 : y/delta ≤ 1/delta := by
    by_cases hn : y/delta ≤ 1/delta
    · exact hn
    · have hp := Rat.mul_pos (show 0 < y/delta-1/delta by grind) hd
      grind
  have hf0 : 0 ≤ (y/delta).floor := Rat.le_floor_iff.mpr (by grind)
  have hf1 := Rat.floor_monotone hq1
  let j := (y/delta).floor+1
  have hfl := Rat.floor_le (y/delta)
  have hfr := Rat.lt_floor_add_one (y/delta)
  have hleft := Rat.mul_lt_mul_of_pos_right hfr hd
  have hright := Rat.mul_le_mul_of_nonneg_right hfl (show 0 ≤ delta by grind)
  have hleft' : y < (j : Rat)*delta := by
    dsimp [j]; grind
  have hright' : (j : Rat)*delta ≤ y+delta := by
    dsimp [j]
    rw [Rat.intCast_add]
    grind
  exact ⟨j,m,by dsimp [j]; omega,by dsimp [j]; omega,
    by dsimp [y] at hleft'; grind,
    by dsimp [y] at hright'; grind⟩

end WidthSync41

#print axioms WidthSync41.inverse_strip_balance
#print axioms WidthSync41.construct_strip_balance
#print axioms WidthSync41.two_altitude_identity
#print axioms WidthSync41.normalized_rotation_identity
#print axioms WidthSync41.normalized_cut_length
#print axioms WidthSync41.piece_upper
#print axioms WidthSync41.area_count_lower
#print axioms WidthSync41.small_step_hits_interval
