import Std

-- Intersection-number core, cleared of positive denominators.
-- b = D.L >= 0, h = H.L > 0, Hsq > 0.
-- a = D.H, c = D^2, m = extension index.
theorem slope_forces_null (a b c h Hsq m : Int)
    (hb : 0 ≤ b) (hh : 0 < h) (hH : 0 < Hsq)
    (hSlope : 2*a ≤ m*h) (hc2 : m*b ≤ c)
    (hHodge : c*h*h ≤ 2*a*b*h - Hsq*b*b) :
    b = 0 ∧ c = 0 := by
  have hp : 0 ≤ b*h := Int.mul_nonneg hb (Int.le_of_lt hh)
  have h1 := Int.mul_le_mul_of_nonneg_right hSlope hp
  have h2 := Int.mul_le_mul_of_nonneg_right hc2
    (Int.mul_nonneg (Int.le_of_lt hh) (Int.le_of_lt hh))
  have h3 : 2*a*(b*h) = 2*a*b*h := by grind
  have h4 : (m*h)*(b*h) = (m*b)*(h*h) := by grind
  have h5 : c*(h*h) = c*h*h := by grind
  have h6 : Hsq*b*b ≤ 0 := by omega
  by_cases he : b = 0
  · subst b
    simp at hc2 hHodge
    constructor
    · rfl
    · by_cases hc : c = 0
      · exact hc
      · have hc' : 0 < c := by omega
        have hp' : 0 < c*h*h := Int.mul_pos (Int.mul_pos hc' hh) hh
        omega
  · have hb' : 0 < b := by omega
    have hp : 0 < Hsq*b*b := Int.mul_pos (Int.mul_pos hH hb') hb'
    omega

-- Riemann-Roch contradiction for a stable rank two extension with
-- c1^2=c2=0 on a rational surface with K.H<0.
theorem stable_extension_impossible (h0 h1 h2 : Nat)
    (simple : h0 = 1) (dualVanishing : h2 = 0)
    (rr : (h0 : Int) - h1 + h2 = 4) : False := by omega

-- Exact Pick/Euler identities use doubled dimensions to stay integral.
theorem closed_critical_chi (s B m : Int) :
    s*s*m*m + B*m + 2 - (s*m)*(s*m+1) = (B-s)*m + 2 := by grind

theorem interior_critical_chi (s B m : Int) :
    s*s*m*m - B*m + 2 - (s*m-1)*(s*m) = (s-B)*m + 2 := by grind

theorem closed_lower_band (s B m : Int) :
    s*s*m*m + B*m + 2 - (s*m-1)*(s*m) = (B+s)*m + 2 := by grind

theorem interior_lower_band (s B m : Int) :
    s*s*m*m - B*m + 2 - (s*m-2)*(s*m-1) = (3*s-B)*m := by grind

-- Once the normalized area is s^2, the positive ample coefficients
-- for D-K in the closed lower band and for D_i-K in the interior band.
theorem closed_ampleness (s B m d : Int)
    (hs : 0 < s) (hB : 0 < B) (hd : 0 ≤ d)
    (hb : d ≤ s*m-1) :
    0 < d+1 ∧ 0 < s*(s*m-d-1)+B := by
  have ht : 0 ≤ s*m-d-1 := by omega
  have hp := Int.mul_nonneg (Int.le_of_lt hs) ht
  omega

theorem interior_ampleness (s m d : Int) (hd : 0 ≤ d)
    (hb : d ≤ s*m-2) :
    0 < d+1 ∧ 0 < s*m-d-1 := by omega

theorem interior_upper_empty (s B m d : Int)
    (hs : 0 < s) (hB : 0 < B) (hd : s*m ≤ d) :
    s*(s*m-d)-B < 0 := by
  have ht : 0 ≤ d-s*m := by omega
  have hp := Int.mul_nonneg (Int.le_of_lt hs) ht
  have he : s*(s*m-d) = -(s*(d-s*m)) := by grind
  omega

-- q-inversion defect, after canceling the base low-band series.
-- U(z^-1)=-1-U(z), V(z^-1)=V(z); c=(B-s)/2.
theorem defect_identity (q s c u v Ainv H : Int)
    (Bsum : Int) (hB : Bsum = -c*v+u+H) :
    1+q*s*v+q*(c*v-1-u)+(1-q)*Ainv
       + (-c-q*s)*v+u+(q-1)*Bsum =
    (q-1)*(H-1-Ainv) := by grind

#print axioms slope_forces_null
#print axioms stable_extension_impossible
#print axioms closed_critical_chi
#print axioms interior_critical_chi
#print axioms closed_lower_band
#print axioms interior_lower_band
#print axioms closed_ampleness
#print axioms interior_ampleness
#print axioms interior_upper_empty
#print axioms defect_identity
