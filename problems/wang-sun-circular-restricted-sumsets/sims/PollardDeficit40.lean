import Std
namespace PollardDeficit40

def penalty (r k w : Int) : Int := (r-k)*w + if w=0 then k else 0

-- Every coordinate pays either an absent-side incidence penalty, or its
-- actual non-full multiplicity deficit. This is the exact scalar cost.
theorem penalty_lower (r k w : Int) (hk : k≤r) (hw : 0≤w) :
    min k (r-k) ≤ penalty r k w := by
  by_cases hz : w=0
  · simp [penalty,hz]; exact Int.min_le_left _ _
  · have h1 : 1≤w := by omega
    have hmul := Int.mul_le_mul_of_nonneg_left h1 (show 0≤r-k by omega)
    have hb := Int.min_le_right k (r-k)
    simp [penalty,hz]
    omega

-- Integer-scaled dual bound, used for every non-full coordinate.
theorem dual (r k e w L R : Int) (hw : 0≤w)
    (hdual : R*e≤L*(r-k)) :
    R*e*w + min (L*(r-k)-R*e) (L*k) ≤ L*penalty r k w := by
  by_cases hz : w=0
  · simp [penalty,hz]; exact Int.min_le_right _ _
  · have h1 : 1≤w := by omega
    have ha := Int.mul_le_mul_of_nonneg_left h1
      (show 0≤L*(r-k)-R*e by omega)
    rw [Int.mul_one, Int.sub_mul] at ha
    have hb := Int.min_le_left (L*(r-k)-R*e) (L*k)
    simp only [penalty, hz, ite_false, Int.add_zero, ← Int.mul_assoc]
    omega

-- General upper bound uses e≤k and multiplier r-1.
theorem generic_dual (r k e w : Int) (hr : 1≤r) (hk : k<r)
    (he : e≤k) (hw : 0≤w) :
    e*w + min ((r-1)*k) (r*(r-1-k)) ≤ (r-1)*penalty r k w := by
  have h1 : 1≤r-k := by omega
  have h2 := Int.mul_le_mul_of_nonneg_left h1 (show 0≤r-1 by omega)
  simp only [Int.mul_one] at h2
  have h3 : e≤r-1 := by omega
  have h4 : e≤(r-1)*(r-k) := by simpa using Int.le_trans h3 h2
  have h5 := dual r k e w (r-1) 1 hw (by simpa using h4)
  simp only [Int.one_mul] at h5
  have h6 : r*(r-1-k) = (r-1)*(r-k)-k := by
    simp only [Int.mul_sub, Int.sub_mul]
    grind
  have h7 : min ((r-1)*k) (r*(r-1-k)) ≤ min ((r-1)*(r-k)-e) ((r-1)*k) := by
    rw [h6]
    simp only [Int.min_def]
    split <;> split <;> omega
  omega

-- The concave interpolation identity for the generic baseline.
-- Given b=a*j+rem, 0<=rem<a, min(a*k,b) is interpolated by two
-- truncated multiplicities. This avoids any assumption about exact spectra.
theorem interpolate (a b j rem k : Int) (ha : 0≤a) (hm : 0≤rem)
    (hm' : rem≤a) (hb : b=a*j+rem) :
    min (a*k) b = (a-rem)*min k j + rem*min k (j+1) := by
  by_cases hk : k≤j
  · have hk' : k≤j+1 := by omega
    have h := Int.mul_le_mul_of_nonneg_left hk ha
    have h2 : a*k≤b := by omega
    rw [Int.min_def, ite_eq_left h2, Int.min_def, ite_eq_left hk, Int.min_def, ite_eq_left hk']
    simp only [Int.sub_mul]
    omega
  · have hk' : j+1≤k := by omega
    have h := Int.mul_le_mul_of_nonneg_left hk' ha
    rw [Int.mul_add, Int.mul_one] at h
    have h2 : b≤a*k := by omega
    have h3 : min (a*k) b=b := by
      simp only [Int.min_def]; split <;> omega
    have h4 : min k j=j := by simp [Int.min_def,hk]
    have h5 : min k (j+1)=j+1 := by
      simp only [Int.min_def]; split <;> omega
    rw [h3,h4,h5,hb]
    simp only [Int.sub_mul, Int.mul_add, Int.mul_one]
    omega

-- Exact identity for r even or odd, to turn the lower bound on penalty
-- into two Pollard truncated-sum lower bounds.
theorem even_penalty (u k : Int) :
    min k (2*u-k) = 2*min k u-k := by
  simp only [Int.min_def]; split <;> split <;> omega

theorem odd_penalty (u k : Int) :
    min k (2*u+1-k) = min k u+min k (u+1)-k := by
  simp only [Int.min_def]; split <;> split <;> split <;> omega

-- For a fixed fiber upper capacity, slack 1,2,3 cannot repair a
-- slack-zero capacity failure. The first possible later point is 4.
theorem small_slack (z cap ell : Int) (h0 : cap<z) (he : 0≤ell) (he' : ell≤3) :
    cap+ell/2 < z+ell := by omega

-- The affine form of each off-degree lower bound can replace the nested
-- truncated term: for f below t-2 it is dominated by the degree bound.
theorem affine_offdegree (m r M t f : Int) (hm : 0≤m-r)
    (hcap : M-1≤m-r) (hM : 1≤M) :
    max 0 (max ((t-f)*(m-r)) (m-r-max 0 (f+2-t)*(M-1))) =
    max 0 (max ((t-f)*(m-r)) (m-r-(f+2-t)*(M-1))) := by
  by_cases h : 0≤f+2-t
  · have hh : max 0 (f+2-t)=f+2-t := by simp only [Int.max_def]; split <;> omega
    rw [hh]
  · have hf : 0≤t-f-2 := by omega
    have hmul := Int.mul_le_mul_of_nonneg_left hcap hf
    have hn : (t-f)*(m-r) ≥ m-r-(f+2-t)*(M-1) := by
      simp only [Int.sub_mul, Int.add_mul, Int.mul_sub] at *
      grind
    have hn' : (t-f)*(m-r) ≥ m-r := by
      have hh := Int.mul_le_mul_of_nonneg_right (show 1≤t-f by omega) hm
      simpa using hh
    have hz : max 0 (f+2-t)=0 := by simp [Int.max_def];omega
    rw [hz,Int.zero_mul,Int.sub_zero]
    simp only [Int.max_def]
    repeat' split <;> omega

#print axioms penalty_lower
#print axioms dual
#print axioms generic_dual
#print axioms interpolate
#print axioms even_penalty
#print axioms odd_penalty
#print axioms small_slack
#print axioms affine_offdegree
end PollardDeficit40
