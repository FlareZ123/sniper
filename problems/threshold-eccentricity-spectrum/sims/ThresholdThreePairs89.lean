import Std

set_option maxHeartbeats 0
set_option maxRecDepth 8192

namespace ThresholdThreePairs89

-- The polynomial shear determinant at p^2, written entirely over integers.
theorem determinant_coefficient (a b c d e f : Int) :
  (a*b*c*d+a*b*c*f+a*b*e*f+a*d*e*f+c*d*e*f)
    -(b+d+f)*(a*b*c+a*b*e+a*d*e+c*d*e)+b*c*d*e
    +((a+c+e)*(b+d+f)-(b*c+(b+d)*e))*(b*c+(b+d)*e)
    -(a+c+e)*((b+d+f)*(b*c+(b+d)*e)-(b*b*c+(b+d)*(b+d)*e)) = 0 := by
  grind

-- A common degree-seven polynomial and the determinant identity leave only L.
theorem linear_difference (A C U V W L D t : Int) (ht : 0 < t)
    (h3 : 4*A+t*C = 0)
    (hd : A-D*C+L = 0)
    (h2 : 2*t*(t+2)*C-32*V-8*t*L = 0)
    (h1 : 4*t*(t+2)*C+(16*t-32)*V-64*U-16*t*W-16*t*L = 0)
    (h0 : (t-2)*U-t*W = 0) :
    (4*D+t)*C = 4*L ∧ U = V ∧
    2*(4*D+t)*V = -t*(2*D-1)*L ∧
    2*(4*D+t)*W = -(t-2)*(2*D-1)*L := by
  have hc : (4*D+t)*C = 4*L := by grind
  have huv0 : (16*(t+2))*(U-V) = 0 := by grind
  have huv : U = V := by
    rcases Int.mul_eq_zero.mp huv0 with h | h
    · omega
    · omega
  have hv : 2*(4*D+t)*V = -t*(2*D-1)*L := by grind
  have hw0 : t*(2*(4*D+t)*W+(t-2)*(2*D-1)*L) = 0 := by grind
  have hw : 2*(4*D+t)*W = -(t-2)*(2*D-1)*L := by
    rcases Int.mul_eq_zero.mp hw0 with h | h
    · omega
    · omega
  exact ⟨hc,huv,hv,hw⟩

-- The coefficient is strictly positive even at t=1, where t-2 is negative.
theorem positive_coefficient (a D t : Int)
    (ha : 1 ≤ a) (hD : 1 ≤ D) (ht : 1 ≤ t) :
    0 < 2*(4*D+t)*a+(t-2)*(2*D-1) := by
  have hnon : 0 ≤ 2*(a-1)*(4*D+t) :=
    Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (2:Int)) (by omega)) (by omega)
  have hdt : 0 < 2*D*t := Int.mul_pos (Int.mul_pos (by decide : 0 < (2:Int)) (by omega)) (by omega)
  have hid : 2*(4*D+t)*a+(t-2)*(2*D-1) =
      2*(a-1)*(4*D+t)+2*D*t+4*D+t+2 := by grind
  omega

-- The positive collision certificate is a polynomial consequence, with no division.
theorem positive_certificate (a ap ell ellp v vp z t h : Int)
    (hv : z*(vp-v) = -t*h*(ellp-ell))
    (hw : z*(ap*ellp-a*ell) = -(t-2)*h*(ellp-ell))
    (he : (ap-1)*vp = (a-1)*v) :
    (ellp-ell)*((z*a+(t-2)*h)*vp+(a-1)*t*h*ellp) = 0 := by
  grind

-- All hypotheses are scalar translations of positive run products and coefficients.
theorem product_unique (a ap ell ellp v vp D t : Int)
    (ha : 1 ≤ a) (hD : 1 ≤ D) (ht : 1 ≤ t)
    (hellp : 0 < ellp) (hvp : 0 < vp)
    (hv : 2*(4*D+t)*(vp-v) = -t*(2*D-1)*(ellp-ell))
    (hw : 2*(4*D+t)*(ap*ellp-a*ell) = -(t-2)*(2*D-1)*(ellp-ell))
    (he : (ap-1)*vp = (a-1)*v) : ellp = ell := by
  have hc := positive_certificate a ap ell ellp v vp (2*(4*D+t)) t (2*D-1) hv hw he
  have hfirst : 0 < (2*(4*D+t)*a+(t-2)*(2*D-1))*vp :=
    Int.mul_pos (positive_coefficient a D t ha hD ht) hvp
  have hsecond : 0 ≤ (a-1)*t*(2*D-1)*ellp :=
    Int.mul_nonneg
      (Int.mul_nonneg (Int.mul_nonneg (by omega) (by omega)) (by omega)) (by omega)
  have hbr : 0 < (2*(4*D+t)*a+(t-2)*(2*D-1))*vp+(a-1)*t*(2*D-1)*ellp := by omega
  rcases Int.mul_eq_zero.mp hc with h | h
  · omega
  · omega

-- Positive products recover the first and last run after ell is fixed.
theorem endpoint_recovery (ell a ap f fp : Int) (hell : 0 < ell)
    (ha : a*ell = ap*ell) (hf : f*ell = fp*ell) : a = ap ∧ f = fp := by
  have h1 : (a-ap)*ell = 0 := by grind
  have h2 : (f-fp)*ell = 0 := by grind
  have hae : a = ap := by
    rcases Int.mul_eq_zero.mp h1 with h | h
    · omega
    · omega
  have hfe : f = fp := by
    rcases Int.mul_eq_zero.mp h2 with h | h
    · omega
    · omega
  exact ⟨hae,hfe⟩

-- C_1-a*M=ell/b, D, S, and M recover all remaining runs.
theorem middle_recovery (ell b bp c cp d dp e ep f a C M S D : Int)
    (hell : 0 < ell) (hd : 0 < d)
    (hb : b*(C-a*M) = ell) (hbp : bp*(C-a*M) = ell)
    (hD : b+d+f = D) (hDp : bp+dp+f = D)
    (hS : a+c+e = S) (hSp : a+cp+ep = S)
    (hM : b*c+(b+d)*e = M) (hMp : bp*cp+(bp+dp)*ep = M) :
    b = bp ∧ c = cp ∧ d = dp ∧ e = ep := by
  have hnon : C-a*M ≠ 0 := by intro h; rw [h] at hb; simp at hb; omega
  have heq : (b-bp)*(C-a*M) = 0 := by grind
  have hbe : b = bp := by
    rcases Int.mul_eq_zero.mp heq with h | h
    · omega
    · exact False.elim (hnon h)
  have hde : d = dp := by omega
  have hezero : d*(e-ep) = 0 := by grind
  have hee : e = ep := by
    rcases Int.mul_eq_zero.mp hezero with h | h
    · omega
    · omega
  have hce : c = cp := by omega
  exact ⟨hbe,hce,hde,hee⟩

#print axioms determinant_coefficient
#print axioms linear_difference
#print axioms positive_coefficient
#print axioms positive_certificate
#print axioms product_unique
#print axioms endpoint_recovery
#print axioms middle_recovery
end ThresholdThreePairs89
