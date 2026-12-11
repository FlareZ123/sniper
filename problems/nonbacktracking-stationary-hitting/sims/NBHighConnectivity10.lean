import Std
namespace NBHighConnectivity10
set_option maxHeartbeats 1500000

-- The graph and weighted two-forest identity are analytic dependencies.
theorem pivot_lower (r w j : Rat) (hr : r <= 3/4) (hj : j <= w*w) :
    (4*r/9)*(w*w) + (8*r/45)*w + (1-4*r/3)*j <=
      (1-8*r/9)*w*w+(8*r/45)*w := by
  have h := Rat.mul_le_mul_of_nonneg_left hj (by grind : 0 <= 1-4*r/3)
  grind

theorem pivot_upper (r w j : Rat) (hr : 3/4 <= r) (hj : w*w/2 <= j) :
    (4*r/9)*(w*w) + (8*r/45)*w + (1-4*r/3)*j <=
      (1/2-2*r/9)*w*w+(8*r/45)*w := by
  have h := Rat.mul_le_mul_of_nonneg_left hj (by grind : 0 <= 4*r/3-1)
  grind

theorem slope_lower (r ell : Rat) (hr : 3/5 <= r) (hr' : r <= 3/4) (he : ell <= 2/5) :
    (1-8*r/9)*(1+ell)+8*r/45 <= 19/25 := by
  have h := Rat.mul_le_mul_of_nonneg_left he (by grind : 0 <= 1-8*r/9)
  grind

theorem slope_upper (r ell : Rat) (hr : 3/4 <= r) (hr' : r <= 1) (he : ell <= 2/5) :
    (1/2-2*r/9)*(1+ell)+8*r/45 <= 19/25 := by
  have h := Rat.mul_le_mul_of_nonneg_left he (by grind : 0 <= 1/2-2*r/9)
  grind

theorem shorted_floor (x y ell : Rat) (_hx : 0 <= x) (_hy : 0 <= y)
    (hx' : x <= 1/4) (hy' : y <= 1/4)
    (h : ell*(1-x*y)=x+y-2*x*y) (hd : 0 < 1-x*y) : ell <= 2/5 := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hx' (by grind : 0 <= 1-8*y/5)
  have h2 : x+y-2*x*y <= (2/5)*(1-x*y) := by grind
  by_cases hn : ell <= 2/5
  · exact hn
  · have h3 := Rat.mul_pos (by grind : 0 < ell-2/5) hd
    grind

theorem ratio_bound (r : Rat) (hl : 1 <= r) (hu : r <= 4/3) :
    (r+1)*(r+1) <= (49/12)*r := by
  have h := Rat.mul_nonneg (by grind : 0 <= 4/3-r) (by grind : 0 <= r-3/4)
  grind

theorem finite_ratio_bound (r : Rat) (hl : 1 <= r) (hu : r <= 31/27) :
    (r+1)*(r+1) <= (3364/837)*r := by
  have h := Rat.mul_nonneg (by grind : 0 <= 31/27-r) (by grind : 0 <= r-27/31)
  grind

-- Scale 1350 times 25 D^2 B^2/z^2. A is the branch numerator at scale 90.
theorem clearing (z w X Y D B L a b x y ell loss A : Rat)
    (ha : 5*a=z) (hb : 5*b=z*w) (hx : 5*D*x=z*X) (hy : 5*D*y=z*Y)
    (he : B*ell=z*L) (hd : 5*D*B*loss=z*z*X*Y*(10*D-z*(X+Y))) :
    25*D*D*B*B*((1316+27*z*(1+w))*(x*x+y*y) - 15*A*ell*ell
      - 6*(131+8*z*(1+w))*loss + 240*(a*y+b*x)) =
    z*z*((1316+27*z*(1+w))*(X*X+Y*Y)*B*B-375*A*D*D*L*L
      -30*(131+8*z*(1+w))*X*Y*(10*D-z*(X+Y))*D*B+240*(Y+w*X)*D*B*B) := by
  calc
    _ = (1316+27*z*(1+w))*B*B*((5*D*x)*(5*D*x)+(5*D*y)*(5*D*y))
        -375*A*D*D*(B*ell)*(B*ell)-30*(131+8*z*(1+w))*D*B*(5*D*B*loss)
        +240*D*B*B*((5*a)*(5*D*y)+(5*b)*(5*D*x)) := by
          clear ha hb hx hy he hd
          grind
    _ = _ := by
      rw [hx,hy,he,hd,ha,hb]
      clear ha hb hx hy he hd
      grind

theorem moment_cancellation (q k M0 am0 S2 A D0 : Rat)
    (hM : M0 <= k/5) (ham : am0 <= M0/5) (h2 : S2 <= (49/48)*A) :
    1-A+(8/45)*(q-M0-A+am0)+(137/135)*S2+(19/25)*(M0-1)-D0/10 <=
      (8/45)*q+(139/1125)*k+6/25-(919/6480)*A-D0/10 := by grind

theorem q_ge_ten (q : Rat) (hq : 10 <= q) :
    0 < (16651/73260)*q-(19147/73260)-((8/45)*q+139/1125+6/25-919/6480) := by grind

theorem k_two (q : Rat) (hq : 9 <= q) :
    0 < (16651/73260)*q-((8/45)*q+2*139/1125+6/25-919/6480) := by grind

theorem k_ge_three (q k : Rat) (hq : 9 <= q) (hk : 3 <= k) :
    0 < (16651/73260)*q+(19147/73260)*(k-2)-((8/45)*q+(139/1125)*k+6/25) := by grind

theorem root_all (q k : Rat) (hq : 9 <= q) (hk : 0 <= k) :
    0 < (16651/73260)*q+(19147/73260)*(k-2)-((8/45)*q+(139/1125)*k+6/25-4/5) := by grind

theorem small_reserve (a : Rat) (ha : 1/8 <= a) (ha' : a <= 1/5) :
    (17866/112995)*a+(1/10)*(1/5-a)*a >= 1497077/72316800 := by
  have h := Rat.mul_nonneg (by grind : 0 <= a-1/8) (by grind : 0 <= 17866/112995+(1/10)*(1/5-a-1/8))
  grind

theorem small_corner :
    (16651/73260 : Rat)*9-19147/73260-
      ((8/45)*9+139/1125+6/25-8*(1497077/72316800)-(919/6480)/9) =
        18727691/9197793000 := by grind

#print axioms pivot_lower
#print axioms pivot_upper
#print axioms slope_lower
#print axioms slope_upper
#print axioms shorted_floor
#print axioms ratio_bound
#print axioms finite_ratio_bound
#print axioms clearing
#print axioms moment_cancellation
#print axioms q_ge_ten
#print axioms k_two
#print axioms k_ge_three
#print axioms root_all
#print axioms small_reserve
#print axioms small_corner
end NBHighConnectivity10
