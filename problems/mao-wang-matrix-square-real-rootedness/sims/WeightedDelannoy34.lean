import Std
set_option maxHeartbeats 0
namespace WeightedDelannoy34

-- The exact cubic threshold: maximum of (w^2-w-1)/w^3 for w>0.
theorem threshold_identity (c w : Rat) :
    27*(c*w^3-w^2+w+1) = (27*c-5)*w^3+(w-3)^2*(5*w+3) := by grind

theorem threshold_positive (c w : Rat) (hc : 5/27 ≤ c) (hw : 0 < w) :
    0 ≤ c*w^3-w^2+w+1 := by
  have h1 := Rat.mul_nonneg (show 0 ≤ 27*c-5 by grind) (show 0 ≤ w^3 by
    have h := Rat.mul_nonneg (show 0 ≤ w by grind) (show 0 ≤ w by grind)
    have h' := Rat.mul_nonneg h (show 0 ≤ w by grind)
    grind)
  have hs : 0 ≤ (w-3)^2 := by
    by_cases h : 0 ≤ w-3
    · have h' := Rat.mul_nonneg h h
      grind
    · have h' := Rat.mul_nonneg (show 0 ≤ 3-w by grind) (show 0 ≤ 3-w by grind)
      grind
  have h2 := Rat.mul_nonneg hs (show 0 ≤ 5*w+3 by grind)
  have hi := threshold_identity c w
  grind

theorem below_threshold (c : Rat) (hc : c < 5/27) : c*3^3-3^2+3+1 < 0 := by grind

-- Evaluation of the quadratic for P_n(-a) at t=sqrt(c*b)=c*w.
-- The relation a*(w^2-1)=c*w^2+1 is exactly ab=c(a+b+1).
theorem spectral_identity (c w a : Rat) (h : a*(w^2-1)=c*w^2+1) :
    (w^2-1)*((c*w)^2-(1-a)*(c*w)+c*a)
      = c*(w+1)*(c*w^3-w^2+w+1) := by
  have he : (w^2-1)*((c*w)^2-(1-a)*(c*w)+c*a)
    = (w^2-1)*(c^2*w^2-c*w)+c*(w+1)*(a*(w^2-1)) := by grind
  rw [he,h]
  grind

-- If a lies below the Chebyshev band, a<=4/9; then a/b<1/2.
theorem small_branch_gate (a c : Rat) (ha : 0 ≤ a) (ha' : a ≤ 4/9) (hc : 5/27 ≤ c) :
    2*a*(a-c) < c*(a+1) := by
  have h1 := Rat.mul_nonneg ha (show 0 ≤ 4/9-a by grind)
  have h2 := Rat.mul_nonneg (show 0 ≤ c-5/27 by grind) (show 0 ≤ 3*a+1 by grind)
  grind

-- Pairing terms in the complete homogeneous polynomial with roots r and e/r.
-- This is the division-free inequality x + y <= 1 + x*y for x,y in [0,1].
theorem pair_bound (x y : Rat) (hx : x ≤ 1) (hy : y ≤ 1) : x+y ≤ 1+x*y := by
  have h := Rat.mul_nonneg (show 0 ≤ 1-x by grind) (show 0 ≤ 1-y by grind)
  grind

-- The envelope comparison is equivalent to positivity of this cubic in b.
def A (e : Rat) := 3*e^4+2*e^3+3*e^2
def B (e : Rat) := 2*e^4+3*e^3+3*e^2+2*e
def C (e : Rat) := e^4+1
def D (e : Rat) := e^3+e^2+e+1
def P (e b : Rat) := A e*b^3+B e*b^2-C e*b-D e

theorem envelope_identity (e b c : Rat) (h : c*((1+e)*b+1)=e*b^2) :
    ((1+e)*b+1)*(4*c*(e*b)-(1-e*b)^2-e^4*(4*c*b-(1-b)^2)) = (1-e)*P e b := by
  have h' : ((1+e)*b+1)*(4*c*(e*b)-(1-e*b)^2-e^4*(4*c*b-(1-b)^2))
      = 4*b*(e-e^4)*(c*((1+e)*b+1)) + ((1+e)*b+1)*(e^4*(1-b)^2-(1-e*b)^2) := by grind
  rw [h',h]
  unfold P A B C D
  grind

-- For p=14/15 and S=e+1/2, show 5((1+e)p*S+S^2)-27 e p^2>0.
-- The cleared quadratic has negative discriminant; its square completion is exact.
theorem lower_scale_identity (e : Rat) :
    300*(5*((1+e)*(14/15)*(e+1/2)+(e+1/2)^2)-27*e*(14/15)^2)
      = 2900*e^2-3456*e+1075 := by grind

theorem lower_scale_positive (e : Rat) : 0 < 5*((1+e)*(14/15)*(e+1/2)+(e+1/2)^2)-27*e*(14/15)^2 := by
  have h := lower_scale_identity e
  have hs : 0 ≤ (2900*e-1728)^2 := by
    by_cases he : 0 ≤ 2900*e-1728
    · have hp := Rat.mul_nonneg he he
      grind
    · have hp := Rat.mul_nonneg (show 0 ≤ 1728-2900*e by grind) (show 0 ≤ 1728-2900*e by grind)
      grind
  have hsq : 2900*(2900*e^2-3456*e+1075) = (2900*e-1728)^2+131516 := by grind
  grind

-- Polynomial after substituting b=p/S and clearing S^3. r=e-1/2 in [0,1/2].
def Lower (e : Rat) := A e*(14/15)^3+B e*(14/15)^2*(e+1/2)
  - C e*(14/15)*(e+1/2)^2-D e*(e+1/2)^3

theorem lower_expand (r : Rat) : Lower (r+1/2) =
    -(29/15)*r^6-(3371/450)*r^5-(40669/4500)*r^4-(54259/27000)*r^3
      +(11633/2250)*r^2+(28799/9000)*r+397/6750 := by
  unfold Lower A B C D
  grind

theorem lower_positive (r : Rat) (hr : 0 ≤ r) (hr' : r ≤ 1/2) : 0 < Lower (r+1/2) := by
  have hr2 := Rat.mul_nonneg hr hr
  have hr3 := Rat.mul_nonneg hr2 hr
  have hr4 := Rat.mul_nonneg hr3 hr
  have hr5 := Rat.mul_nonneg hr4 hr
  have h3 := Rat.mul_nonneg hr2 (show 0 ≤ 1/2-r by grind)
  have h4 := Rat.mul_nonneg hr3 (show 0 ≤ 1/2-r by grind)
  have h5 := Rat.mul_nonneg hr4 (show 0 ≤ 1/2-r by grind)
  have h6 := Rat.mul_nonneg hr5 (show 0 ≤ 1/2-r by grind)
  have hp3 : r^3 ≤ r^2/2 := by grind
  have hp4 : r^4 ≤ r^2/4 := by grind
  have hp5 : r^5 ≤ r^2/8 := by grind
  have hp6 : r^6 ≤ r^2/16 := by grind
  have he := lower_expand r
  have hlow : (11459/13500)*r^2+(28799/9000)*r+397/6750 ≤ Lower (r+1/2) := by grind
  grind

-- Monotonicity comparison, after scaling z=S*b. No division in the proof.
def Scaled (e z : Rat) := A e*z^3+B e*z^2*(e+1/2)-C e*z*(e+1/2)^2-D e*(e+1/2)^3

theorem compare_scaled (e z p : Rat) :
    p*Scaled e z-z*Scaled e p
      = A e*p*z*(z^2-p^2)+B e*p*z*(z-p)*(e+1/2)+D e*(z-p)*(e+1/2)^3 := by
  unfold Scaled
  grind

theorem scaled_identity (e b : Rat) : Scaled e ((e+1/2)*b)=(e+1/2)^3*P e b := by
  unfold Scaled P
  grind

-- The lower bound on b follows by monotonicity of the cleared ratio.
theorem lower_scale_gate (e z : Rat) (he : 0 < e) (hz : 0 < z)
    (h : 27*e*z^2 ≥ 5*((1+e)*z*(e+1/2)+(e+1/2)^2)) : 14/15 < z := by
  by_cases hn : (14/15 : Rat) < z
  · exact hn
  · have hz' : z ≤ 14/15 := by grind
    have h1 := Rat.mul_nonneg (show 0 ≤ 14/15-z by grind) (show 0 ≤ 27*e*z by
      have h := Rat.mul_nonneg (show 0 ≤ e by grind) (show 0 ≤ z by grind)
      grind)
    have h2 := lower_scale_positive e
    let k := 27*e*(14/15)-5*(1+e)*(e+1/2)
    have h3 : k*z ≥ 5*(e+1/2)^2 := by dsimp [k]; grind
    have h4 : k*(14/15) < 5*(e+1/2)^2 := by dsimp [k]; grind
    have hsq := Rat.mul_nonneg (show 0 ≤ e+1/2 by grind) (show 0 ≤ e+1/2 by grind)
    have hk : 0 ≤ k := by
      by_cases hh : 0 ≤ k
      · exact hh
      · have hm := Rat.mul_pos (show 0 < -k by grind) hz
        grind
    have h5 := Rat.mul_nonneg hk (show 0 ≤ 14/15-z by grind)
    grind

theorem envelope_positive (e b c : Rat) (he : 1/2 ≤ e) (he' : e < 1)
    (hb : 0 < b) (hc : 5/27 ≤ c) (h : c*((1+e)*b+1)=e*b^2) : 0 < P e b := by
  let S := e+1/2
  let z := S*b
  have hs : 0 < S := by dsimp [S]; grind
  have hz : 0 < z := by dsimp [z]; exact Rat.mul_pos hs hb
  have hp := Rat.mul_nonneg (show 0 ≤ 27*c-5 by grind) (show 0 ≤ (1+e)*b+1 by
    have hm := Rat.mul_nonneg (show 0 ≤ 1+e by grind) (show 0 ≤ b by grind)
    grind)
  have hcleared : 27*e*b^2 ≥ 5*((1+e)*b+1) := by grind
  have hs2 := Rat.mul_nonneg (show 0 ≤ S by grind) (show 0 ≤ S by grind)
  have hscaled := Rat.mul_nonneg hs2 (show 0 ≤ 27*e*b^2-5*((1+e)*b+1) by grind)
  have hscaled' : 27*e*z^2 ≥ 5*((1+e)*z*(e+1/2)+(e+1/2)^2) := by
    dsimp [z,S] at *
    grind
  have hzl := lower_scale_gate e z (show 0 < e by grind) hz hscaled'
  have hl := lower_positive (e-1/2) (by grind) (by grind : e-1/2 ≤ 1/2)
  have heq : e-1/2+1/2=e := by grind
  rw [heq] at hl
  have hL : 0 < Scaled e (14/15) := hl
  have ha2 := Rat.mul_nonneg (show 0 ≤ e by grind) (show 0 ≤ e by grind)
  have ha3 := Rat.mul_nonneg ha2 (show 0 ≤ e by grind)
  have ha4 := Rat.mul_nonneg ha3 (show 0 ≤ e by grind)
  have hA : 0 ≤ A e := by unfold A; grind
  have hB : 0 ≤ B e := by unfold B; grind
  have hD : 0 ≤ D e := by unfold D; grind
  have hz2 := Rat.mul_nonneg (show 0 ≤ z-14/15 by grind) (show 0 ≤ z+14/15 by grind)
  have hz2' : 0 ≤ z^2-(14/15)^2 := by grind
  have t1 := Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg hA (by grind : 0 ≤ (14/15 : Rat))) (show 0 ≤ z by grind)) hz2'
  have t2 := Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg hB (by grind : 0 ≤ (14/15 : Rat))) (show 0 ≤ z by grind)) (show 0 ≤ z-14/15 by grind)) (show 0 ≤ S by grind)
  have hs3 := Rat.mul_nonneg hs2 (show 0 ≤ S by grind)
  have t3 := Rat.mul_nonneg (Rat.mul_nonneg hD (show 0 ≤ z-14/15 by grind)) (show 0 ≤ S^3 by grind)
  have hi := compare_scaled e z (14/15)
  have hpos := Rat.mul_pos hz hL
  have hspos : 0 < Scaled e z := by dsimp [S] at t2 t3; grind
  have hI := scaled_identity e b
  change Scaled e z = S^3*P e b at hI
  by_cases hn : 0 < P e b
  · exact hn
  · have hp' := Rat.mul_nonneg (show 0 ≤ S^3 by grind) (show 0 ≤ -P e b by grind)
    grind

-- Division-free form of the strict sine-squared comparison.
theorem envelope_gate (e b c : Rat) (he : 1/2 ≤ e) (he' : e < 1)
    (hb : 0 < b) (hc : 5/27 ≤ c) (h : c*((1+e)*b+1)=e*b^2) :
    0 < 4*c*(e*b)-(1-e*b)^2-e^4*(4*c*b-(1-b)^2) := by
  have hP := envelope_positive e b c he he' hb hc h
  have hI := envelope_identity e b c h
  have hm := Rat.mul_pos (show 0 < 1-e by grind) hP
  have hh := Rat.mul_pos (show 0 < 1+e by grind) hb
  have hf : 0 < (1+e)*b+1 := by grind
  by_cases hn : 0 < 4*c*(e*b)-(1-e*b)^2-e^4*(4*c*b-(1-b)^2)
  · exact hn
  · have hbad := Rat.mul_nonneg (show 0 ≤ (1+e)*b+1 by grind)
      (show 0 ≤ -(4*c*(e*b)-(1-e*b)^2-e^4*(4*c*b-(1-b)^2)) by grind)
    grind

#print axioms threshold_identity
#print axioms threshold_positive
#print axioms below_threshold
#print axioms spectral_identity
#print axioms small_branch_gate
#print axioms pair_bound
#print axioms envelope_identity
#print axioms lower_scale_identity
#print axioms lower_scale_positive
#print axioms lower_expand
#print axioms lower_positive
#print axioms compare_scaled
#print axioms scaled_identity
#print axioms lower_scale_gate
#print axioms envelope_positive
#print axioms envelope_gate
end WeightedDelannoy34
