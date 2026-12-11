import Std
namespace NBFourEC10
set_option maxHeartbeats 1500000

theorem pivot (r w j : Rat) (hr : 1/2 <= r) (hj : w*w/2 <= j) :
    2*r*w*w/3 + (1-2*r)*j <= (1/2-r/3)*w*w := by
  have h := Rat.mul_le_mul_of_nonneg_left hj (by grind : 0 <= 2*r-1)
  grind

theorem nonroot_excess (w f : Rat) (hw : w <= 1) (hf : f <= w/2) :
    -w*w/3+4*f/3 <= 1/3 := by
  have h := Rat.mul_nonneg (by grind : 0 <= 1-w) (by grind : 0 <= 1-w)
  grind

theorem root_excess (w f : Rat) (hf : f <= w/4) :
    4*(f-w*w)/3 <= 1/48 := by
  have h : (0 : Rat) <= (w-1/8)*(w-1/8) := by
    by_cases hw : 0 <= w-1/8
    · exact Rat.mul_nonneg hw hw
    · have hh := Rat.mul_nonneg (by grind : 0 <= 1/8-w) (by grind : 0 <= 1/8-w)
      grind
  grind

theorem share_lower (a : Rat) (ha : 0 <= a) (ha' : a <= 1/4) :
    (8/11)*(1-5*a/4) <= 3/4-a := by grind

theorem floor (x y ell : Rat) (_hx : 0 <= x) (_hy : 0 <= y)
    (hx : x <= 1/3) (hy : y <= 1/3)
    (h : ell*(1-x*y)=x+y-2*x*y) (hd : 0 < 1-x*y) : ell <= 1/2 := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hx (by grind : 0 <= 1-3*y/2)
  have h2 : x+y-2*x*y <= (1-x*y)/2 := by grind
  by_cases hn : ell <= 1/2
  · exact hn
  · have h3 := Rat.mul_pos (by grind : 0 < ell-1/2) hd
    grind

theorem chord_slope (r ell U beta : Rat) (hr : 1/2 <= r) (hr' : r <= 1)
    (he : ell <= 1/2) (hb : beta <= (U+1/2)/3) :
    (1/2-r/3)*(U+ell)+beta*r <= (U+1/2)/3+beta/2 := by
  have h1 := Rat.mul_le_mul_of_nonneg_left he (by grind : 0 <= 1/2-r/3)
  have h2 := Rat.mul_nonneg (by grind : 0 <= r-1/2) (by grind : 0 <= (U+1/2)/3-beta)
  grind

theorem ratio_moment (r : Rat) (hl : 1 <= r) (hu : r <= 3/2) :
    (r+1)*(r+1) <= (25/6)*r := by
  have h := Rat.mul_nonneg (by grind : 0 <= 3/2-r) (by grind : 0 <= r-2/3)
  grind

theorem tangent4 (m v : Rat) (hm : 1 <= m) (hv : (2*m+2)*v=1+m/4) :
    1/4-(m-2)/24 <= v := by
  have hh : 0 <= (m-2)*(m-2) := by
    by_cases h : 0 <= m-2
    · exact Rat.mul_nonneg h h
    · have h := Rat.mul_nonneg (by grind : 0 <= 2-m) (by grind : 0 <= 2-m)
      grind
  by_cases h : 1/4-(m-2)/24 <= v
  · exact h
  · have h2 := Rat.mul_pos (by grind : 0 < 1/4-(m-2)/24-v) (by grind : 0 < 2*m+2)
    grind

theorem tangent5 (m v : Rat) (hm : 1 <= m) (hv : (3*m+2)*v=1+m/6) :
    1/6-(m-2)/24 <= v := by
  have hh : 0 <= (m-2)*(m-2) := by
    by_cases h : 0 <= m-2
    · exact Rat.mul_nonneg h h
    · have h := Rat.mul_nonneg (by grind : 0 <= 2-m) (by grind : 0 <= 2-m)
      grind
  by_cases h : 1/6-(m-2)/24 <= v
  · exact h
  · have h2 := Rat.mul_pos (by grind : 0 < 1/6-(m-2)/24-v) (by grind : 0 < 3*m+2)
    grind

theorem tangent6 (m v : Rat) (hm : 1 <= m) (hv : (4*m+2)*v=1+m/8) :
    1/8-(3/80)*(m-2) <= v := by
  have hh : 0 <= (m-2)*(m-2) := by
    by_cases h : 0 <= m-2
    · exact Rat.mul_nonneg h h
    · have h := Rat.mul_nonneg (by grind : 0 <= 2-m) (by grind : 0 <= 2-m)
      grind
  by_cases h : 1/8-(3/80)*(m-2) <= v
  · exact h
  · have h2 := Rat.mul_pos (by grind : 0 < 1/8-(3/80)*(m-2)-v) (by grind : 0 < 4*m+2)
    grind

theorem blend (G q A : Rat) (hq : 55 <= q)
    (h6 : G <= (-371/73260)*q-(77/1440)*A+165721/293040)
    (h7 : G <= (-18877/512820)*q+(5417/20160)*A+24187/45584) :
    G <= -147403/17146800 := by grind

#print axioms pivot
#print axioms nonroot_excess
#print axioms root_excess
#print axioms share_lower
#print axioms floor
#print axioms chord_slope
#print axioms ratio_moment
#print axioms tangent4
#print axioms tangent5
#print axioms tangent6
#print axioms blend
end NBFourEC10
