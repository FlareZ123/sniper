import Std
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192
namespace KemenyBlock82

def q (u v Q : Rat) : Rat := Q+u*(u+1)+v*(v+1)
def num (u v : Rat) : Rat :=
  2*(v*(v+1))^2+2*u*(u+1)*v*(v+1)+(u+1)*(u^3+v^3)
def transfer (u v Q : Rat) : Rat :=
  num (u-1) (v+1)*(u+1)*(q u v Q)^2 - num u v*u*(q (u-1) (v+1) Q)^2

def qb (k t : Rat) : Rat := t+2*(k-1)
def qc (k t : Rat) : Rat := t+k*(k-1)
def sum3 (k t : Rat) : Rat :=
  3*(k-2)*(t+1)^2+6*(t+1)*(k-3)*(k-2)+2*(k-3)*(k-2)*(2*k-5)
def bnum (k t : Rat) : Rat := -3*qb k t+6+2*sum3 k t
def cnum (k t : Rat) : Rat := 6*k*(2*t^2+k*(2*(k-1)*t+(k-1)^3))-6*(k-1)*(qc k t)^2
def replace (k t : Rat) : Rat := k^2*(qc k t)^2*bnum k t-cnum k t*(qb k t)^2

def transferPoly (x y z : Rat) : Rat :=
  94080 +
  17472*z +
  161760*y +
  291328*x +
  792*z^2 +
  24384*y*z +
  125672*y^2 +
  39232*x*z +
  435232*x*y +
  394336*x^2 +
  822*y*z^2 +
  14348*y^2*z +
  58222*y^3 +
  1116*x*z^2 +
  45400*x*y*z +
  286820*x*y^2 +
  36672*x^2*z +
  501384*x^2*y +
  304928*x^3 +
  296*y^2*z^2 +
  4644*y^3*z +
  17828*y^4 +
  877*x*y*z^2 +
  21106*x*y^2*z +
  109137*x*y^3 +
  590*x^2*z^2 +
  33808*x^2*y*z +
  272534*x^2*y^2 +
  18280*x^3*z +
  320744*x^3*y +
  147424*x^4 +
  44*y^3*z^2 +
  880*y^4*z +
  3754*y^5 +
  209*x*y^2*z^2 +
  5032*x*y^3*z +
  26219*x*y^4 +
  315*x^2*y*z^2 +
  11646*x^2*y^2*z +
  81803*x^2*y^3 +
  138*x^3*z^2 +
  12600*x^3*y*z +
  138078*x^3*y^2 +
  5128*x^4*z +
  123120*x^4*y +
  45664*x^5 +
  2*y^4*z^2 +
  92*y^5*z +
  538*y^6 +
  16*x*y^3*z^2 +
  622*x*y^4*z +
  4035*x*y^5 +
  37*x^2*y^2*z^2 +
  1820*x^2*y^3*z +
  14469*x^2*y^4 +
  38*x^3*y*z^2 +
  2860*x^3*y^2*z +
  30666*x^3*y^3 +
  12*x^4*z^2 +
  2352*x^4*y*z +
  39360*x^4*y^2 +
  768*x^5*z +
  28372*x^5*y +
  8856*x^6 +
  4*y^6*z +
  48*y^7 +
  32*x*y^5*z +
  373*x*y^6 +
  110*x^2*y^4*z +
  1449*x^2*y^5 +
  220*x^3*y^3*z +
  3554*x^3*y^4 +
  264*x^4*y^2*z +
  5752*x^4*y^3 +
  176*x^5*y*z +
  5988*x^5*y^2 +
  48*x^6*z +
  3636*x^6*y +
  984*x^7 +
  2*y^8 +
  16*x*y^7 +
  65*x^2*y^6 +
  174*x^3*y^5 +
  328*x^4*y^4 +
  432*x^5*y^3 +
  380*x^6*y^2 +
  200*x^7*y +
  48*x^8
theorem transferPoly_nonneg (x y z : Rat) (hx : 0 <= x) (hy : 0 <= y) (hz : 0 <= z) :
    0 <= transferPoly x y z := by
  unfold transferPoly
  have hterm0 : (0 : Rat) <= 94080 := (show 0 <= (94080 : Rat) by decide)
  have hterm1 : (0 : Rat) <= 17472*z := (Rat.mul_nonneg (show 0 <= (17472 : Rat) by decide) hz)
  have hterm2 : (0 : Rat) <= 161760*y := (Rat.mul_nonneg (show 0 <= (161760 : Rat) by decide) hy)
  have hterm3 : (0 : Rat) <= 291328*x := (Rat.mul_nonneg (show 0 <= (291328 : Rat) by decide) hx)
  have hterm4 : (0 : Rat) <= 792*z^2 := (Rat.mul_nonneg (show 0 <= (792 : Rat) by decide) (Rat.pow_nonneg (n := 2) hz))
  have hterm5 : (0 : Rat) <= 24384*y*z := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (24384 : Rat) by decide) hy) hz)
  have hterm6 : (0 : Rat) <= 125672*y^2 := (Rat.mul_nonneg (show 0 <= (125672 : Rat) by decide) (Rat.pow_nonneg (n := 2) hy))
  have hterm7 : (0 : Rat) <= 39232*x*z := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (39232 : Rat) by decide) hx) hz)
  have hterm8 : (0 : Rat) <= 435232*x*y := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (435232 : Rat) by decide) hx) hy)
  have hterm9 : (0 : Rat) <= 394336*x^2 := (Rat.mul_nonneg (show 0 <= (394336 : Rat) by decide) (Rat.pow_nonneg (n := 2) hx))
  have hterm10 : (0 : Rat) <= 822*y*z^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (822 : Rat) by decide) hy) (Rat.pow_nonneg (n := 2) hz))
  have hterm11 : (0 : Rat) <= 14348*y^2*z := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (14348 : Rat) by decide) (Rat.pow_nonneg (n := 2) hy)) hz)
  have hterm12 : (0 : Rat) <= 58222*y^3 := (Rat.mul_nonneg (show 0 <= (58222 : Rat) by decide) (Rat.pow_nonneg (n := 3) hy))
  have hterm13 : (0 : Rat) <= 1116*x*z^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (1116 : Rat) by decide) hx) (Rat.pow_nonneg (n := 2) hz))
  have hterm14 : (0 : Rat) <= 45400*x*y*z := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (45400 : Rat) by decide) hx) hy) hz)
  have hterm15 : (0 : Rat) <= 286820*x*y^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (286820 : Rat) by decide) hx) (Rat.pow_nonneg (n := 2) hy))
  have hterm16 : (0 : Rat) <= 36672*x^2*z := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (36672 : Rat) by decide) (Rat.pow_nonneg (n := 2) hx)) hz)
  have hterm17 : (0 : Rat) <= 501384*x^2*y := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (501384 : Rat) by decide) (Rat.pow_nonneg (n := 2) hx)) hy)
  have hterm18 : (0 : Rat) <= 304928*x^3 := (Rat.mul_nonneg (show 0 <= (304928 : Rat) by decide) (Rat.pow_nonneg (n := 3) hx))
  have hterm19 : (0 : Rat) <= 296*y^2*z^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (296 : Rat) by decide) (Rat.pow_nonneg (n := 2) hy)) (Rat.pow_nonneg (n := 2) hz))
  have hterm20 : (0 : Rat) <= 4644*y^3*z := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (4644 : Rat) by decide) (Rat.pow_nonneg (n := 3) hy)) hz)
  have hterm21 : (0 : Rat) <= 17828*y^4 := (Rat.mul_nonneg (show 0 <= (17828 : Rat) by decide) (Rat.pow_nonneg (n := 4) hy))
  have hterm22 : (0 : Rat) <= 877*x*y*z^2 := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (877 : Rat) by decide) hx) hy) (Rat.pow_nonneg (n := 2) hz))
  have hterm23 : (0 : Rat) <= 21106*x*y^2*z := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (21106 : Rat) by decide) hx) (Rat.pow_nonneg (n := 2) hy)) hz)
  have hterm24 : (0 : Rat) <= 109137*x*y^3 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (109137 : Rat) by decide) hx) (Rat.pow_nonneg (n := 3) hy))
  have hterm25 : (0 : Rat) <= 590*x^2*z^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (590 : Rat) by decide) (Rat.pow_nonneg (n := 2) hx)) (Rat.pow_nonneg (n := 2) hz))
  have hterm26 : (0 : Rat) <= 33808*x^2*y*z := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (33808 : Rat) by decide) (Rat.pow_nonneg (n := 2) hx)) hy) hz)
  have hterm27 : (0 : Rat) <= 272534*x^2*y^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (272534 : Rat) by decide) (Rat.pow_nonneg (n := 2) hx)) (Rat.pow_nonneg (n := 2) hy))
  have hterm28 : (0 : Rat) <= 18280*x^3*z := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (18280 : Rat) by decide) (Rat.pow_nonneg (n := 3) hx)) hz)
  have hterm29 : (0 : Rat) <= 320744*x^3*y := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (320744 : Rat) by decide) (Rat.pow_nonneg (n := 3) hx)) hy)
  have hterm30 : (0 : Rat) <= 147424*x^4 := (Rat.mul_nonneg (show 0 <= (147424 : Rat) by decide) (Rat.pow_nonneg (n := 4) hx))
  have hterm31 : (0 : Rat) <= 44*y^3*z^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (44 : Rat) by decide) (Rat.pow_nonneg (n := 3) hy)) (Rat.pow_nonneg (n := 2) hz))
  have hterm32 : (0 : Rat) <= 880*y^4*z := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (880 : Rat) by decide) (Rat.pow_nonneg (n := 4) hy)) hz)
  have hterm33 : (0 : Rat) <= 3754*y^5 := (Rat.mul_nonneg (show 0 <= (3754 : Rat) by decide) (Rat.pow_nonneg (n := 5) hy))
  have hterm34 : (0 : Rat) <= 209*x*y^2*z^2 := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (209 : Rat) by decide) hx) (Rat.pow_nonneg (n := 2) hy)) (Rat.pow_nonneg (n := 2) hz))
  have hterm35 : (0 : Rat) <= 5032*x*y^3*z := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (5032 : Rat) by decide) hx) (Rat.pow_nonneg (n := 3) hy)) hz)
  have hterm36 : (0 : Rat) <= 26219*x*y^4 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (26219 : Rat) by decide) hx) (Rat.pow_nonneg (n := 4) hy))
  have hterm37 : (0 : Rat) <= 315*x^2*y*z^2 := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (315 : Rat) by decide) (Rat.pow_nonneg (n := 2) hx)) hy) (Rat.pow_nonneg (n := 2) hz))
  have hterm38 : (0 : Rat) <= 11646*x^2*y^2*z := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (11646 : Rat) by decide) (Rat.pow_nonneg (n := 2) hx)) (Rat.pow_nonneg (n := 2) hy)) hz)
  have hterm39 : (0 : Rat) <= 81803*x^2*y^3 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (81803 : Rat) by decide) (Rat.pow_nonneg (n := 2) hx)) (Rat.pow_nonneg (n := 3) hy))
  have hterm40 : (0 : Rat) <= 138*x^3*z^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (138 : Rat) by decide) (Rat.pow_nonneg (n := 3) hx)) (Rat.pow_nonneg (n := 2) hz))
  have hterm41 : (0 : Rat) <= 12600*x^3*y*z := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (12600 : Rat) by decide) (Rat.pow_nonneg (n := 3) hx)) hy) hz)
  have hterm42 : (0 : Rat) <= 138078*x^3*y^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (138078 : Rat) by decide) (Rat.pow_nonneg (n := 3) hx)) (Rat.pow_nonneg (n := 2) hy))
  have hterm43 : (0 : Rat) <= 5128*x^4*z := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (5128 : Rat) by decide) (Rat.pow_nonneg (n := 4) hx)) hz)
  have hterm44 : (0 : Rat) <= 123120*x^4*y := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (123120 : Rat) by decide) (Rat.pow_nonneg (n := 4) hx)) hy)
  have hterm45 : (0 : Rat) <= 45664*x^5 := (Rat.mul_nonneg (show 0 <= (45664 : Rat) by decide) (Rat.pow_nonneg (n := 5) hx))
  have hterm46 : (0 : Rat) <= 2*y^4*z^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (2 : Rat) by decide) (Rat.pow_nonneg (n := 4) hy)) (Rat.pow_nonneg (n := 2) hz))
  have hterm47 : (0 : Rat) <= 92*y^5*z := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (92 : Rat) by decide) (Rat.pow_nonneg (n := 5) hy)) hz)
  have hterm48 : (0 : Rat) <= 538*y^6 := (Rat.mul_nonneg (show 0 <= (538 : Rat) by decide) (Rat.pow_nonneg (n := 6) hy))
  have hterm49 : (0 : Rat) <= 16*x*y^3*z^2 := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (16 : Rat) by decide) hx) (Rat.pow_nonneg (n := 3) hy)) (Rat.pow_nonneg (n := 2) hz))
  have hterm50 : (0 : Rat) <= 622*x*y^4*z := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (622 : Rat) by decide) hx) (Rat.pow_nonneg (n := 4) hy)) hz)
  have hterm51 : (0 : Rat) <= 4035*x*y^5 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (4035 : Rat) by decide) hx) (Rat.pow_nonneg (n := 5) hy))
  have hterm52 : (0 : Rat) <= 37*x^2*y^2*z^2 := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (37 : Rat) by decide) (Rat.pow_nonneg (n := 2) hx)) (Rat.pow_nonneg (n := 2) hy)) (Rat.pow_nonneg (n := 2) hz))
  have hterm53 : (0 : Rat) <= 1820*x^2*y^3*z := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (1820 : Rat) by decide) (Rat.pow_nonneg (n := 2) hx)) (Rat.pow_nonneg (n := 3) hy)) hz)
  have hterm54 : (0 : Rat) <= 14469*x^2*y^4 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (14469 : Rat) by decide) (Rat.pow_nonneg (n := 2) hx)) (Rat.pow_nonneg (n := 4) hy))
  have hterm55 : (0 : Rat) <= 38*x^3*y*z^2 := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (38 : Rat) by decide) (Rat.pow_nonneg (n := 3) hx)) hy) (Rat.pow_nonneg (n := 2) hz))
  have hterm56 : (0 : Rat) <= 2860*x^3*y^2*z := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (2860 : Rat) by decide) (Rat.pow_nonneg (n := 3) hx)) (Rat.pow_nonneg (n := 2) hy)) hz)
  have hterm57 : (0 : Rat) <= 30666*x^3*y^3 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (30666 : Rat) by decide) (Rat.pow_nonneg (n := 3) hx)) (Rat.pow_nonneg (n := 3) hy))
  have hterm58 : (0 : Rat) <= 12*x^4*z^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (12 : Rat) by decide) (Rat.pow_nonneg (n := 4) hx)) (Rat.pow_nonneg (n := 2) hz))
  have hterm59 : (0 : Rat) <= 2352*x^4*y*z := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (2352 : Rat) by decide) (Rat.pow_nonneg (n := 4) hx)) hy) hz)
  have hterm60 : (0 : Rat) <= 39360*x^4*y^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (39360 : Rat) by decide) (Rat.pow_nonneg (n := 4) hx)) (Rat.pow_nonneg (n := 2) hy))
  have hterm61 : (0 : Rat) <= 768*x^5*z := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (768 : Rat) by decide) (Rat.pow_nonneg (n := 5) hx)) hz)
  have hterm62 : (0 : Rat) <= 28372*x^5*y := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (28372 : Rat) by decide) (Rat.pow_nonneg (n := 5) hx)) hy)
  have hterm63 : (0 : Rat) <= 8856*x^6 := (Rat.mul_nonneg (show 0 <= (8856 : Rat) by decide) (Rat.pow_nonneg (n := 6) hx))
  have hterm64 : (0 : Rat) <= 4*y^6*z := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (4 : Rat) by decide) (Rat.pow_nonneg (n := 6) hy)) hz)
  have hterm65 : (0 : Rat) <= 48*y^7 := (Rat.mul_nonneg (show 0 <= (48 : Rat) by decide) (Rat.pow_nonneg (n := 7) hy))
  have hterm66 : (0 : Rat) <= 32*x*y^5*z := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (32 : Rat) by decide) hx) (Rat.pow_nonneg (n := 5) hy)) hz)
  have hterm67 : (0 : Rat) <= 373*x*y^6 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (373 : Rat) by decide) hx) (Rat.pow_nonneg (n := 6) hy))
  have hterm68 : (0 : Rat) <= 110*x^2*y^4*z := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (110 : Rat) by decide) (Rat.pow_nonneg (n := 2) hx)) (Rat.pow_nonneg (n := 4) hy)) hz)
  have hterm69 : (0 : Rat) <= 1449*x^2*y^5 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (1449 : Rat) by decide) (Rat.pow_nonneg (n := 2) hx)) (Rat.pow_nonneg (n := 5) hy))
  have hterm70 : (0 : Rat) <= 220*x^3*y^3*z := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (220 : Rat) by decide) (Rat.pow_nonneg (n := 3) hx)) (Rat.pow_nonneg (n := 3) hy)) hz)
  have hterm71 : (0 : Rat) <= 3554*x^3*y^4 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (3554 : Rat) by decide) (Rat.pow_nonneg (n := 3) hx)) (Rat.pow_nonneg (n := 4) hy))
  have hterm72 : (0 : Rat) <= 264*x^4*y^2*z := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (264 : Rat) by decide) (Rat.pow_nonneg (n := 4) hx)) (Rat.pow_nonneg (n := 2) hy)) hz)
  have hterm73 : (0 : Rat) <= 5752*x^4*y^3 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (5752 : Rat) by decide) (Rat.pow_nonneg (n := 4) hx)) (Rat.pow_nonneg (n := 3) hy))
  have hterm74 : (0 : Rat) <= 176*x^5*y*z := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (176 : Rat) by decide) (Rat.pow_nonneg (n := 5) hx)) hy) hz)
  have hterm75 : (0 : Rat) <= 5988*x^5*y^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (5988 : Rat) by decide) (Rat.pow_nonneg (n := 5) hx)) (Rat.pow_nonneg (n := 2) hy))
  have hterm76 : (0 : Rat) <= 48*x^6*z := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (48 : Rat) by decide) (Rat.pow_nonneg (n := 6) hx)) hz)
  have hterm77 : (0 : Rat) <= 3636*x^6*y := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (3636 : Rat) by decide) (Rat.pow_nonneg (n := 6) hx)) hy)
  have hterm78 : (0 : Rat) <= 984*x^7 := (Rat.mul_nonneg (show 0 <= (984 : Rat) by decide) (Rat.pow_nonneg (n := 7) hx))
  have hterm79 : (0 : Rat) <= 2*y^8 := (Rat.mul_nonneg (show 0 <= (2 : Rat) by decide) (Rat.pow_nonneg (n := 8) hy))
  have hterm80 : (0 : Rat) <= 16*x*y^7 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (16 : Rat) by decide) hx) (Rat.pow_nonneg (n := 7) hy))
  have hterm81 : (0 : Rat) <= 65*x^2*y^6 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (65 : Rat) by decide) (Rat.pow_nonneg (n := 2) hx)) (Rat.pow_nonneg (n := 6) hy))
  have hterm82 : (0 : Rat) <= 174*x^3*y^5 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (174 : Rat) by decide) (Rat.pow_nonneg (n := 3) hx)) (Rat.pow_nonneg (n := 5) hy))
  have hterm83 : (0 : Rat) <= 328*x^4*y^4 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (328 : Rat) by decide) (Rat.pow_nonneg (n := 4) hx)) (Rat.pow_nonneg (n := 4) hy))
  have hterm84 : (0 : Rat) <= 432*x^5*y^3 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (432 : Rat) by decide) (Rat.pow_nonneg (n := 5) hx)) (Rat.pow_nonneg (n := 3) hy))
  have hterm85 : (0 : Rat) <= 380*x^6*y^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (380 : Rat) by decide) (Rat.pow_nonneg (n := 6) hx)) (Rat.pow_nonneg (n := 2) hy))
  have hterm86 : (0 : Rat) <= 200*x^7*y := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (200 : Rat) by decide) (Rat.pow_nonneg (n := 7) hx)) hy)
  have hterm87 : (0 : Rat) <= 48*x^8 := (Rat.mul_nonneg (show 0 <= (48 : Rat) by decide) (Rat.pow_nonneg (n := 8) hx))
  exact (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg hterm0 hterm1) hterm2) hterm3) hterm4) hterm5) hterm6) hterm7) hterm8) hterm9) hterm10) hterm11) hterm12) hterm13) hterm14) hterm15) hterm16) hterm17) hterm18) hterm19) hterm20) hterm21) hterm22) hterm23) hterm24) hterm25) hterm26) hterm27) hterm28) hterm29) hterm30) hterm31) hterm32) hterm33) hterm34) hterm35) hterm36) hterm37) hterm38) hterm39) hterm40) hterm41) hterm42) hterm43) hterm44) hterm45) hterm46) hterm47) hterm48) hterm49) hterm50) hterm51) hterm52) hterm53) hterm54) hterm55) hterm56) hterm57) hterm58) hterm59) hterm60) hterm61) hterm62) hterm63) hterm64) hterm65) hterm66) hterm67) hterm68) hterm69) hterm70) hterm71) hterm72) hterm73) hterm74) hterm75) hterm76) hterm77) hterm78) hterm79) hterm80) hterm81) hterm82) hterm83) hterm84) hterm85) hterm86) hterm87)
def replacePoly (x y : Rat) : Rat :=
  1764*y +
  5184*x +
  1956*y^2 +
  14196*x*y +
  19872*x^2 +
  465*y^3 +
  9426*x*y^2 +
  32337*x^2*y +
  32400*x^3 +
  30*y^4 +
  1686*x*y^3 +
  14688*x^2*y^2 +
  35676*x^3*y +
  29496*x^4 +
  84*x*y^4 +
  1737*x^2*y^3 +
  11068*x^3*y^2 +
  22390*x^4*y +
  16456*x^5 +
  42*x^2*y^4 +
  768*x^3*y^3 +
  4566*x^4*y^2 +
  8432*x^5*y +
  5776*x^6 +
  6*x^3*y^4 +
  156*x^4*y^3 +
  1052*x^5*y^2 +
  1889*x^6*y +
  1248*x^7 +
  12*x^5*y^3 +
  126*x^6*y^2 +
  232*x^7*y +
  152*x^8 +
  6*x^7*y^2 +
  12*x^8*y +
  8*x^9
theorem replacePoly_nonneg (x y : Rat) (hx : 0 <= x) (hy : 0 <= y) :
    0 <= replacePoly x y := by
  unfold replacePoly
  have hterm0 : (0 : Rat) <= 1764*y := (Rat.mul_nonneg (show 0 <= (1764 : Rat) by decide) hy)
  have hterm1 : (0 : Rat) <= 5184*x := (Rat.mul_nonneg (show 0 <= (5184 : Rat) by decide) hx)
  have hterm2 : (0 : Rat) <= 1956*y^2 := (Rat.mul_nonneg (show 0 <= (1956 : Rat) by decide) (Rat.pow_nonneg (n := 2) hy))
  have hterm3 : (0 : Rat) <= 14196*x*y := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (14196 : Rat) by decide) hx) hy)
  have hterm4 : (0 : Rat) <= 19872*x^2 := (Rat.mul_nonneg (show 0 <= (19872 : Rat) by decide) (Rat.pow_nonneg (n := 2) hx))
  have hterm5 : (0 : Rat) <= 465*y^3 := (Rat.mul_nonneg (show 0 <= (465 : Rat) by decide) (Rat.pow_nonneg (n := 3) hy))
  have hterm6 : (0 : Rat) <= 9426*x*y^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (9426 : Rat) by decide) hx) (Rat.pow_nonneg (n := 2) hy))
  have hterm7 : (0 : Rat) <= 32337*x^2*y := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (32337 : Rat) by decide) (Rat.pow_nonneg (n := 2) hx)) hy)
  have hterm8 : (0 : Rat) <= 32400*x^3 := (Rat.mul_nonneg (show 0 <= (32400 : Rat) by decide) (Rat.pow_nonneg (n := 3) hx))
  have hterm9 : (0 : Rat) <= 30*y^4 := (Rat.mul_nonneg (show 0 <= (30 : Rat) by decide) (Rat.pow_nonneg (n := 4) hy))
  have hterm10 : (0 : Rat) <= 1686*x*y^3 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (1686 : Rat) by decide) hx) (Rat.pow_nonneg (n := 3) hy))
  have hterm11 : (0 : Rat) <= 14688*x^2*y^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (14688 : Rat) by decide) (Rat.pow_nonneg (n := 2) hx)) (Rat.pow_nonneg (n := 2) hy))
  have hterm12 : (0 : Rat) <= 35676*x^3*y := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (35676 : Rat) by decide) (Rat.pow_nonneg (n := 3) hx)) hy)
  have hterm13 : (0 : Rat) <= 29496*x^4 := (Rat.mul_nonneg (show 0 <= (29496 : Rat) by decide) (Rat.pow_nonneg (n := 4) hx))
  have hterm14 : (0 : Rat) <= 84*x*y^4 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (84 : Rat) by decide) hx) (Rat.pow_nonneg (n := 4) hy))
  have hterm15 : (0 : Rat) <= 1737*x^2*y^3 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (1737 : Rat) by decide) (Rat.pow_nonneg (n := 2) hx)) (Rat.pow_nonneg (n := 3) hy))
  have hterm16 : (0 : Rat) <= 11068*x^3*y^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (11068 : Rat) by decide) (Rat.pow_nonneg (n := 3) hx)) (Rat.pow_nonneg (n := 2) hy))
  have hterm17 : (0 : Rat) <= 22390*x^4*y := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (22390 : Rat) by decide) (Rat.pow_nonneg (n := 4) hx)) hy)
  have hterm18 : (0 : Rat) <= 16456*x^5 := (Rat.mul_nonneg (show 0 <= (16456 : Rat) by decide) (Rat.pow_nonneg (n := 5) hx))
  have hterm19 : (0 : Rat) <= 42*x^2*y^4 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (42 : Rat) by decide) (Rat.pow_nonneg (n := 2) hx)) (Rat.pow_nonneg (n := 4) hy))
  have hterm20 : (0 : Rat) <= 768*x^3*y^3 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (768 : Rat) by decide) (Rat.pow_nonneg (n := 3) hx)) (Rat.pow_nonneg (n := 3) hy))
  have hterm21 : (0 : Rat) <= 4566*x^4*y^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (4566 : Rat) by decide) (Rat.pow_nonneg (n := 4) hx)) (Rat.pow_nonneg (n := 2) hy))
  have hterm22 : (0 : Rat) <= 8432*x^5*y := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (8432 : Rat) by decide) (Rat.pow_nonneg (n := 5) hx)) hy)
  have hterm23 : (0 : Rat) <= 5776*x^6 := (Rat.mul_nonneg (show 0 <= (5776 : Rat) by decide) (Rat.pow_nonneg (n := 6) hx))
  have hterm24 : (0 : Rat) <= 6*x^3*y^4 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (6 : Rat) by decide) (Rat.pow_nonneg (n := 3) hx)) (Rat.pow_nonneg (n := 4) hy))
  have hterm25 : (0 : Rat) <= 156*x^4*y^3 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (156 : Rat) by decide) (Rat.pow_nonneg (n := 4) hx)) (Rat.pow_nonneg (n := 3) hy))
  have hterm26 : (0 : Rat) <= 1052*x^5*y^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (1052 : Rat) by decide) (Rat.pow_nonneg (n := 5) hx)) (Rat.pow_nonneg (n := 2) hy))
  have hterm27 : (0 : Rat) <= 1889*x^6*y := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (1889 : Rat) by decide) (Rat.pow_nonneg (n := 6) hx)) hy)
  have hterm28 : (0 : Rat) <= 1248*x^7 := (Rat.mul_nonneg (show 0 <= (1248 : Rat) by decide) (Rat.pow_nonneg (n := 7) hx))
  have hterm29 : (0 : Rat) <= 12*x^5*y^3 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (12 : Rat) by decide) (Rat.pow_nonneg (n := 5) hx)) (Rat.pow_nonneg (n := 3) hy))
  have hterm30 : (0 : Rat) <= 126*x^6*y^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (126 : Rat) by decide) (Rat.pow_nonneg (n := 6) hx)) (Rat.pow_nonneg (n := 2) hy))
  have hterm31 : (0 : Rat) <= 232*x^7*y := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (232 : Rat) by decide) (Rat.pow_nonneg (n := 7) hx)) hy)
  have hterm32 : (0 : Rat) <= 152*x^8 := (Rat.mul_nonneg (show 0 <= (152 : Rat) by decide) (Rat.pow_nonneg (n := 8) hx))
  have hterm33 : (0 : Rat) <= 6*x^7*y^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (6 : Rat) by decide) (Rat.pow_nonneg (n := 7) hx)) (Rat.pow_nonneg (n := 2) hy))
  have hterm34 : (0 : Rat) <= 12*x^8*y := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (12 : Rat) by decide) (Rat.pow_nonneg (n := 8) hx)) hy)
  have hterm35 : (0 : Rat) <= 8*x^9 := (Rat.mul_nonneg (show 0 <= (8 : Rat) by decide) (Rat.pow_nonneg (n := 9) hx))
  exact (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg hterm0 hterm1) hterm2) hterm3) hterm4) hterm5) hterm6) hterm7) hterm8) hterm9) hterm10) hterm11) hterm12) hterm13) hterm14) hterm15) hterm16) hterm17) hterm18) hterm19) hterm20) hterm21) hterm22) hterm23) hterm24) hterm25) hterm26) hterm27) hterm28) hterm29) hterm30) hterm31) hterm32) hterm33) hterm34) hterm35)
theorem transfer_identity (x y z : Rat) :
    transfer (x+2) (x+2+y) z = transferPoly x y z := by
  unfold transfer num q transferPoly
  grind

theorem replace_identity (x y : Rat) : replace (x+3) y = replacePoly x y := by
  unfold replace bnum cnum qb qc sum3 replacePoly
  grind

theorem transfer_nonneg (u v Q : Rat) (hu : 2 <= u) (hv : u <= v) (hQ : 0 <= Q) :
    0 <= transfer u v Q := by
  have h := transfer_identity (u-2) (v-u) Q
  have hp := transferPoly_nonneg (u-2) (v-u) Q (by grind) (by grind) hQ
  have hu' : u-2+2=u := by grind
  have hv' : u-2+2+(v-u)=v := by grind
  rw [hv',hu'] at h
  grind

theorem replace_nonneg (k t : Rat) (hk : 3 <= k) (ht : 0 <= t) :
    0 <= replace k t := by
  have h := replace_identity (k-3) t
  have hp := replacePoly_nonneg (k-3) t (by grind) ht
  have hk' : k-3+3=k := by grind
  rw [hk'] at h
  grind

-- Multiplying the adjacent swap difference by k*l avoids division.
def scaledE (k t : Rat) : Rat := 2*t^2+2*k*(k-1)*t+k*(k-1)^3

theorem swap_identity (k l t : Rat) :
    l*scaledE k (t+l*(l-1))+k*scaledE l t
      -k*scaledE l (t+k*(k-1))-l*scaledE k t =
    2*(l-k)*(k^2-k+l^2-l+2*t)*(k^2+k*l-k+l^2-l) := by
  unfold scaledE
  grind

#print axioms transfer_nonneg
#print axioms replace_nonneg
#print axioms swap_identity
end KemenyBlock82
