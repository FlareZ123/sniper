import Std
namespace SchattenCentral9

def slack (M a s : Int) : Int := (M-1)*a-s
def chamber (M a s : Int) : Int := M*a*s-a*a-s*s
def excess (a s u v : Int) : Int := a*u-s*v

-- The Cauchy-Schwarz incidence-dimension lower bound at the largest
-- allowable total rank defect, multiplied by (M+1)*a^2*s^2.
def scaledGap (M a s u v : Int) : Int :=
  let m := M+1
  let d := excess a s u v
  m*m*a*a*s*s*u*(a-v)-m*a*s*s*(u+a-v)*d+s*s*d*d
     -m*a*a*s*s*(u*(s-u)+v*(a-v)+u*(a-v))

theorem gap_identity (M a s u v : Int) :
    scaledGap M a s u v =
      (M+1)*a*(s-u)*(excess a s u v*slack M a s*s+s*v*chamber M a s)
      + excess a s u v*(excess a s u v*((M+1)*slack M a s*s+s*s)
          +(M+1)*s*v*chamber M a s) := by
  simp only [scaledGap, excess, slack, chamber]
  grind

theorem strict_gap (M a s u v : Int)
    (hM : 3 <= M) (ha : 0 < a) (hs : 0 < s)
    (hu : 0 < u) (hus : u <= s) (hv : 0 <= v) (hva : v <= a)
    (hslack : 0 <= slack M a s) (hcentral : 0 < chamber M a s)
    (hdefect : 0 <= excess a s u v) (hproper : u < s ∨ v < a) :
    0 < scaledGap M a s u v := by
  have hm : 0 < M+1 := by omega
  have hma : 0 < (M+1)*a := Int.mul_pos hm ha
  have hss : 0 < s*s := Int.mul_pos hs hs
  have hsv : 0 <= s*v := Int.mul_nonneg (by omega) hv
  have hI : 0 <= excess a s u v*slack M a s*s :=
    Int.mul_nonneg (Int.mul_nonneg hdefect hslack) (by omega)
  have hII : 0 <= s*v*chamber M a s := Int.mul_nonneg hsv (by omega)
  have hIII : 0 <= (M+1)*slack M a s*s :=
    Int.mul_nonneg (Int.mul_nonneg (by omega) hslack) (by omega)
  have hIV : 0 <= (M+1)*s*v*chamber M a s :=
    Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg (by omega) (by omega)) hv) (by omega)
  have hfirst : 0 <= (M+1)*a*(s-u)*(excess a s u v*slack M a s*s+s*v*chamber M a s) :=
    Int.mul_nonneg (Int.mul_nonneg (by omega) (by omega)) (by omega)
  have hsecondInner : 0 <= excess a s u v*((M+1)*slack M a s*s+s*s) :=
    Int.mul_nonneg hdefect (by omega)
  have hsecond : 0 <= excess a s u v*(excess a s u v*((M+1)*slack M a s*s+s*s)+(M+1)*s*v*chamber M a s) :=
    Int.mul_nonneg hdefect (by omega)
  rw [gap_identity]
  by_cases hd : 0 < excess a s u v
  · have hin : 0 < excess a s u v*((M+1)*slack M a s*s+s*s) := Int.mul_pos hd (by omega)
    have hpos : 0 < excess a s u v*(excess a s u v*((M+1)*slack M a s*s+s*s)+(M+1)*s*v*chamber M a s) := Int.mul_pos hd (by omega)
    omega
  · have heq : excess a s u v = 0 := by omega
    have hau : 0 < a*u := Int.mul_pos ha hu
    have hz : a*u = s*v := by simp [excess] at heq; omega
    have hsvp : 0 < s*v := by omega
    have huc : u < s := by
      by_cases hc : u < s
      · exact hc
      · have he : u=s := by omega
        have hvlt : v<a := by omega
        have hbad : 0 < s*(a-v) := Int.mul_pos hs (by omega)
        rw [he] at hz
        grind
    have hfac : 0 < (M+1)*a*(s-u) := Int.mul_pos hma (by omega)
    have hp : 0 < s*v*chamber M a s := Int.mul_pos hsvp hcentral
    have hp' : 0 < (M+1)*a*(s-u)*(excess a s u v*slack M a s*s+s*v*chamber M a s) := Int.mul_pos hfac (by omega)
    omega

-- Increasing the allowed total rank defect from d to d0 can only lower
-- the Cauchy-Schwarz incidence bound. All denominators have been cleared.
theorem monotone_defect (m u z d d0 : Int)
    (hm : 3 <= m) (hu : 0 < u) (hz : 0 <= z)
    (_hd : 0 <= d) (hdd : d <= d0) (hdu : d0 <= u) :
    m*m*u*z-m*(u+z)*d+d*d >= m*m*u*z-m*(u+z)*d0+d0*d0 := by
  have h1 : 0 <= m*z := Int.mul_nonneg (by omega) hz
  have h2 : 0 <= (m-2)*u := Int.mul_nonneg (by omega) (by omega)
  have h3 : 0 <= m*(u+z)-d-d0 := by grind
  have h4 : 0 <= (d0-d)*(m*(u+z)-d-d0) := Int.mul_nonneg (by omega) h3
  grind

-- Basic exact arithmetic: the extra summand moves every noninteger
-- near-saturation pair into the central chamber. Here 0 < s < a and
-- M >= 2 is the previous value of m-1.
theorem extra_summand_central (M a s : Int)
    (hM : 2 <= M) (ha : 0 < a) (hs : 0 < s) (hsa : s < a) :
    0 < chamber (M+1) a (s+a) ∧ 0 <= slack (M+1) a (s+a) := by
  have h1 : 0 < a*(a-s) := Int.mul_pos ha (by omega)
  have h2 : 0 < s*a := Int.mul_pos hs ha
  have h3 : 0 <= (M-2)*a*(s+a) := Int.mul_nonneg (Int.mul_nonneg (by omega) (by omega)) (by omega)
  have h4 : 0 < s*(a-s) := Int.mul_pos hs (by omega)
  have h5 : 0 <= (M-2)*a := Int.mul_nonneg (by omega) (by omega)
  simp only [chamber, slack]
  grind

#print axioms gap_identity
#print axioms strict_gap
#print axioms monotone_defect
#print axioms extra_summand_central
end SchattenCentral9
