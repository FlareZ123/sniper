import Std
set_option warningAsError true
set_option maxHeartbeats 2000000

namespace PentagonProduct30

def cubic (d s r : Rat) : Rat := 1+s-(4-d*(1+s))*r+3*r*r-d*r*r*r

def slope (d s r : Rat) : Rat := -4+d*(1+s)+6*r-3*d*r*r

-- The cubic determines the asymmetry factor without any division.
theorem factor (d s r : Rat) (h : cubic d s r = 0) :
    ((1-r)*(1-r)+s)*(1+d*r)=2*r*(1-r)*(1-d*r) := by
  unfold cubic at h
  grind

-- The exact height product simplifies to a rational function of the root.
theorem product (d s r p : Rat) (hc : cubic d s r=0)
    (hp : p*(1-d*r)*(1-d*r)=d*d*d*r*((1-r)*(1-r)+s))
    (hn : 1-d*r ≠ 0) :
    p*(1-d*d*r*r)=2*d*d*d*r*r*(1-r) := by
  have h := factor d s r hc
  have h1 := congrArg (fun x : Rat => x*(1+d*r)) hp
  have h2 := congrArg (fun x : Rat => d*d*d*r*x) h
  have h3 : (1-d*r)*(p*(1-d*d*r*r)-2*d*d*d*r*r*(1-r))=0 := by grind
  have h4 : p*(1-d*d*r*r)-2*d*d*d*r*r*(1-r)=0 := (Rat.mul_eq_zero.mp h3).resolve_left hn
  grind

-- The stable cubic root cannot lie above a negative test value.
theorem tangent_remainder (d s r R : Rat) :
    cubic d s R - cubic d s r - (R-r)*slope d s r =
      (R-r)*(R-r)*(3-d*(R+2*r)) := by
  unfold cubic slope
  grind

theorem stable_cap (d s r R : Rat) (_hd0 : 0<=d) (hd1 : d<=1)
    (hr0 : 0<=r) (hr1 : r<=1) (hR0 : 0<=R) (_hR1 : R<=1)
    (hc : cubic d s r=0) (hs : slope d s r<0) (ht : cubic d s R<0) : r<R := by
  by_cases h : r<R
  · exact h
  ·
    have hh : R<=r := by grind
    have hsum : 0<=R+2*r := by grind
    have hmul := Rat.mul_le_mul_of_nonneg_right hd1 hsum
    have hpos : 0<=3-d*(R+2*r) := by grind
    have hsq := Rat.mul_nonneg (show 0<=r-R by grind) (show 0<=r-R by grind)
    have hrem := Rat.mul_nonneg (show 0<=(R-r)*(R-r) by grind) hpos
    have htang := Rat.mul_nonneg (show 0<=r-R by grind) (show 0<=-slope d s r by grind)
    have he := tangent_remainder d s r R
    grind

-- r^2(1-r) is increasing on [0,2/3], by a finite factorization.
theorem monotone (r R : Rat) (hr : 0<=r) (h : r<=R) (hR : 3*R<=2) :
    r*r*(1-r)<=R*R*(1-R) := by
  have h1 := Rat.mul_nonneg (show 0<=R-r by grind) (show 0<=R+2*r by grind)
  have h2 := Rat.mul_nonneg (show 0<=2-3*R by grind) (show 0<=R+r by grind)
  have h3 : 0<=R+r-R*R-R*r-r*r := by grind
  have h4 := Rat.mul_nonneg (show 0<=R-r by grind) h3
  grind

theorem product_cap (d r R p : Rat) (hd : 0<=d) (hr : 0<=r)
    (h : r<=R) (hR : 3*R<=2) (hp : 0<=p)
    (he : p*(1-d*d*r*r)=2*d*d*d*r*r*(1-r)) :
    p*(1-d*d*R*R)<=2*d*d*d*R*R*(1-R) := by
  have hm := monotone r R hr h hR
  have h1 := Rat.mul_nonneg (show 0<=R-r by grind) (show 0<=R+r by grind)
  have h2 := Rat.mul_nonneg hd hd
  have h3 := Rat.mul_nonneg h2 hp
  have h4 := Rat.mul_nonneg h3 (show 0<=R*R-r*r by grind)
  have h5 := Rat.mul_nonneg h2 hd
  have h6 := Rat.mul_le_mul_of_nonneg_left hm (show 0<=2*d*d*d by grind)
  grind

#print axioms factor
#print axioms product
#print axioms tangent_remainder
#print axioms stable_cap
#print axioms monotone
#print axioms product_cap
end PentagonProduct30
