import Std

namespace ThirdBandPrimitive131

-- All coefficient inequalities are in denominator-cleared integer form.
theorem free_large_coeff (h : Int) (hh : 25 <= h) :
    h*h - 9*h + 26 + 3*(h-5) >= 5*(3*(h-5)+6) := by
  have hz : 0 <= (h-25)*(h-1) := Int.mul_nonneg (by omega) (by omega)
  -- The displayed difference is (h-25)*(h-1)+5*h+31.
  have he : (h-25)*(h-1) = h*h-26*h+25 := by
    simp only [Int.sub_mul, Int.mul_sub]; omega
  omega

theorem mixed_large_coeff (h : Int) (hh : 21 <= h) :
    h*h - 6*h + 9 >= 5*(3*(h-5)+8) := by
  have hz : 0 <= h*(h-21) := Int.mul_nonneg (by omega) (by omega)
  have he : h*(h-21) = h*h-21*h := by simp [Int.mul_sub, Int.mul_comm]
  omega

theorem small_r_free (p d r a : Int) (hp : 5 <= p) (hd : 8 <= d)
    (hr : 0 <= r) (ha : 5*(d+1) <= a)
    (hm : 5*a*r <= 5*d*(p-2)+4*p+5) : 5*r < p := by
  by_cases hn : 5*r < p
  · exact hn
  · exfalso
    have h1 : d*p <= 5*(d*r) := calc
      d*p <= d*(5*r) := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
      _ = 5*(d*r) := by ac_rfl
    have h2 : 5*(d*r)+5*r <= a*r := calc
      5*(d*r)+5*r = (5*(d+1))*r := by simp [Int.mul_add, Int.add_mul, Int.mul_assoc]
      _ <= a*r := Int.mul_le_mul_of_nonneg_right ha hr
    have h3 : 5*(a*r) <= 5*(d*p)-10*d+4*p+5 := by
      have e : 5*d*(p-2)=5*(d*p)-10*d := by simp [Int.mul_sub, Int.mul_assoc]; omega
      rw [e, Int.mul_assoc] at hm
      exact hm
    omega

theorem small_r_mixed (p d r a : Int) (hp : 5 <= p) (hd : 8 <= d)
    (hr : 0 <= r) (ha : 5*(3*d+4) <= 3*a)
    (hm : 3*a*r <= 3*d*(p-2)+4*p+3) : 5*r < p := by
  by_cases hn : 5*r < p
  · exact hn
  · exfalso
    have h1 : d*p <= 5*(d*r) := calc
      d*p <= d*(5*r) := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
      _ = 5*(d*r) := by ac_rfl
    have h2 : 15*(d*r)+20*r <= 3*(a*r) := calc
      15*(d*r)+20*r = (5*(3*d+4))*r := by simp [Int.mul_add, Int.add_mul, Int.mul_assoc]; omega
      _ <= (3*a)*r := Int.mul_le_mul_of_nonneg_right ha hr
      _ = 3*(a*r) := Int.mul_assoc ..
    have h3 : 3*(a*r) <= 3*(d*p)-6*d+4*p+3 := by
      have e : 3*d*(p-2)=3*(d*p)-6*d := by simp [Int.mul_sub, Int.mul_assoc]; omega
      rw [e, Int.mul_assoc] at hm
      exact hm
    omega

theorem midpoint_gap (p r : Int) (hp : 5 <= p) (hr : 5*r < p) :
    (3*p+3*r+3) < 8*(p-1-r) := by omega

theorem resonance_large_D (p : Int) (hp : 17 <= p) :
    13*(p-2) > 8*p-2+52 := by omega

theorem mixed_top_low (p c : Int) (hp : 5 <= p) (hc : 4 <= c) :
    3*c*(p-1)+p+1 > 4*p+3 := by
  have h : 0 <= (c-4)*(p-1) := Int.mul_nonneg (by omega) (by omega)
  have e : (c-4)*(p-1)=c*(p-1)-4*(p-1) := by simp [Int.sub_mul]
  simpa only [Int.mul_assoc] using (show 3*(c*(p-1))+p+1 > 4*p+3 by omega)

theorem mixed_top_high (p c delta : Int) (hp : 5 <= p) (hc : 4 <= c) (hd : delta<=1) :
    3*c*(p-2)+p+1-3*delta > 4*p+3 := by
  have h : 0 <= (c-4)*(p-2) := Int.mul_nonneg (by omega) (by omega)
  have e : (c-4)*(p-2)=c*(p-2)-4*(p-2) := by simp [Int.sub_mul]
  simpa only [Int.mul_assoc] using (show 3*(c*(p-2))+p+1-3*delta > 4*p+3 by omega)

theorem mass_rearrange (D c d p r X eS VT delta z : Int)
    (h1 : D*X=3*p+r+eS-D*VT)
    (h2 : 3*X=3*c*r-3*d*(p-2-r)+r+1-3*delta+3*z) :
    (D*(3*(c+d)+1)-3)*r = (9+3*D*d)*p +
      3*eS-3*D*VT-D*(6*d+1-3*delta+3*z) := by
  have h3 := congrArg (fun x : Int => 3*x) h1
  have h4 := congrArg (fun x : Int => D*x) h2
  simp only [Int.mul_add, Int.mul_sub, Int.add_mul, Int.sub_mul, Int.mul_assoc, Int.mul_comm, Int.mul_left_comm, Int.mul_one] at h3 h4 ⊢
  change _ at h4
  simp (config := {decide := true}) only [show (2:Int)*3=6 by decide] at h4
  omega

#print axioms free_large_coeff
#print axioms mixed_large_coeff
#print axioms small_r_free
#print axioms small_r_mixed
#print axioms midpoint_gap
#print axioms resonance_large_D
#print axioms mixed_top_low
#print axioms mixed_top_high
#print axioms mass_rearrange
end ThirdBandPrimitive131
