import Std

namespace SecondOrder47

-- All numbers are exact rationals. This checks finite algebra and constants,
-- not the real analytic estimates that supply the hypotheses.

def Econst : Rat := 1813/708588

theorem derivative_constants :
    (1/6 : Rat) * (5/3 + (51/100)*(2+(3/4)*(5/3))) = 3989/7200 ∧
    (1/6 : Rat) * (2*(2+(3/4)*(5/3))+(51/100)*(3+(3/2)*2+(9/16)*(5/3))) = 16061/9600 ∧
    (2 : Rat)*(3989/7200)+(51/100)*(16061/9600)+2000000/117649 < 20 ∧
    (6 : Rat)*(2/(49/100)^3+(11/2)/(49/100)^2+(185/16)/(49/100)) < 400 := by
  grind

theorem original_root_constants :
    (1/32 : Rat)*(2/9+7/(12*8)) = 85/9216 ∧
    (1/729 : Rat)*(1/2+1/8+400/(12*64)) = 55/34992 ∧
    (10 : Rat)/(12*81*64) = 5/31104 ∧
    (1 : Rat)/(12*64) = 1/768 ∧
    (85/9216 : Rat)+55/34992+5/31104+1/768 = 27451/2239488 ∧
    (27451/2239488 : Rat) < 1/64 := by grind

theorem original_inverse_constants :
    (91/72 : Rat)/(63/5) > 1/10 ∧
    (1/81 : Rat)+7/108 < 2/25 ∧
    (4 : Rat)*(1/10)^2*5-4/25 > 0 ∧
    (100 : Rat)/32^2 = 25/256 ∧
    (20 : Rat)/64 = 5/16 ∧
    (4 : Rat)*(1/9)^2*100/32 = 25/162 ∧
    (25/256 : Rat)+5/16+25/1296 < 1/2 ∧
    (1/81 : Rat)+(1/1000)^2 < 1 ∧
    (2 : Rat)+1/36 < 3 := by grind

theorem sharpened_constants :
    (40/9 : Rat)+3989/14400 < 24/5 ∧
    (5/36 : Rat)+3989/14400 < 40/9 ∧
    Econst = (1/729)*(1/2+1/9+100/243)+10/(12*81*81)+1/(12*81) ∧
    (1/81 : Rat)+2/(5*9*9)+Econst/10 < 1/57 ∧
    (1/57 : Rat)*(2/9+2/45)+Econst < 1/128 ∧
    (100 : Rat)/57^2+20/128+400/(81*57*9) < 1/5 := by
  unfold Econst
  grind

theorem log_cutoff : 11^9 < (10000 : Nat)*4^9 ∧ 3^8 < (10000 : Nat) ∧
    2^11 < (3 : Nat)^7 ∧ 3^4 < (90 : Nat) ∧ 3^6 < (1000 : Nat) := by decide

def Q (l c k x : Rat) : Rat := (l-c)*x*x-k*x

theorem quadratic_difference (l c k x y : Rat) :
    Q l c k x-Q l c k y = (x-y)*((l-c)*(x+y)-k) := by
  unfold Q
  grind

-- Denominator-cleared inverse identity, where R is the second-order
-- residual and L is the supplied value of log(w/d).
theorem inverse_identity (u w d h s R L : Rat)
    (hw : w = d+h) (hs : s*u = u*u*h-R) :
    u*u*w*w-u*u*d*d-2*s*u*w+4*d*d*u*L*w =
      -u*u*h*h+2*R*w+4*d*d*u*L*w := by grind

-- Derive the normalized leading bound from the actual-root equation,
-- with E bounded by Econst * (l*v)^2 and v = 1/sqrt(n).
theorem leading_bound (l v z d c k E : Rat)
    (hl : 9 < l) (hv : 0 < v) (hvsmall : l*v < 1/10)
    (hz : 0 < z) (hzmax : z < 1/9) (hc : 0 < c) (hcmax : c < 1)
    (hk : -(2/5) < k) (hkmax : k < 0)
    (hElo : -Econst*(l*v)*(l*v) < E)
    (hEhi : E < Econst*(l*v)*(l*v))
    (heq : z-d = v*Q l c k z-E) :
    -(l*v)/57 < z-d ∧ z-d < (l*v)/57 := by
  have hlpos : 0 < l := by grind
  have hlv : 0 < l*v := Rat.mul_pos hlpos hv
  have hcL : 0 < l-c := by grind
  have hzz : 0 < z*z := Rat.mul_pos hz hz
  have hzzmax : z*z < 1/81 := by
    have h1 := Rat.mul_lt_mul_of_pos_right hzmax hz
    have h2 := Rat.mul_lt_mul_of_pos_left hzmax (show (0 : Rat) < 1/9 by grind)
    grind
  have hQpos : 0 < Q l c k z := by
    unfold Q
    have h1 := Rat.mul_pos hcL hzz
    have h2 := Rat.mul_pos (show 0 < -k by grind) hz
    grind
  have hQmax : Q l c k z < (1/81+2/(5*9*9))*l := by
    unfold Q
    have h1 := Rat.mul_lt_mul_of_pos_right (show l-c < l by grind) hzz
    have h2 := Rat.mul_lt_mul_of_pos_left hzzmax hlpos
    have h3 := Rat.mul_lt_mul_of_pos_right (show -k < 2/5 by grind) hz
    have h4 := Rat.mul_lt_mul_of_pos_left hzmax (show (0 : Rat) < 2/5 by grind)
    have h5 := Rat.mul_lt_mul_of_pos_left hl (show (0 : Rat) < 2/(5*9*9) by grind)
    grind
  have hQvpos := Rat.mul_pos hv hQpos
  have hQvmax := Rat.mul_lt_mul_of_pos_left hQmax hv
  have hEc : 0 < Econst := by unfold Econst; grind
  have hEprod := Rat.mul_pos hEc hlv
  have hEmax := Rat.mul_lt_mul_of_pos_left hvsmall hEprod
  have hmargin : (1/81+2/(5*9*9)+Econst/10 : Rat) < 1/57 := by unfold Econst; grind
  have hmarginv := Rat.mul_lt_mul_of_pos_right hmargin hlv
  grind

-- Stronger second-order bound. Multiplication by v transfers this
-- to the literal root error in delta = z*v.
theorem root_bound (l v z d c k E : Rat)
    (hl : 9 < l) (hv : 0 < v) (hvsmall : l*v < 1/10)
    (hz : 0 < z) (hzmax : z < 1/9) (hd : 0 < d) (hdmax : d < 1/9)
    (hc : 0 < c) (hcmax : c < 1) (hk : -(2/5) < k) (hkmax : k < 0)
    (hElo : -Econst*(l*v)*(l*v) < E)
    (hEhi : E < Econst*(l*v)*(l*v))
    (heq : z-d = v*Q l c k z-E) :
    -(l*v)*(l*v)/128 < z-d-v*Q l c k d ∧
    z-d-v*Q l c k d < (l*v)*(l*v)/128 := by
  have hlead := leading_bound l v z d c k E hl hv hvsmall hz hzmax hc hcmax hk hkmax hElo hEhi heq
  have hlpos : 0 < l := by grind
  have hlv : 0 < l*v := Rat.mul_pos hlpos hv
  let f := (l-c)*(z+d)-k
  have hfpos : 0 < f := by
    have h1 := Rat.mul_pos (show 0 < l-c by grind) (show 0 < z+d by grind)
    dsimp [f]
    grind
  have hfmax : f < (2/9+2/45)*l := by
    have h1 := Rat.mul_lt_mul_of_pos_right (show l-c < l by grind) (show 0 < z+d by grind)
    have h2 := Rat.mul_lt_mul_of_pos_left (show z+d < 2/9 by grind) hlpos
    have h3 := Rat.mul_lt_mul_of_pos_left hl (show (0 : Rat) < 2/45 by grind)
    dsimp [f]
    grind
  have hQ : Q l c k z-Q l c k d = (z-d)*f := quadratic_difference l c k z d
  have hp := Rat.mul_lt_mul_of_pos_right hlead.2 hfpos
  have hn := Rat.mul_lt_mul_of_pos_right hlead.1 hfpos
  have hfprod := Rat.mul_lt_mul_of_pos_left hfmax (show 0 < l*v/57 by grind)
  have hpv := Rat.mul_lt_mul_of_pos_left hp hv
  have hnv := Rat.mul_lt_mul_of_pos_left hn hv
  have hfpv := Rat.mul_lt_mul_of_pos_left hfprod hv
  have hsquare : 0 < (l*v)*(l*v) := Rat.mul_pos hlv hlv
  have hmargin : (1/57 : Rat)*(2/9+2/45)+Econst < 1/128 := by unfold Econst; grind
  have hmarginv := Rat.mul_lt_mul_of_pos_right hmargin hsquare
  have hroot : z-d-v*Q l c k d = v*((z-d)*f)-E := by
    calc
      z-d-v*Q l c k d = v*Q l c k z-E-v*Q l c k d := by rw [heq]
      _ = v*(Q l c k z-Q l c k d)-E := by grind
      _ = v*((z-d)*f)-E := by rw [hQ]
  rw [hroot]
  grind

-- The three separately bounded inverse-identity terms give the
-- sharpened critical-parameter error, after division by log(j)^2.
theorem inverse_error (x y z : Rat)
    (hx : -(100/57^2) < x) (hx0 : x ≤ 0)
    (hylo : -(20/128) < y) (hyhi : y < 20/128)
    (hzlo : -(400/(81*57*9)) < z) (hzhi : z < 400/(81*57*9)) :
    -(1/5) < x+y+z ∧ x+y+z < 1/5 := by grind

#print axioms derivative_constants
#print axioms original_root_constants
#print axioms original_inverse_constants
#print axioms sharpened_constants
#print axioms log_cutoff
#print axioms quadratic_difference
#print axioms inverse_identity
#print axioms leading_bound
#print axioms root_bound
#print axioms inverse_error

end SecondOrder47
