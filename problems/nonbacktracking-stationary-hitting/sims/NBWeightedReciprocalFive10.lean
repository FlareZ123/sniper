import Std
namespace NBWeightedReciprocalFive10
set_option maxHeartbeats 1500000

theorem pivot (r w j : Rat) (hr : 3/5 <= r) (hj : w*w/2 <= j) :
    5*r*w*w/9 + (1-5*r/3)*j <= (1/2-5*r/18)*w*w := by
  have h := Rat.mul_le_mul_of_nonneg_left hj (by grind : 0 <= 5*r/3-1)
  grind

theorem nonroot_excess (w f : Rat) (_hw : 0 <= w) (hw' : w <= 1) (hf : f <= w/2) :
    -5*w*w/18+10*f/9 <= 5/18 := by
  have h := Rat.mul_nonneg (by grind : 0 <= 1-w) (by grind : 0 <= 1-w)
  grind

theorem root_excess (w f : Rat) (hf : f <= w/2) :
    10*(f-w*w)/9 <= 5/72 := by
  have h' : (0 : Rat) <= (w-1/4)*(w-1/4) := by
    by_cases hw : 0 <= w-1/4
    · exact Rat.mul_nonneg hw hw
    · have hneg : 0 <= 1/4-w := by grind
      have hh := Rat.mul_nonneg hneg hneg
      grind
  grind

theorem root_excess5 (w f : Rat) (hf : f <= w/5) :
    10*(f-w*w)/9 <= 1/90 := by
  have h : (0 : Rat) <= (w-1/10)*(w-1/10) := by
    by_cases hw : 0 <= w-1/10
    · exact Rat.mul_nonneg hw hw
    · have hh := Rat.mul_nonneg (by grind : 0 <= 1/10-w) (by grind : 0 <= 1/10-w)
      grind
  grind

theorem floor (x y ell : Rat) (_hx : 0 <= x) (_hy : 0 <= y)
    (hx : x <= 1/4) (hy : y <= 1/4)
    (h : ell*(1-x*y)=x+y-2*x*y) (hd : 0 < 1-x*y) : ell <= 2/5 := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hx (by grind : 0 <= 1-8*y/5)
  have h2 : x+y-2*x*y <= (2/5)*(1-x*y) := by grind
  by_cases hn : ell <= 2/5
  · exact hn
  · have h3 := Rat.mul_pos (by grind : 0 < ell-2/5) hd
    grind

theorem slope5 (r ell : Rat) (hr : 3/5 <= r) (hr' : r <= 1) (he : ell <= 2/5) :
    (1/2-5*r/18)*(1+ell)+2*r/9 <= 3/5 := by
  have h := Rat.mul_le_mul_of_nonneg_left he (by grind : 0 <= 1/2-5*r/18)
  grind

theorem slope6 (r ell : Rat) (hr : 3/5 <= r) (hr' : r <= 1) (he : ell <= 2/5) :
    (1/2-5*r/18)*(1+ell)+5*r/27 <= 26/45 := by
  have h := Rat.mul_le_mul_of_nonneg_left he (by grind : 0 <= 1/2-5*r/18)
  grind

theorem ratio_moment (r : Rat) (hl : 1 <= r) (hu : r <= 4/3) :
    (r+1)*(r+1) <= (49/12)*r := by
  have h := Rat.mul_nonneg (by grind : 0 <= 4/3-r) (by grind : 0 <= r-3/4)
  grind

theorem branch_tangent (m v : Rat) (hm : 3 <= m) (hv : (2*m+2)*v=1+(43/103)*m) :
    (1+3*(43/103))/8-(1-43/103)*(m-3)/32 <= v := by
  have h : (0 : Rat) <= (m-3)*(m-3) := Rat.mul_nonneg (by grind) (by grind)
  by_cases hn : (1+3*(43/103))/8-(1-43/103)*(m-3)/32 <= v
  · exact hn
  · have h2 := Rat.mul_pos (by grind : 0 < (1+3*(43/103))/8-(1-43/103)*(m-3)/32-v) (by grind : 0 < 2*m+2)
    grind

theorem weighted_run4 (A I L B X S P N : Rat) (hL : B+2 <= L) (hX : 0 <= X) (hP : 0 <= P)
    (hS : S <= 2*(X+L+B-1)) (hN : N+1=L+B+X+S+P)
    (hA : (1-(1-43/103)/32)*L + ((1+3*(43/103))/8+(1-43/103)/32)*B
      +(4/5)*X+((1+2*(43/103))/6)*S+(2/5)*(1+43/103)*P+2*(1-43/103)/32 <= A+(43/103)*I) :
    (43/103)*(N-I)+140/103 <= A := by grind

theorem moment5 (q A S2 : Rat) (hm : S2 <= (49/48)*A) :
    (2/9)*(q-A)+(2/3)*S2-3/5-A <= (2/9)*q-3/5-(13/24)*A := by grind

theorem moment6 (q A S2 : Rat) (hm : S2 <= (49/48)*A) :
    (5/27)*(q-A)+(7/10)*S2-26/45-A <= (5/27)*q-26/45-(2033/4320)*A := by grind

theorem blend (G q A : Rat) (hq : 17 <= q)
    (h5 : G <= (2/9-16651/73260)*q + (5939/13932-13/24)*A -3/5-5939/13932+1+19147/73260+1/30+5/72)
    (h6 : G <= (5/27-16651/73260)*q+(5939/13932+2/9-2033/4320)*A-26/45-5939/13932-1/15+1+19147/73260+1/30+5/72) :
    G <= -137814221/10263286440 := by grind

#print axioms pivot
#print axioms nonroot_excess
#print axioms root_excess
#print axioms root_excess5
#print axioms floor
#print axioms slope5
#print axioms slope6
#print axioms ratio_moment
#print axioms branch_tangent
#print axioms weighted_run4
#print axioms moment5
#print axioms moment6
#print axioms blend
end NBWeightedReciprocalFive10
