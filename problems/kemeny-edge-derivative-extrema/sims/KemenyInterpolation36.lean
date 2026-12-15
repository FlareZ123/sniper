import Std
set_option autoImplicit false
set_option maxHeartbeats 20000000
set_option maxRecDepth 8192
namespace KemenyInterpolation36

-- Three times the raw lollipop energy E(N,r).
def E3 (N r : Rat) : Rat :=
  4*N^3+6*N^2*r^2-6*N^2*r+3*N*r^4-6*N*r^3+3*N*r^2-N-3*r^5+2*r^3+r

def H (N r : Rat) : Rat := 4*N^2+4*N*r^2-5*r^3-10*r^2-8*r-3

def I3 (N r j : Rat) : Rat := E3 N r+3*j*H N r

-- Three times dr times the induction slack beyond the required margin.
def P3 (N r j d l rr jj : Rat) : Rat :=
  let s := 2*N+r*(r-1)+2*j
  d*r*(I3 N r j-I3 (N-1) rr jj)-3*r*(s-d)^2-3*d*r*(s-3*d+1)
     -3*d*j*(r-j)*(4*r*(l-1)+1)

def S (z : Rat) : Rat := (4*z^3-z)/3

theorem E3_identity (N r : Rat) :
  E3 N r = 3*(S (N+r*(r-1)/2)-S (r*(r+1)/2)+r^3) := by
  unfold E3 S
  grind

theorem slope_identity (N r : Rat) : E3 N (r+1)-E3 N r=3*r*H N r := by
  unfold E3 H
  grind

def polyA1 (a b c t : Rat) : Rat :=
  582 +
  696*t +
  708*c +
  1539*b +
  972*a +
  72*t^2 +
  708*c*t +
  396*c^2 +
  1728*b*t +
  1650*b*c +
  1482*b^2 +
  756*a*t +
  1038*a*c +
  2232*a*b +
  672*a^2 +
  36*c*t^2 +
  252*c^2*t +
  141*c^3 +
  132*b*t^2 +
  1494*b*c*t +
  816*b*c^2 +
  1578*b^2*t +
  1317*b^2*c +
  669*b^3 +
  36*a*t^2 +
  480*a*c*t +
  507*a*c^2 +
  1614*a*b*t +
  2079*a*b*c +
  1734*a*b^2 +
  276*a^2*t +
  603*a^2*c +
  1302*a^2*b +
  237*a^3 +
  36*c^3*t +
  30*c^4 +
  48*b*c*t^2 +
  444*b*c^2*t +
  246*b*c^3 +
  72*b^2*t^2 +
  1068*b^2*c*t +
  534*b^2*c^2 +
  684*b^3*t +
  462*b^3*c +
  144*b^4 +
  84*a*c^2*t +
  132*a*c^3 +
  48*a*b*t^2 +
  888*a*b*c*t +
  858*a*b*c^2 +
  1140*a*b^2*t +
  1296*a*b^2*c +
  582*a*b^3 +
  84*a^2*c*t +
  216*a^2*c^2 +
  492*a^2*b*t +
  990*a^2*b*c +
  774*a^2*b^2 +
  36*a^3*t +
  156*a^3*c +
  378*a^3*b +
  42*a^4 +
  3*c^5 +
  48*b*c^3*t +
  42*b*c^4 +
  12*b^2*c*t^2 +
  228*b^2*c^2*t +
  120*b^2*c^3 +
  12*b^3*t^2 +
  324*b^3*c*t +
  138*b^3*c^2 +
  144*b^4*t +
  69*b^4*c +
  12*b^5 +
  15*a*c^4 +
  132*a*b*c^2*t +
  180*a*b*c^3 +
  12*a*b^2*t^2 +
  456*a*b^2*c*t +
  396*a*b^2*c^2 +
  336*a*b^3*t +
  312*a*b^3*c +
  81*a*b^4 +
  30*a^2*c^3 +
  132*a^2*b*c*t +
  288*a^2*b*c^2 +
  240*a^2*b^2*t +
  432*a^2*b^2*c +
  174*a^2*b^3 +
  30*a^3*c^2 +
  48*a^3*b*t +
  204*a^3*b*c +
  156*a^3*b^2 +
  15*a^4*c +
  54*a^4*b +
  3*a^5 +
  3*b*c^5 +
  12*b^2*c^3*t +
  12*b^2*c^4 +
  36*b^3*c^2*t +
  18*b^3*c^3 +
  36*b^4*c*t +
  12*b^4*c^2 +
  12*b^5*t +
  3*b^5*c +
  15*a*b*c^4 +
  36*a*b^2*c^2*t +
  48*a*b^2*c^3 +
  72*a*b^3*c*t +
  54*a*b^3*c^2 +
  36*a*b^4*t +
  24*a*b^4*c +
  3*a*b^5 +
  30*a^2*b*c^3 +
  36*a^2*b^2*c*t +
  72*a^2*b^2*c^2 +
  36*a^2*b^3*t +
  54*a^2*b^3*c +
  12*a^2*b^4 +
  30*a^3*b*c^2 +
  12*a^3*b^2*t +
  48*a^3*b^2*c +
  18*a^3*b^3 +
  15*a^4*b*c +
  12*a^4*b^2 +
  3*a^5*b
theorem polyA1_nonneg (a b c t : Rat) (ha : 0 <= a) (hb : 0 <= b) (hc : 0 <= c) (ht : 0 <= t) :
    0 <= polyA1 a b c t := by
  unfold polyA1
  have h0 : (0 : Rat) <= 582 := (show 0 <= (582 : Rat) by decide)
  have h1 : (0 : Rat) <= 696*t := (Rat.mul_nonneg (show 0 <= (696 : Rat) by decide) ht)
  have h2 : (0 : Rat) <= 708*c := (Rat.mul_nonneg (show 0 <= (708 : Rat) by decide) hc)
  have h3 : (0 : Rat) <= 1539*b := (Rat.mul_nonneg (show 0 <= (1539 : Rat) by decide) hb)
  have h4 : (0 : Rat) <= 972*a := (Rat.mul_nonneg (show 0 <= (972 : Rat) by decide) ha)
  have h5 : (0 : Rat) <= 72*t^2 := (Rat.mul_nonneg (show 0 <= (72 : Rat) by decide) (Rat.pow_nonneg (n := 2) ht))
  have h6 : (0 : Rat) <= 708*c*t := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (708 : Rat) by decide) hc) ht)
  have h7 : (0 : Rat) <= 396*c^2 := (Rat.mul_nonneg (show 0 <= (396 : Rat) by decide) (Rat.pow_nonneg (n := 2) hc))
  have h8 : (0 : Rat) <= 1728*b*t := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (1728 : Rat) by decide) hb) ht)
  have h9 : (0 : Rat) <= 1650*b*c := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (1650 : Rat) by decide) hb) hc)
  have h10 : (0 : Rat) <= 1482*b^2 := (Rat.mul_nonneg (show 0 <= (1482 : Rat) by decide) (Rat.pow_nonneg (n := 2) hb))
  have h11 : (0 : Rat) <= 756*a*t := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (756 : Rat) by decide) ha) ht)
  have h12 : (0 : Rat) <= 1038*a*c := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (1038 : Rat) by decide) ha) hc)
  have h13 : (0 : Rat) <= 2232*a*b := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (2232 : Rat) by decide) ha) hb)
  have h14 : (0 : Rat) <= 672*a^2 := (Rat.mul_nonneg (show 0 <= (672 : Rat) by decide) (Rat.pow_nonneg (n := 2) ha))
  have h15 : (0 : Rat) <= 36*c*t^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (36 : Rat) by decide) hc) (Rat.pow_nonneg (n := 2) ht))
  have h16 : (0 : Rat) <= 252*c^2*t := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (252 : Rat) by decide) (Rat.pow_nonneg (n := 2) hc)) ht)
  have h17 : (0 : Rat) <= 141*c^3 := (Rat.mul_nonneg (show 0 <= (141 : Rat) by decide) (Rat.pow_nonneg (n := 3) hc))
  have h18 : (0 : Rat) <= 132*b*t^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (132 : Rat) by decide) hb) (Rat.pow_nonneg (n := 2) ht))
  have h19 : (0 : Rat) <= 1494*b*c*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (1494 : Rat) by decide) hb) hc) ht)
  have h20 : (0 : Rat) <= 816*b*c^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (816 : Rat) by decide) hb) (Rat.pow_nonneg (n := 2) hc))
  have h21 : (0 : Rat) <= 1578*b^2*t := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (1578 : Rat) by decide) (Rat.pow_nonneg (n := 2) hb)) ht)
  have h22 : (0 : Rat) <= 1317*b^2*c := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (1317 : Rat) by decide) (Rat.pow_nonneg (n := 2) hb)) hc)
  have h23 : (0 : Rat) <= 669*b^3 := (Rat.mul_nonneg (show 0 <= (669 : Rat) by decide) (Rat.pow_nonneg (n := 3) hb))
  have h24 : (0 : Rat) <= 36*a*t^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (36 : Rat) by decide) ha) (Rat.pow_nonneg (n := 2) ht))
  have h25 : (0 : Rat) <= 480*a*c*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (480 : Rat) by decide) ha) hc) ht)
  have h26 : (0 : Rat) <= 507*a*c^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (507 : Rat) by decide) ha) (Rat.pow_nonneg (n := 2) hc))
  have h27 : (0 : Rat) <= 1614*a*b*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (1614 : Rat) by decide) ha) hb) ht)
  have h28 : (0 : Rat) <= 2079*a*b*c := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (2079 : Rat) by decide) ha) hb) hc)
  have h29 : (0 : Rat) <= 1734*a*b^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (1734 : Rat) by decide) ha) (Rat.pow_nonneg (n := 2) hb))
  have h30 : (0 : Rat) <= 276*a^2*t := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (276 : Rat) by decide) (Rat.pow_nonneg (n := 2) ha)) ht)
  have h31 : (0 : Rat) <= 603*a^2*c := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (603 : Rat) by decide) (Rat.pow_nonneg (n := 2) ha)) hc)
  have h32 : (0 : Rat) <= 1302*a^2*b := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (1302 : Rat) by decide) (Rat.pow_nonneg (n := 2) ha)) hb)
  have h33 : (0 : Rat) <= 237*a^3 := (Rat.mul_nonneg (show 0 <= (237 : Rat) by decide) (Rat.pow_nonneg (n := 3) ha))
  have h34 : (0 : Rat) <= 36*c^3*t := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (36 : Rat) by decide) (Rat.pow_nonneg (n := 3) hc)) ht)
  have h35 : (0 : Rat) <= 30*c^4 := (Rat.mul_nonneg (show 0 <= (30 : Rat) by decide) (Rat.pow_nonneg (n := 4) hc))
  have h36 : (0 : Rat) <= 48*b*c*t^2 := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (48 : Rat) by decide) hb) hc) (Rat.pow_nonneg (n := 2) ht))
  have h37 : (0 : Rat) <= 444*b*c^2*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (444 : Rat) by decide) hb) (Rat.pow_nonneg (n := 2) hc)) ht)
  have h38 : (0 : Rat) <= 246*b*c^3 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (246 : Rat) by decide) hb) (Rat.pow_nonneg (n := 3) hc))
  have h39 : (0 : Rat) <= 72*b^2*t^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (72 : Rat) by decide) (Rat.pow_nonneg (n := 2) hb)) (Rat.pow_nonneg (n := 2) ht))
  have h40 : (0 : Rat) <= 1068*b^2*c*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (1068 : Rat) by decide) (Rat.pow_nonneg (n := 2) hb)) hc) ht)
  have h41 : (0 : Rat) <= 534*b^2*c^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (534 : Rat) by decide) (Rat.pow_nonneg (n := 2) hb)) (Rat.pow_nonneg (n := 2) hc))
  have h42 : (0 : Rat) <= 684*b^3*t := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (684 : Rat) by decide) (Rat.pow_nonneg (n := 3) hb)) ht)
  have h43 : (0 : Rat) <= 462*b^3*c := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (462 : Rat) by decide) (Rat.pow_nonneg (n := 3) hb)) hc)
  have h44 : (0 : Rat) <= 144*b^4 := (Rat.mul_nonneg (show 0 <= (144 : Rat) by decide) (Rat.pow_nonneg (n := 4) hb))
  have h45 : (0 : Rat) <= 84*a*c^2*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (84 : Rat) by decide) ha) (Rat.pow_nonneg (n := 2) hc)) ht)
  have h46 : (0 : Rat) <= 132*a*c^3 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (132 : Rat) by decide) ha) (Rat.pow_nonneg (n := 3) hc))
  have h47 : (0 : Rat) <= 48*a*b*t^2 := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (48 : Rat) by decide) ha) hb) (Rat.pow_nonneg (n := 2) ht))
  have h48 : (0 : Rat) <= 888*a*b*c*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (888 : Rat) by decide) ha) hb) hc) ht)
  have h49 : (0 : Rat) <= 858*a*b*c^2 := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (858 : Rat) by decide) ha) hb) (Rat.pow_nonneg (n := 2) hc))
  have h50 : (0 : Rat) <= 1140*a*b^2*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (1140 : Rat) by decide) ha) (Rat.pow_nonneg (n := 2) hb)) ht)
  have h51 : (0 : Rat) <= 1296*a*b^2*c := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (1296 : Rat) by decide) ha) (Rat.pow_nonneg (n := 2) hb)) hc)
  have h52 : (0 : Rat) <= 582*a*b^3 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (582 : Rat) by decide) ha) (Rat.pow_nonneg (n := 3) hb))
  have h53 : (0 : Rat) <= 84*a^2*c*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (84 : Rat) by decide) (Rat.pow_nonneg (n := 2) ha)) hc) ht)
  have h54 : (0 : Rat) <= 216*a^2*c^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (216 : Rat) by decide) (Rat.pow_nonneg (n := 2) ha)) (Rat.pow_nonneg (n := 2) hc))
  have h55 : (0 : Rat) <= 492*a^2*b*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (492 : Rat) by decide) (Rat.pow_nonneg (n := 2) ha)) hb) ht)
  have h56 : (0 : Rat) <= 990*a^2*b*c := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (990 : Rat) by decide) (Rat.pow_nonneg (n := 2) ha)) hb) hc)
  have h57 : (0 : Rat) <= 774*a^2*b^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (774 : Rat) by decide) (Rat.pow_nonneg (n := 2) ha)) (Rat.pow_nonneg (n := 2) hb))
  have h58 : (0 : Rat) <= 36*a^3*t := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (36 : Rat) by decide) (Rat.pow_nonneg (n := 3) ha)) ht)
  have h59 : (0 : Rat) <= 156*a^3*c := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (156 : Rat) by decide) (Rat.pow_nonneg (n := 3) ha)) hc)
  have h60 : (0 : Rat) <= 378*a^3*b := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (378 : Rat) by decide) (Rat.pow_nonneg (n := 3) ha)) hb)
  have h61 : (0 : Rat) <= 42*a^4 := (Rat.mul_nonneg (show 0 <= (42 : Rat) by decide) (Rat.pow_nonneg (n := 4) ha))
  have h62 : (0 : Rat) <= 3*c^5 := (Rat.mul_nonneg (show 0 <= (3 : Rat) by decide) (Rat.pow_nonneg (n := 5) hc))
  have h63 : (0 : Rat) <= 48*b*c^3*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (48 : Rat) by decide) hb) (Rat.pow_nonneg (n := 3) hc)) ht)
  have h64 : (0 : Rat) <= 42*b*c^4 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (42 : Rat) by decide) hb) (Rat.pow_nonneg (n := 4) hc))
  have h65 : (0 : Rat) <= 12*b^2*c*t^2 := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (12 : Rat) by decide) (Rat.pow_nonneg (n := 2) hb)) hc) (Rat.pow_nonneg (n := 2) ht))
  have h66 : (0 : Rat) <= 228*b^2*c^2*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (228 : Rat) by decide) (Rat.pow_nonneg (n := 2) hb)) (Rat.pow_nonneg (n := 2) hc)) ht)
  have h67 : (0 : Rat) <= 120*b^2*c^3 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (120 : Rat) by decide) (Rat.pow_nonneg (n := 2) hb)) (Rat.pow_nonneg (n := 3) hc))
  have h68 : (0 : Rat) <= 12*b^3*t^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (12 : Rat) by decide) (Rat.pow_nonneg (n := 3) hb)) (Rat.pow_nonneg (n := 2) ht))
  have h69 : (0 : Rat) <= 324*b^3*c*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (324 : Rat) by decide) (Rat.pow_nonneg (n := 3) hb)) hc) ht)
  have h70 : (0 : Rat) <= 138*b^3*c^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (138 : Rat) by decide) (Rat.pow_nonneg (n := 3) hb)) (Rat.pow_nonneg (n := 2) hc))
  have h71 : (0 : Rat) <= 144*b^4*t := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (144 : Rat) by decide) (Rat.pow_nonneg (n := 4) hb)) ht)
  have h72 : (0 : Rat) <= 69*b^4*c := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (69 : Rat) by decide) (Rat.pow_nonneg (n := 4) hb)) hc)
  have h73 : (0 : Rat) <= 12*b^5 := (Rat.mul_nonneg (show 0 <= (12 : Rat) by decide) (Rat.pow_nonneg (n := 5) hb))
  have h74 : (0 : Rat) <= 15*a*c^4 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (15 : Rat) by decide) ha) (Rat.pow_nonneg (n := 4) hc))
  have h75 : (0 : Rat) <= 132*a*b*c^2*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (132 : Rat) by decide) ha) hb) (Rat.pow_nonneg (n := 2) hc)) ht)
  have h76 : (0 : Rat) <= 180*a*b*c^3 := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (180 : Rat) by decide) ha) hb) (Rat.pow_nonneg (n := 3) hc))
  have h77 : (0 : Rat) <= 12*a*b^2*t^2 := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (12 : Rat) by decide) ha) (Rat.pow_nonneg (n := 2) hb)) (Rat.pow_nonneg (n := 2) ht))
  have h78 : (0 : Rat) <= 456*a*b^2*c*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (456 : Rat) by decide) ha) (Rat.pow_nonneg (n := 2) hb)) hc) ht)
  have h79 : (0 : Rat) <= 396*a*b^2*c^2 := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (396 : Rat) by decide) ha) (Rat.pow_nonneg (n := 2) hb)) (Rat.pow_nonneg (n := 2) hc))
  have h80 : (0 : Rat) <= 336*a*b^3*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (336 : Rat) by decide) ha) (Rat.pow_nonneg (n := 3) hb)) ht)
  have h81 : (0 : Rat) <= 312*a*b^3*c := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (312 : Rat) by decide) ha) (Rat.pow_nonneg (n := 3) hb)) hc)
  have h82 : (0 : Rat) <= 81*a*b^4 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (81 : Rat) by decide) ha) (Rat.pow_nonneg (n := 4) hb))
  have h83 : (0 : Rat) <= 30*a^2*c^3 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (30 : Rat) by decide) (Rat.pow_nonneg (n := 2) ha)) (Rat.pow_nonneg (n := 3) hc))
  have h84 : (0 : Rat) <= 132*a^2*b*c*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (132 : Rat) by decide) (Rat.pow_nonneg (n := 2) ha)) hb) hc) ht)
  have h85 : (0 : Rat) <= 288*a^2*b*c^2 := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (288 : Rat) by decide) (Rat.pow_nonneg (n := 2) ha)) hb) (Rat.pow_nonneg (n := 2) hc))
  have h86 : (0 : Rat) <= 240*a^2*b^2*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (240 : Rat) by decide) (Rat.pow_nonneg (n := 2) ha)) (Rat.pow_nonneg (n := 2) hb)) ht)
  have h87 : (0 : Rat) <= 432*a^2*b^2*c := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (432 : Rat) by decide) (Rat.pow_nonneg (n := 2) ha)) (Rat.pow_nonneg (n := 2) hb)) hc)
  have h88 : (0 : Rat) <= 174*a^2*b^3 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (174 : Rat) by decide) (Rat.pow_nonneg (n := 2) ha)) (Rat.pow_nonneg (n := 3) hb))
  have h89 : (0 : Rat) <= 30*a^3*c^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (30 : Rat) by decide) (Rat.pow_nonneg (n := 3) ha)) (Rat.pow_nonneg (n := 2) hc))
  have h90 : (0 : Rat) <= 48*a^3*b*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (48 : Rat) by decide) (Rat.pow_nonneg (n := 3) ha)) hb) ht)
  have h91 : (0 : Rat) <= 204*a^3*b*c := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (204 : Rat) by decide) (Rat.pow_nonneg (n := 3) ha)) hb) hc)
  have h92 : (0 : Rat) <= 156*a^3*b^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (156 : Rat) by decide) (Rat.pow_nonneg (n := 3) ha)) (Rat.pow_nonneg (n := 2) hb))
  have h93 : (0 : Rat) <= 15*a^4*c := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (15 : Rat) by decide) (Rat.pow_nonneg (n := 4) ha)) hc)
  have h94 : (0 : Rat) <= 54*a^4*b := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (54 : Rat) by decide) (Rat.pow_nonneg (n := 4) ha)) hb)
  have h95 : (0 : Rat) <= 3*a^5 := (Rat.mul_nonneg (show 0 <= (3 : Rat) by decide) (Rat.pow_nonneg (n := 5) ha))
  have h96 : (0 : Rat) <= 3*b*c^5 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (3 : Rat) by decide) hb) (Rat.pow_nonneg (n := 5) hc))
  have h97 : (0 : Rat) <= 12*b^2*c^3*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (12 : Rat) by decide) (Rat.pow_nonneg (n := 2) hb)) (Rat.pow_nonneg (n := 3) hc)) ht)
  have h98 : (0 : Rat) <= 12*b^2*c^4 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (12 : Rat) by decide) (Rat.pow_nonneg (n := 2) hb)) (Rat.pow_nonneg (n := 4) hc))
  have h99 : (0 : Rat) <= 36*b^3*c^2*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (36 : Rat) by decide) (Rat.pow_nonneg (n := 3) hb)) (Rat.pow_nonneg (n := 2) hc)) ht)
  have h100 : (0 : Rat) <= 18*b^3*c^3 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (18 : Rat) by decide) (Rat.pow_nonneg (n := 3) hb)) (Rat.pow_nonneg (n := 3) hc))
  have h101 : (0 : Rat) <= 36*b^4*c*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (36 : Rat) by decide) (Rat.pow_nonneg (n := 4) hb)) hc) ht)
  have h102 : (0 : Rat) <= 12*b^4*c^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (12 : Rat) by decide) (Rat.pow_nonneg (n := 4) hb)) (Rat.pow_nonneg (n := 2) hc))
  have h103 : (0 : Rat) <= 12*b^5*t := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (12 : Rat) by decide) (Rat.pow_nonneg (n := 5) hb)) ht)
  have h104 : (0 : Rat) <= 3*b^5*c := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (3 : Rat) by decide) (Rat.pow_nonneg (n := 5) hb)) hc)
  have h105 : (0 : Rat) <= 15*a*b*c^4 := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (15 : Rat) by decide) ha) hb) (Rat.pow_nonneg (n := 4) hc))
  have h106 : (0 : Rat) <= 36*a*b^2*c^2*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (36 : Rat) by decide) ha) (Rat.pow_nonneg (n := 2) hb)) (Rat.pow_nonneg (n := 2) hc)) ht)
  have h107 : (0 : Rat) <= 48*a*b^2*c^3 := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (48 : Rat) by decide) ha) (Rat.pow_nonneg (n := 2) hb)) (Rat.pow_nonneg (n := 3) hc))
  have h108 : (0 : Rat) <= 72*a*b^3*c*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (72 : Rat) by decide) ha) (Rat.pow_nonneg (n := 3) hb)) hc) ht)
  have h109 : (0 : Rat) <= 54*a*b^3*c^2 := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (54 : Rat) by decide) ha) (Rat.pow_nonneg (n := 3) hb)) (Rat.pow_nonneg (n := 2) hc))
  have h110 : (0 : Rat) <= 36*a*b^4*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (36 : Rat) by decide) ha) (Rat.pow_nonneg (n := 4) hb)) ht)
  have h111 : (0 : Rat) <= 24*a*b^4*c := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (24 : Rat) by decide) ha) (Rat.pow_nonneg (n := 4) hb)) hc)
  have h112 : (0 : Rat) <= 3*a*b^5 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (3 : Rat) by decide) ha) (Rat.pow_nonneg (n := 5) hb))
  have h113 : (0 : Rat) <= 30*a^2*b*c^3 := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (30 : Rat) by decide) (Rat.pow_nonneg (n := 2) ha)) hb) (Rat.pow_nonneg (n := 3) hc))
  have h114 : (0 : Rat) <= 36*a^2*b^2*c*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (36 : Rat) by decide) (Rat.pow_nonneg (n := 2) ha)) (Rat.pow_nonneg (n := 2) hb)) hc) ht)
  have h115 : (0 : Rat) <= 72*a^2*b^2*c^2 := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (72 : Rat) by decide) (Rat.pow_nonneg (n := 2) ha)) (Rat.pow_nonneg (n := 2) hb)) (Rat.pow_nonneg (n := 2) hc))
  have h116 : (0 : Rat) <= 36*a^2*b^3*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (36 : Rat) by decide) (Rat.pow_nonneg (n := 2) ha)) (Rat.pow_nonneg (n := 3) hb)) ht)
  have h117 : (0 : Rat) <= 54*a^2*b^3*c := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (54 : Rat) by decide) (Rat.pow_nonneg (n := 2) ha)) (Rat.pow_nonneg (n := 3) hb)) hc)
  have h118 : (0 : Rat) <= 12*a^2*b^4 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (12 : Rat) by decide) (Rat.pow_nonneg (n := 2) ha)) (Rat.pow_nonneg (n := 4) hb))
  have h119 : (0 : Rat) <= 30*a^3*b*c^2 := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (30 : Rat) by decide) (Rat.pow_nonneg (n := 3) ha)) hb) (Rat.pow_nonneg (n := 2) hc))
  have h120 : (0 : Rat) <= 12*a^3*b^2*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (12 : Rat) by decide) (Rat.pow_nonneg (n := 3) ha)) (Rat.pow_nonneg (n := 2) hb)) ht)
  have h121 : (0 : Rat) <= 48*a^3*b^2*c := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (48 : Rat) by decide) (Rat.pow_nonneg (n := 3) ha)) (Rat.pow_nonneg (n := 2) hb)) hc)
  have h122 : (0 : Rat) <= 18*a^3*b^3 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (18 : Rat) by decide) (Rat.pow_nonneg (n := 3) ha)) (Rat.pow_nonneg (n := 3) hb))
  have h123 : (0 : Rat) <= 15*a^4*b*c := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (15 : Rat) by decide) (Rat.pow_nonneg (n := 4) ha)) hb) hc)
  have h124 : (0 : Rat) <= 12*a^4*b^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (12 : Rat) by decide) (Rat.pow_nonneg (n := 4) ha)) (Rat.pow_nonneg (n := 2) hb))
  have h125 : (0 : Rat) <= 3*a^5*b := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (3 : Rat) by decide) (Rat.pow_nonneg (n := 5) ha)) hb)
  have hs0 := h0
  have hs1 := Rat.add_nonneg hs0 h1
  have hs2 := Rat.add_nonneg hs1 h2
  have hs3 := Rat.add_nonneg hs2 h3
  have hs4 := Rat.add_nonneg hs3 h4
  have hs5 := Rat.add_nonneg hs4 h5
  have hs6 := Rat.add_nonneg hs5 h6
  have hs7 := Rat.add_nonneg hs6 h7
  have hs8 := Rat.add_nonneg hs7 h8
  have hs9 := Rat.add_nonneg hs8 h9
  have hs10 := Rat.add_nonneg hs9 h10
  have hs11 := Rat.add_nonneg hs10 h11
  have hs12 := Rat.add_nonneg hs11 h12
  have hs13 := Rat.add_nonneg hs12 h13
  have hs14 := Rat.add_nonneg hs13 h14
  have hs15 := Rat.add_nonneg hs14 h15
  have hs16 := Rat.add_nonneg hs15 h16
  have hs17 := Rat.add_nonneg hs16 h17
  have hs18 := Rat.add_nonneg hs17 h18
  have hs19 := Rat.add_nonneg hs18 h19
  have hs20 := Rat.add_nonneg hs19 h20
  have hs21 := Rat.add_nonneg hs20 h21
  have hs22 := Rat.add_nonneg hs21 h22
  have hs23 := Rat.add_nonneg hs22 h23
  have hs24 := Rat.add_nonneg hs23 h24
  have hs25 := Rat.add_nonneg hs24 h25
  have hs26 := Rat.add_nonneg hs25 h26
  have hs27 := Rat.add_nonneg hs26 h27
  have hs28 := Rat.add_nonneg hs27 h28
  have hs29 := Rat.add_nonneg hs28 h29
  have hs30 := Rat.add_nonneg hs29 h30
  have hs31 := Rat.add_nonneg hs30 h31
  have hs32 := Rat.add_nonneg hs31 h32
  have hs33 := Rat.add_nonneg hs32 h33
  have hs34 := Rat.add_nonneg hs33 h34
  have hs35 := Rat.add_nonneg hs34 h35
  have hs36 := Rat.add_nonneg hs35 h36
  have hs37 := Rat.add_nonneg hs36 h37
  have hs38 := Rat.add_nonneg hs37 h38
  have hs39 := Rat.add_nonneg hs38 h39
  have hs40 := Rat.add_nonneg hs39 h40
  have hs41 := Rat.add_nonneg hs40 h41
  have hs42 := Rat.add_nonneg hs41 h42
  have hs43 := Rat.add_nonneg hs42 h43
  have hs44 := Rat.add_nonneg hs43 h44
  have hs45 := Rat.add_nonneg hs44 h45
  have hs46 := Rat.add_nonneg hs45 h46
  have hs47 := Rat.add_nonneg hs46 h47
  have hs48 := Rat.add_nonneg hs47 h48
  have hs49 := Rat.add_nonneg hs48 h49
  have hs50 := Rat.add_nonneg hs49 h50
  have hs51 := Rat.add_nonneg hs50 h51
  have hs52 := Rat.add_nonneg hs51 h52
  have hs53 := Rat.add_nonneg hs52 h53
  have hs54 := Rat.add_nonneg hs53 h54
  have hs55 := Rat.add_nonneg hs54 h55
  have hs56 := Rat.add_nonneg hs55 h56
  have hs57 := Rat.add_nonneg hs56 h57
  have hs58 := Rat.add_nonneg hs57 h58
  have hs59 := Rat.add_nonneg hs58 h59
  have hs60 := Rat.add_nonneg hs59 h60
  have hs61 := Rat.add_nonneg hs60 h61
  have hs62 := Rat.add_nonneg hs61 h62
  have hs63 := Rat.add_nonneg hs62 h63
  have hs64 := Rat.add_nonneg hs63 h64
  have hs65 := Rat.add_nonneg hs64 h65
  have hs66 := Rat.add_nonneg hs65 h66
  have hs67 := Rat.add_nonneg hs66 h67
  have hs68 := Rat.add_nonneg hs67 h68
  have hs69 := Rat.add_nonneg hs68 h69
  have hs70 := Rat.add_nonneg hs69 h70
  have hs71 := Rat.add_nonneg hs70 h71
  have hs72 := Rat.add_nonneg hs71 h72
  have hs73 := Rat.add_nonneg hs72 h73
  have hs74 := Rat.add_nonneg hs73 h74
  have hs75 := Rat.add_nonneg hs74 h75
  have hs76 := Rat.add_nonneg hs75 h76
  have hs77 := Rat.add_nonneg hs76 h77
  have hs78 := Rat.add_nonneg hs77 h78
  have hs79 := Rat.add_nonneg hs78 h79
  have hs80 := Rat.add_nonneg hs79 h80
  have hs81 := Rat.add_nonneg hs80 h81
  have hs82 := Rat.add_nonneg hs81 h82
  have hs83 := Rat.add_nonneg hs82 h83
  have hs84 := Rat.add_nonneg hs83 h84
  have hs85 := Rat.add_nonneg hs84 h85
  have hs86 := Rat.add_nonneg hs85 h86
  have hs87 := Rat.add_nonneg hs86 h87
  have hs88 := Rat.add_nonneg hs87 h88
  have hs89 := Rat.add_nonneg hs88 h89
  have hs90 := Rat.add_nonneg hs89 h90
  have hs91 := Rat.add_nonneg hs90 h91
  have hs92 := Rat.add_nonneg hs91 h92
  have hs93 := Rat.add_nonneg hs92 h93
  have hs94 := Rat.add_nonneg hs93 h94
  have hs95 := Rat.add_nonneg hs94 h95
  have hs96 := Rat.add_nonneg hs95 h96
  have hs97 := Rat.add_nonneg hs96 h97
  have hs98 := Rat.add_nonneg hs97 h98
  have hs99 := Rat.add_nonneg hs98 h99
  have hs100 := Rat.add_nonneg hs99 h100
  have hs101 := Rat.add_nonneg hs100 h101
  have hs102 := Rat.add_nonneg hs101 h102
  have hs103 := Rat.add_nonneg hs102 h103
  have hs104 := Rat.add_nonneg hs103 h104
  have hs105 := Rat.add_nonneg hs104 h105
  have hs106 := Rat.add_nonneg hs105 h106
  have hs107 := Rat.add_nonneg hs106 h107
  have hs108 := Rat.add_nonneg hs107 h108
  have hs109 := Rat.add_nonneg hs108 h109
  have hs110 := Rat.add_nonneg hs109 h110
  have hs111 := Rat.add_nonneg hs110 h111
  have hs112 := Rat.add_nonneg hs111 h112
  have hs113 := Rat.add_nonneg hs112 h113
  have hs114 := Rat.add_nonneg hs113 h114
  have hs115 := Rat.add_nonneg hs114 h115
  have hs116 := Rat.add_nonneg hs115 h116
  have hs117 := Rat.add_nonneg hs116 h117
  have hs118 := Rat.add_nonneg hs117 h118
  have hs119 := Rat.add_nonneg hs118 h119
  have hs120 := Rat.add_nonneg hs119 h120
  have hs121 := Rat.add_nonneg hs120 h121
  have hs122 := Rat.add_nonneg hs121 h122
  have hs123 := Rat.add_nonneg hs122 h123
  have hs124 := Rat.add_nonneg hs123 h124
  have hs125 := Rat.add_nonneg hs124 h125
  exact hs125

theorem identityA1 (a b c t : Rat) :
    P3 (2+b+a+c+2+t) (2+b+a+c) (1+b+a) (2+b) (2+t) (2+b+a+c) a = polyA1 a b c t := by
  unfold P3 I3 E3 H polyA1
  grind

theorem caseA1 (a b c t : Rat) (ha : 0 <= a) (hb : 0 <= b) (hc : 0 <= c) (ht : 0 <= t) :
    0 <= P3 (2+b+a+c+2+t) (2+b+a+c) (1+b+a) (2+b) (2+t) (2+b+a+c) a := by
  rw [identityA1]
  exact polyA1_nonneg a b c t ha hb hc ht

def polyA2 (a b c t : Rat) : Rat :=
  276 +
  774*c +
  762*b +
  669*c^2 +
  1725*b*c +
  663*b^2 +
  255*c^3 +
  1248*b*c^2 +
  1245*b^2*c +
  255*b^3 +
  45*c^4 +
  396*b*c^3 +
  702*b^2*c^2 +
  396*b^3*c +
  45*b^4 +
  3*c^5 +
  57*b*c^4 +
  156*b^2*c^3 +
  156*b^3*c^2 +
  57*b^4*c +
  3*b^5 +
  3*b*c^5 +
  12*b^2*c^4 +
  18*b^3*c^3 +
  12*b^4*c^2 +
  3*b^5*c
theorem polyA2_nonneg (a b c t : Rat) (ha : 0 <= a) (hb : 0 <= b) (hc : 0 <= c) (ht : 0 <= t) :
    0 <= polyA2 a b c t := by
  unfold polyA2
  have h0 : (0 : Rat) <= 276 := (show 0 <= (276 : Rat) by decide)
  have h1 : (0 : Rat) <= 774*c := (Rat.mul_nonneg (show 0 <= (774 : Rat) by decide) hc)
  have h2 : (0 : Rat) <= 762*b := (Rat.mul_nonneg (show 0 <= (762 : Rat) by decide) hb)
  have h3 : (0 : Rat) <= 669*c^2 := (Rat.mul_nonneg (show 0 <= (669 : Rat) by decide) (Rat.pow_nonneg (n := 2) hc))
  have h4 : (0 : Rat) <= 1725*b*c := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (1725 : Rat) by decide) hb) hc)
  have h5 : (0 : Rat) <= 663*b^2 := (Rat.mul_nonneg (show 0 <= (663 : Rat) by decide) (Rat.pow_nonneg (n := 2) hb))
  have h6 : (0 : Rat) <= 255*c^3 := (Rat.mul_nonneg (show 0 <= (255 : Rat) by decide) (Rat.pow_nonneg (n := 3) hc))
  have h7 : (0 : Rat) <= 1248*b*c^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (1248 : Rat) by decide) hb) (Rat.pow_nonneg (n := 2) hc))
  have h8 : (0 : Rat) <= 1245*b^2*c := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (1245 : Rat) by decide) (Rat.pow_nonneg (n := 2) hb)) hc)
  have h9 : (0 : Rat) <= 255*b^3 := (Rat.mul_nonneg (show 0 <= (255 : Rat) by decide) (Rat.pow_nonneg (n := 3) hb))
  have h10 : (0 : Rat) <= 45*c^4 := (Rat.mul_nonneg (show 0 <= (45 : Rat) by decide) (Rat.pow_nonneg (n := 4) hc))
  have h11 : (0 : Rat) <= 396*b*c^3 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (396 : Rat) by decide) hb) (Rat.pow_nonneg (n := 3) hc))
  have h12 : (0 : Rat) <= 702*b^2*c^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (702 : Rat) by decide) (Rat.pow_nonneg (n := 2) hb)) (Rat.pow_nonneg (n := 2) hc))
  have h13 : (0 : Rat) <= 396*b^3*c := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (396 : Rat) by decide) (Rat.pow_nonneg (n := 3) hb)) hc)
  have h14 : (0 : Rat) <= 45*b^4 := (Rat.mul_nonneg (show 0 <= (45 : Rat) by decide) (Rat.pow_nonneg (n := 4) hb))
  have h15 : (0 : Rat) <= 3*c^5 := (Rat.mul_nonneg (show 0 <= (3 : Rat) by decide) (Rat.pow_nonneg (n := 5) hc))
  have h16 : (0 : Rat) <= 57*b*c^4 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (57 : Rat) by decide) hb) (Rat.pow_nonneg (n := 4) hc))
  have h17 : (0 : Rat) <= 156*b^2*c^3 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (156 : Rat) by decide) (Rat.pow_nonneg (n := 2) hb)) (Rat.pow_nonneg (n := 3) hc))
  have h18 : (0 : Rat) <= 156*b^3*c^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (156 : Rat) by decide) (Rat.pow_nonneg (n := 3) hb)) (Rat.pow_nonneg (n := 2) hc))
  have h19 : (0 : Rat) <= 57*b^4*c := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (57 : Rat) by decide) (Rat.pow_nonneg (n := 4) hb)) hc)
  have h20 : (0 : Rat) <= 3*b^5 := (Rat.mul_nonneg (show 0 <= (3 : Rat) by decide) (Rat.pow_nonneg (n := 5) hb))
  have h21 : (0 : Rat) <= 3*b*c^5 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (3 : Rat) by decide) hb) (Rat.pow_nonneg (n := 5) hc))
  have h22 : (0 : Rat) <= 12*b^2*c^4 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (12 : Rat) by decide) (Rat.pow_nonneg (n := 2) hb)) (Rat.pow_nonneg (n := 4) hc))
  have h23 : (0 : Rat) <= 18*b^3*c^3 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (18 : Rat) by decide) (Rat.pow_nonneg (n := 3) hb)) (Rat.pow_nonneg (n := 3) hc))
  have h24 : (0 : Rat) <= 12*b^4*c^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (12 : Rat) by decide) (Rat.pow_nonneg (n := 4) hb)) (Rat.pow_nonneg (n := 2) hc))
  have h25 : (0 : Rat) <= 3*b^5*c := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (3 : Rat) by decide) (Rat.pow_nonneg (n := 5) hb)) hc)
  have hs0 := h0
  have hs1 := Rat.add_nonneg hs0 h1
  have hs2 := Rat.add_nonneg hs1 h2
  have hs3 := Rat.add_nonneg hs2 h3
  have hs4 := Rat.add_nonneg hs3 h4
  have hs5 := Rat.add_nonneg hs4 h5
  have hs6 := Rat.add_nonneg hs5 h6
  have hs7 := Rat.add_nonneg hs6 h7
  have hs8 := Rat.add_nonneg hs7 h8
  have hs9 := Rat.add_nonneg hs8 h9
  have hs10 := Rat.add_nonneg hs9 h10
  have hs11 := Rat.add_nonneg hs10 h11
  have hs12 := Rat.add_nonneg hs11 h12
  have hs13 := Rat.add_nonneg hs12 h13
  have hs14 := Rat.add_nonneg hs13 h14
  have hs15 := Rat.add_nonneg hs14 h15
  have hs16 := Rat.add_nonneg hs15 h16
  have hs17 := Rat.add_nonneg hs16 h17
  have hs18 := Rat.add_nonneg hs17 h18
  have hs19 := Rat.add_nonneg hs18 h19
  have hs20 := Rat.add_nonneg hs19 h20
  have hs21 := Rat.add_nonneg hs20 h21
  have hs22 := Rat.add_nonneg hs21 h22
  have hs23 := Rat.add_nonneg hs22 h23
  have hs24 := Rat.add_nonneg hs23 h24
  have hs25 := Rat.add_nonneg hs24 h25
  exact hs25

theorem identityA2 (a b c t : Rat) :
    P3 (3+b+c+1) (3+b+c) (1+b) (2+b) 1 (3+b+c) 0 = polyA2 a b c t := by
  unfold P3 I3 E3 H polyA2
  grind

theorem caseA2 (a b c t : Rat) (ha : 0 <= a) (hb : 0 <= b) (hc : 0 <= c) (ht : 0 <= t) :
    0 <= P3 (3+b+c+1) (3+b+c) (1+b) (2+b) 1 (3+b+c) 0 := by
  rw [identityA2]
  exact polyA2_nonneg a b c t ha hb hc ht

def polyB (a b c t : Rat) : Rat :=
  312 +
  408*t +
  492*c +
  840*b +
  504*a +
  72*t^2 +
  516*c*t +
  342*c^2 +
  1056*b*t +
  1182*b*c +
  840*b^2 +
  1152*a*t +
  738*a*c +
  1164*a*b +
  306*a^2 +
  36*c*t^2 +
  228*c^2*t +
  135*c^3 +
  132*b*t^2 +
  1134*b*c*t +
  717*b*c^2 +
  1026*b^2*t +
  987*b^2*c +
  405*b^3 +
  132*a*t^2 +
  1230*a*c*t +
  519*a*c^2 +
  2220*a*b*t +
  1464*a*b*c +
  903*a*b^2 +
  1242*a^2*t +
  465*a^2*c +
  582*a^2*b +
  84*a^3 +
  36*c^3*t +
  30*c^4 +
  48*b*c*t^2 +
  408*b*c^2*t +
  237*b*c^3 +
  72*b^2*t^2 +
  864*b^2*c*t +
  480*b^2*c^2 +
  492*b^3*t +
  369*b^3*c +
  96*b^4 +
  48*a*c*t^2 +
  432*a*c^2*t +
  207*a*c^3 +
  144*a*b*t^2 +
  1836*a*b*c*t +
  813*a*b*c^2 +
  1560*a*b^2*t +
  903*a*b^2*c +
  297*a*b^3 +
  72*a^2*t^2 +
  996*a^2*c*t +
  333*a^2*c^2 +
  1692*a^2*b*t +
  699*a^2*b*c +
  315*a^2*b^2 +
  624*a^3*t +
  165*a^3*c +
  123*a^3*b +
  9*a^4 +
  3*c^5 +
  48*b*c^3*t +
  42*b*c^4 +
  12*b^2*c*t^2 +
  216*b^2*c^2*t +
  117*b^2*c^3 +
  12*b^3*t^2 +
  288*b^3*c*t +
  129*b^3*c^2 +
  120*b^4*t +
  60*b^4*c +
  9*b^5 +
  48*a*c^3*t +
  42*a*c^4 +
  24*a*b*c*t^2 +
  444*a*b*c^2*t +
  225*a*b*c^3 +
  36*a*b^2*t^2 +
  888*a*b^2*c*t +
  360*a*b^2*c^2 +
  492*a*b^3*t +
  213*a*b^3*c +
  36*a*b^4 +
  12*a^2*c*t^2 +
  228*a^2*c^2*t +
  108*a^2*c^3 +
  36*a^2*b*t^2 +
  924*a^2*b*c*t +
  333*a^2*b*c^2 +
  768*a^2*b^2*t +
  279*a^2*b^2*c +
  54*a^2*b^3 +
  12*a^3*t^2 +
  324*a^3*c*t +
  102*a^3*c^2 +
  540*a^3*b*t +
  159*a^3*b*c +
  36*a^3*b^2 +
  144*a^4*t +
  33*a^4*c +
  9*a^4*b +
  3*b*c^5 +
  12*b^2*c^3*t +
  12*b^2*c^4 +
  36*b^3*c^2*t +
  18*b^3*c^3 +
  36*b^4*c*t +
  12*b^4*c^2 +
  12*b^5*t +
  3*b^5*c +
  3*a*c^5 +
  24*a*b*c^3*t +
  24*a*b*c^4 +
  108*a*b^2*c^2*t +
  54*a*b^2*c^3 +
  144*a*b^3*c*t +
  48*a*b^3*c^2 +
  60*a*b^4*t +
  15*a*b^4*c +
  12*a^2*c^3*t +
  12*a^2*c^4 +
  108*a^2*b*c^2*t +
  54*a^2*b*c^3 +
  216*a^2*b^2*c*t +
  72*a^2*b^2*c^2 +
  120*a^2*b^3*t +
  30*a^2*b^3*c +
  36*a^3*c^2*t +
  18*a^3*c^3 +
  144*a^3*b*c*t +
  48*a^3*b*c^2 +
  120*a^3*b^2*t +
  30*a^3*b^2*c +
  36*a^4*c*t +
  12*a^4*c^2 +
  60*a^4*b*t +
  15*a^4*b*c +
  12*a^5*t +
  3*a^5*c
theorem polyB_nonneg (a b c t : Rat) (ha : 0 <= a) (hb : 0 <= b) (hc : 0 <= c) (ht : 0 <= t) :
    0 <= polyB a b c t := by
  unfold polyB
  have h0 : (0 : Rat) <= 312 := (show 0 <= (312 : Rat) by decide)
  have h1 : (0 : Rat) <= 408*t := (Rat.mul_nonneg (show 0 <= (408 : Rat) by decide) ht)
  have h2 : (0 : Rat) <= 492*c := (Rat.mul_nonneg (show 0 <= (492 : Rat) by decide) hc)
  have h3 : (0 : Rat) <= 840*b := (Rat.mul_nonneg (show 0 <= (840 : Rat) by decide) hb)
  have h4 : (0 : Rat) <= 504*a := (Rat.mul_nonneg (show 0 <= (504 : Rat) by decide) ha)
  have h5 : (0 : Rat) <= 72*t^2 := (Rat.mul_nonneg (show 0 <= (72 : Rat) by decide) (Rat.pow_nonneg (n := 2) ht))
  have h6 : (0 : Rat) <= 516*c*t := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (516 : Rat) by decide) hc) ht)
  have h7 : (0 : Rat) <= 342*c^2 := (Rat.mul_nonneg (show 0 <= (342 : Rat) by decide) (Rat.pow_nonneg (n := 2) hc))
  have h8 : (0 : Rat) <= 1056*b*t := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (1056 : Rat) by decide) hb) ht)
  have h9 : (0 : Rat) <= 1182*b*c := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (1182 : Rat) by decide) hb) hc)
  have h10 : (0 : Rat) <= 840*b^2 := (Rat.mul_nonneg (show 0 <= (840 : Rat) by decide) (Rat.pow_nonneg (n := 2) hb))
  have h11 : (0 : Rat) <= 1152*a*t := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (1152 : Rat) by decide) ha) ht)
  have h12 : (0 : Rat) <= 738*a*c := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (738 : Rat) by decide) ha) hc)
  have h13 : (0 : Rat) <= 1164*a*b := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (1164 : Rat) by decide) ha) hb)
  have h14 : (0 : Rat) <= 306*a^2 := (Rat.mul_nonneg (show 0 <= (306 : Rat) by decide) (Rat.pow_nonneg (n := 2) ha))
  have h15 : (0 : Rat) <= 36*c*t^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (36 : Rat) by decide) hc) (Rat.pow_nonneg (n := 2) ht))
  have h16 : (0 : Rat) <= 228*c^2*t := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (228 : Rat) by decide) (Rat.pow_nonneg (n := 2) hc)) ht)
  have h17 : (0 : Rat) <= 135*c^3 := (Rat.mul_nonneg (show 0 <= (135 : Rat) by decide) (Rat.pow_nonneg (n := 3) hc))
  have h18 : (0 : Rat) <= 132*b*t^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (132 : Rat) by decide) hb) (Rat.pow_nonneg (n := 2) ht))
  have h19 : (0 : Rat) <= 1134*b*c*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (1134 : Rat) by decide) hb) hc) ht)
  have h20 : (0 : Rat) <= 717*b*c^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (717 : Rat) by decide) hb) (Rat.pow_nonneg (n := 2) hc))
  have h21 : (0 : Rat) <= 1026*b^2*t := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (1026 : Rat) by decide) (Rat.pow_nonneg (n := 2) hb)) ht)
  have h22 : (0 : Rat) <= 987*b^2*c := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (987 : Rat) by decide) (Rat.pow_nonneg (n := 2) hb)) hc)
  have h23 : (0 : Rat) <= 405*b^3 := (Rat.mul_nonneg (show 0 <= (405 : Rat) by decide) (Rat.pow_nonneg (n := 3) hb))
  have h24 : (0 : Rat) <= 132*a*t^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (132 : Rat) by decide) ha) (Rat.pow_nonneg (n := 2) ht))
  have h25 : (0 : Rat) <= 1230*a*c*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (1230 : Rat) by decide) ha) hc) ht)
  have h26 : (0 : Rat) <= 519*a*c^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (519 : Rat) by decide) ha) (Rat.pow_nonneg (n := 2) hc))
  have h27 : (0 : Rat) <= 2220*a*b*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (2220 : Rat) by decide) ha) hb) ht)
  have h28 : (0 : Rat) <= 1464*a*b*c := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (1464 : Rat) by decide) ha) hb) hc)
  have h29 : (0 : Rat) <= 903*a*b^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (903 : Rat) by decide) ha) (Rat.pow_nonneg (n := 2) hb))
  have h30 : (0 : Rat) <= 1242*a^2*t := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (1242 : Rat) by decide) (Rat.pow_nonneg (n := 2) ha)) ht)
  have h31 : (0 : Rat) <= 465*a^2*c := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (465 : Rat) by decide) (Rat.pow_nonneg (n := 2) ha)) hc)
  have h32 : (0 : Rat) <= 582*a^2*b := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (582 : Rat) by decide) (Rat.pow_nonneg (n := 2) ha)) hb)
  have h33 : (0 : Rat) <= 84*a^3 := (Rat.mul_nonneg (show 0 <= (84 : Rat) by decide) (Rat.pow_nonneg (n := 3) ha))
  have h34 : (0 : Rat) <= 36*c^3*t := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (36 : Rat) by decide) (Rat.pow_nonneg (n := 3) hc)) ht)
  have h35 : (0 : Rat) <= 30*c^4 := (Rat.mul_nonneg (show 0 <= (30 : Rat) by decide) (Rat.pow_nonneg (n := 4) hc))
  have h36 : (0 : Rat) <= 48*b*c*t^2 := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (48 : Rat) by decide) hb) hc) (Rat.pow_nonneg (n := 2) ht))
  have h37 : (0 : Rat) <= 408*b*c^2*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (408 : Rat) by decide) hb) (Rat.pow_nonneg (n := 2) hc)) ht)
  have h38 : (0 : Rat) <= 237*b*c^3 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (237 : Rat) by decide) hb) (Rat.pow_nonneg (n := 3) hc))
  have h39 : (0 : Rat) <= 72*b^2*t^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (72 : Rat) by decide) (Rat.pow_nonneg (n := 2) hb)) (Rat.pow_nonneg (n := 2) ht))
  have h40 : (0 : Rat) <= 864*b^2*c*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (864 : Rat) by decide) (Rat.pow_nonneg (n := 2) hb)) hc) ht)
  have h41 : (0 : Rat) <= 480*b^2*c^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (480 : Rat) by decide) (Rat.pow_nonneg (n := 2) hb)) (Rat.pow_nonneg (n := 2) hc))
  have h42 : (0 : Rat) <= 492*b^3*t := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (492 : Rat) by decide) (Rat.pow_nonneg (n := 3) hb)) ht)
  have h43 : (0 : Rat) <= 369*b^3*c := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (369 : Rat) by decide) (Rat.pow_nonneg (n := 3) hb)) hc)
  have h44 : (0 : Rat) <= 96*b^4 := (Rat.mul_nonneg (show 0 <= (96 : Rat) by decide) (Rat.pow_nonneg (n := 4) hb))
  have h45 : (0 : Rat) <= 48*a*c*t^2 := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (48 : Rat) by decide) ha) hc) (Rat.pow_nonneg (n := 2) ht))
  have h46 : (0 : Rat) <= 432*a*c^2*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (432 : Rat) by decide) ha) (Rat.pow_nonneg (n := 2) hc)) ht)
  have h47 : (0 : Rat) <= 207*a*c^3 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (207 : Rat) by decide) ha) (Rat.pow_nonneg (n := 3) hc))
  have h48 : (0 : Rat) <= 144*a*b*t^2 := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (144 : Rat) by decide) ha) hb) (Rat.pow_nonneg (n := 2) ht))
  have h49 : (0 : Rat) <= 1836*a*b*c*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (1836 : Rat) by decide) ha) hb) hc) ht)
  have h50 : (0 : Rat) <= 813*a*b*c^2 := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (813 : Rat) by decide) ha) hb) (Rat.pow_nonneg (n := 2) hc))
  have h51 : (0 : Rat) <= 1560*a*b^2*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (1560 : Rat) by decide) ha) (Rat.pow_nonneg (n := 2) hb)) ht)
  have h52 : (0 : Rat) <= 903*a*b^2*c := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (903 : Rat) by decide) ha) (Rat.pow_nonneg (n := 2) hb)) hc)
  have h53 : (0 : Rat) <= 297*a*b^3 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (297 : Rat) by decide) ha) (Rat.pow_nonneg (n := 3) hb))
  have h54 : (0 : Rat) <= 72*a^2*t^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (72 : Rat) by decide) (Rat.pow_nonneg (n := 2) ha)) (Rat.pow_nonneg (n := 2) ht))
  have h55 : (0 : Rat) <= 996*a^2*c*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (996 : Rat) by decide) (Rat.pow_nonneg (n := 2) ha)) hc) ht)
  have h56 : (0 : Rat) <= 333*a^2*c^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (333 : Rat) by decide) (Rat.pow_nonneg (n := 2) ha)) (Rat.pow_nonneg (n := 2) hc))
  have h57 : (0 : Rat) <= 1692*a^2*b*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (1692 : Rat) by decide) (Rat.pow_nonneg (n := 2) ha)) hb) ht)
  have h58 : (0 : Rat) <= 699*a^2*b*c := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (699 : Rat) by decide) (Rat.pow_nonneg (n := 2) ha)) hb) hc)
  have h59 : (0 : Rat) <= 315*a^2*b^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (315 : Rat) by decide) (Rat.pow_nonneg (n := 2) ha)) (Rat.pow_nonneg (n := 2) hb))
  have h60 : (0 : Rat) <= 624*a^3*t := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (624 : Rat) by decide) (Rat.pow_nonneg (n := 3) ha)) ht)
  have h61 : (0 : Rat) <= 165*a^3*c := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (165 : Rat) by decide) (Rat.pow_nonneg (n := 3) ha)) hc)
  have h62 : (0 : Rat) <= 123*a^3*b := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (123 : Rat) by decide) (Rat.pow_nonneg (n := 3) ha)) hb)
  have h63 : (0 : Rat) <= 9*a^4 := (Rat.mul_nonneg (show 0 <= (9 : Rat) by decide) (Rat.pow_nonneg (n := 4) ha))
  have h64 : (0 : Rat) <= 3*c^5 := (Rat.mul_nonneg (show 0 <= (3 : Rat) by decide) (Rat.pow_nonneg (n := 5) hc))
  have h65 : (0 : Rat) <= 48*b*c^3*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (48 : Rat) by decide) hb) (Rat.pow_nonneg (n := 3) hc)) ht)
  have h66 : (0 : Rat) <= 42*b*c^4 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (42 : Rat) by decide) hb) (Rat.pow_nonneg (n := 4) hc))
  have h67 : (0 : Rat) <= 12*b^2*c*t^2 := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (12 : Rat) by decide) (Rat.pow_nonneg (n := 2) hb)) hc) (Rat.pow_nonneg (n := 2) ht))
  have h68 : (0 : Rat) <= 216*b^2*c^2*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (216 : Rat) by decide) (Rat.pow_nonneg (n := 2) hb)) (Rat.pow_nonneg (n := 2) hc)) ht)
  have h69 : (0 : Rat) <= 117*b^2*c^3 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (117 : Rat) by decide) (Rat.pow_nonneg (n := 2) hb)) (Rat.pow_nonneg (n := 3) hc))
  have h70 : (0 : Rat) <= 12*b^3*t^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (12 : Rat) by decide) (Rat.pow_nonneg (n := 3) hb)) (Rat.pow_nonneg (n := 2) ht))
  have h71 : (0 : Rat) <= 288*b^3*c*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (288 : Rat) by decide) (Rat.pow_nonneg (n := 3) hb)) hc) ht)
  have h72 : (0 : Rat) <= 129*b^3*c^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (129 : Rat) by decide) (Rat.pow_nonneg (n := 3) hb)) (Rat.pow_nonneg (n := 2) hc))
  have h73 : (0 : Rat) <= 120*b^4*t := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (120 : Rat) by decide) (Rat.pow_nonneg (n := 4) hb)) ht)
  have h74 : (0 : Rat) <= 60*b^4*c := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (60 : Rat) by decide) (Rat.pow_nonneg (n := 4) hb)) hc)
  have h75 : (0 : Rat) <= 9*b^5 := (Rat.mul_nonneg (show 0 <= (9 : Rat) by decide) (Rat.pow_nonneg (n := 5) hb))
  have h76 : (0 : Rat) <= 48*a*c^3*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (48 : Rat) by decide) ha) (Rat.pow_nonneg (n := 3) hc)) ht)
  have h77 : (0 : Rat) <= 42*a*c^4 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (42 : Rat) by decide) ha) (Rat.pow_nonneg (n := 4) hc))
  have h78 : (0 : Rat) <= 24*a*b*c*t^2 := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (24 : Rat) by decide) ha) hb) hc) (Rat.pow_nonneg (n := 2) ht))
  have h79 : (0 : Rat) <= 444*a*b*c^2*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (444 : Rat) by decide) ha) hb) (Rat.pow_nonneg (n := 2) hc)) ht)
  have h80 : (0 : Rat) <= 225*a*b*c^3 := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (225 : Rat) by decide) ha) hb) (Rat.pow_nonneg (n := 3) hc))
  have h81 : (0 : Rat) <= 36*a*b^2*t^2 := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (36 : Rat) by decide) ha) (Rat.pow_nonneg (n := 2) hb)) (Rat.pow_nonneg (n := 2) ht))
  have h82 : (0 : Rat) <= 888*a*b^2*c*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (888 : Rat) by decide) ha) (Rat.pow_nonneg (n := 2) hb)) hc) ht)
  have h83 : (0 : Rat) <= 360*a*b^2*c^2 := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (360 : Rat) by decide) ha) (Rat.pow_nonneg (n := 2) hb)) (Rat.pow_nonneg (n := 2) hc))
  have h84 : (0 : Rat) <= 492*a*b^3*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (492 : Rat) by decide) ha) (Rat.pow_nonneg (n := 3) hb)) ht)
  have h85 : (0 : Rat) <= 213*a*b^3*c := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (213 : Rat) by decide) ha) (Rat.pow_nonneg (n := 3) hb)) hc)
  have h86 : (0 : Rat) <= 36*a*b^4 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (36 : Rat) by decide) ha) (Rat.pow_nonneg (n := 4) hb))
  have h87 : (0 : Rat) <= 12*a^2*c*t^2 := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (12 : Rat) by decide) (Rat.pow_nonneg (n := 2) ha)) hc) (Rat.pow_nonneg (n := 2) ht))
  have h88 : (0 : Rat) <= 228*a^2*c^2*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (228 : Rat) by decide) (Rat.pow_nonneg (n := 2) ha)) (Rat.pow_nonneg (n := 2) hc)) ht)
  have h89 : (0 : Rat) <= 108*a^2*c^3 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (108 : Rat) by decide) (Rat.pow_nonneg (n := 2) ha)) (Rat.pow_nonneg (n := 3) hc))
  have h90 : (0 : Rat) <= 36*a^2*b*t^2 := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (36 : Rat) by decide) (Rat.pow_nonneg (n := 2) ha)) hb) (Rat.pow_nonneg (n := 2) ht))
  have h91 : (0 : Rat) <= 924*a^2*b*c*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (924 : Rat) by decide) (Rat.pow_nonneg (n := 2) ha)) hb) hc) ht)
  have h92 : (0 : Rat) <= 333*a^2*b*c^2 := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (333 : Rat) by decide) (Rat.pow_nonneg (n := 2) ha)) hb) (Rat.pow_nonneg (n := 2) hc))
  have h93 : (0 : Rat) <= 768*a^2*b^2*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (768 : Rat) by decide) (Rat.pow_nonneg (n := 2) ha)) (Rat.pow_nonneg (n := 2) hb)) ht)
  have h94 : (0 : Rat) <= 279*a^2*b^2*c := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (279 : Rat) by decide) (Rat.pow_nonneg (n := 2) ha)) (Rat.pow_nonneg (n := 2) hb)) hc)
  have h95 : (0 : Rat) <= 54*a^2*b^3 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (54 : Rat) by decide) (Rat.pow_nonneg (n := 2) ha)) (Rat.pow_nonneg (n := 3) hb))
  have h96 : (0 : Rat) <= 12*a^3*t^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (12 : Rat) by decide) (Rat.pow_nonneg (n := 3) ha)) (Rat.pow_nonneg (n := 2) ht))
  have h97 : (0 : Rat) <= 324*a^3*c*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (324 : Rat) by decide) (Rat.pow_nonneg (n := 3) ha)) hc) ht)
  have h98 : (0 : Rat) <= 102*a^3*c^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (102 : Rat) by decide) (Rat.pow_nonneg (n := 3) ha)) (Rat.pow_nonneg (n := 2) hc))
  have h99 : (0 : Rat) <= 540*a^3*b*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (540 : Rat) by decide) (Rat.pow_nonneg (n := 3) ha)) hb) ht)
  have h100 : (0 : Rat) <= 159*a^3*b*c := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (159 : Rat) by decide) (Rat.pow_nonneg (n := 3) ha)) hb) hc)
  have h101 : (0 : Rat) <= 36*a^3*b^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (36 : Rat) by decide) (Rat.pow_nonneg (n := 3) ha)) (Rat.pow_nonneg (n := 2) hb))
  have h102 : (0 : Rat) <= 144*a^4*t := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (144 : Rat) by decide) (Rat.pow_nonneg (n := 4) ha)) ht)
  have h103 : (0 : Rat) <= 33*a^4*c := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (33 : Rat) by decide) (Rat.pow_nonneg (n := 4) ha)) hc)
  have h104 : (0 : Rat) <= 9*a^4*b := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (9 : Rat) by decide) (Rat.pow_nonneg (n := 4) ha)) hb)
  have h105 : (0 : Rat) <= 3*b*c^5 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (3 : Rat) by decide) hb) (Rat.pow_nonneg (n := 5) hc))
  have h106 : (0 : Rat) <= 12*b^2*c^3*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (12 : Rat) by decide) (Rat.pow_nonneg (n := 2) hb)) (Rat.pow_nonneg (n := 3) hc)) ht)
  have h107 : (0 : Rat) <= 12*b^2*c^4 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (12 : Rat) by decide) (Rat.pow_nonneg (n := 2) hb)) (Rat.pow_nonneg (n := 4) hc))
  have h108 : (0 : Rat) <= 36*b^3*c^2*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (36 : Rat) by decide) (Rat.pow_nonneg (n := 3) hb)) (Rat.pow_nonneg (n := 2) hc)) ht)
  have h109 : (0 : Rat) <= 18*b^3*c^3 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (18 : Rat) by decide) (Rat.pow_nonneg (n := 3) hb)) (Rat.pow_nonneg (n := 3) hc))
  have h110 : (0 : Rat) <= 36*b^4*c*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (36 : Rat) by decide) (Rat.pow_nonneg (n := 4) hb)) hc) ht)
  have h111 : (0 : Rat) <= 12*b^4*c^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (12 : Rat) by decide) (Rat.pow_nonneg (n := 4) hb)) (Rat.pow_nonneg (n := 2) hc))
  have h112 : (0 : Rat) <= 12*b^5*t := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (12 : Rat) by decide) (Rat.pow_nonneg (n := 5) hb)) ht)
  have h113 : (0 : Rat) <= 3*b^5*c := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (3 : Rat) by decide) (Rat.pow_nonneg (n := 5) hb)) hc)
  have h114 : (0 : Rat) <= 3*a*c^5 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (3 : Rat) by decide) ha) (Rat.pow_nonneg (n := 5) hc))
  have h115 : (0 : Rat) <= 24*a*b*c^3*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (24 : Rat) by decide) ha) hb) (Rat.pow_nonneg (n := 3) hc)) ht)
  have h116 : (0 : Rat) <= 24*a*b*c^4 := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (24 : Rat) by decide) ha) hb) (Rat.pow_nonneg (n := 4) hc))
  have h117 : (0 : Rat) <= 108*a*b^2*c^2*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (108 : Rat) by decide) ha) (Rat.pow_nonneg (n := 2) hb)) (Rat.pow_nonneg (n := 2) hc)) ht)
  have h118 : (0 : Rat) <= 54*a*b^2*c^3 := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (54 : Rat) by decide) ha) (Rat.pow_nonneg (n := 2) hb)) (Rat.pow_nonneg (n := 3) hc))
  have h119 : (0 : Rat) <= 144*a*b^3*c*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (144 : Rat) by decide) ha) (Rat.pow_nonneg (n := 3) hb)) hc) ht)
  have h120 : (0 : Rat) <= 48*a*b^3*c^2 := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (48 : Rat) by decide) ha) (Rat.pow_nonneg (n := 3) hb)) (Rat.pow_nonneg (n := 2) hc))
  have h121 : (0 : Rat) <= 60*a*b^4*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (60 : Rat) by decide) ha) (Rat.pow_nonneg (n := 4) hb)) ht)
  have h122 : (0 : Rat) <= 15*a*b^4*c := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (15 : Rat) by decide) ha) (Rat.pow_nonneg (n := 4) hb)) hc)
  have h123 : (0 : Rat) <= 12*a^2*c^3*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (12 : Rat) by decide) (Rat.pow_nonneg (n := 2) ha)) (Rat.pow_nonneg (n := 3) hc)) ht)
  have h124 : (0 : Rat) <= 12*a^2*c^4 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (12 : Rat) by decide) (Rat.pow_nonneg (n := 2) ha)) (Rat.pow_nonneg (n := 4) hc))
  have h125 : (0 : Rat) <= 108*a^2*b*c^2*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (108 : Rat) by decide) (Rat.pow_nonneg (n := 2) ha)) hb) (Rat.pow_nonneg (n := 2) hc)) ht)
  have h126 : (0 : Rat) <= 54*a^2*b*c^3 := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (54 : Rat) by decide) (Rat.pow_nonneg (n := 2) ha)) hb) (Rat.pow_nonneg (n := 3) hc))
  have h127 : (0 : Rat) <= 216*a^2*b^2*c*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (216 : Rat) by decide) (Rat.pow_nonneg (n := 2) ha)) (Rat.pow_nonneg (n := 2) hb)) hc) ht)
  have h128 : (0 : Rat) <= 72*a^2*b^2*c^2 := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (72 : Rat) by decide) (Rat.pow_nonneg (n := 2) ha)) (Rat.pow_nonneg (n := 2) hb)) (Rat.pow_nonneg (n := 2) hc))
  have h129 : (0 : Rat) <= 120*a^2*b^3*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (120 : Rat) by decide) (Rat.pow_nonneg (n := 2) ha)) (Rat.pow_nonneg (n := 3) hb)) ht)
  have h130 : (0 : Rat) <= 30*a^2*b^3*c := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (30 : Rat) by decide) (Rat.pow_nonneg (n := 2) ha)) (Rat.pow_nonneg (n := 3) hb)) hc)
  have h131 : (0 : Rat) <= 36*a^3*c^2*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (36 : Rat) by decide) (Rat.pow_nonneg (n := 3) ha)) (Rat.pow_nonneg (n := 2) hc)) ht)
  have h132 : (0 : Rat) <= 18*a^3*c^3 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (18 : Rat) by decide) (Rat.pow_nonneg (n := 3) ha)) (Rat.pow_nonneg (n := 3) hc))
  have h133 : (0 : Rat) <= 144*a^3*b*c*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (144 : Rat) by decide) (Rat.pow_nonneg (n := 3) ha)) hb) hc) ht)
  have h134 : (0 : Rat) <= 48*a^3*b*c^2 := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (48 : Rat) by decide) (Rat.pow_nonneg (n := 3) ha)) hb) (Rat.pow_nonneg (n := 2) hc))
  have h135 : (0 : Rat) <= 120*a^3*b^2*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (120 : Rat) by decide) (Rat.pow_nonneg (n := 3) ha)) (Rat.pow_nonneg (n := 2) hb)) ht)
  have h136 : (0 : Rat) <= 30*a^3*b^2*c := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (30 : Rat) by decide) (Rat.pow_nonneg (n := 3) ha)) (Rat.pow_nonneg (n := 2) hb)) hc)
  have h137 : (0 : Rat) <= 36*a^4*c*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (36 : Rat) by decide) (Rat.pow_nonneg (n := 4) ha)) hc) ht)
  have h138 : (0 : Rat) <= 12*a^4*c^2 := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (12 : Rat) by decide) (Rat.pow_nonneg (n := 4) ha)) (Rat.pow_nonneg (n := 2) hc))
  have h139 : (0 : Rat) <= 60*a^4*b*t := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (60 : Rat) by decide) (Rat.pow_nonneg (n := 4) ha)) hb) ht)
  have h140 : (0 : Rat) <= 15*a^4*b*c := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (15 : Rat) by decide) (Rat.pow_nonneg (n := 4) ha)) hb) hc)
  have h141 : (0 : Rat) <= 12*a^5*t := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (12 : Rat) by decide) (Rat.pow_nonneg (n := 5) ha)) ht)
  have h142 : (0 : Rat) <= 3*a^5*c := (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= (3 : Rat) by decide) (Rat.pow_nonneg (n := 5) ha)) hc)
  have hs0 := h0
  have hs1 := Rat.add_nonneg hs0 h1
  have hs2 := Rat.add_nonneg hs1 h2
  have hs3 := Rat.add_nonneg hs2 h3
  have hs4 := Rat.add_nonneg hs3 h4
  have hs5 := Rat.add_nonneg hs4 h5
  have hs6 := Rat.add_nonneg hs5 h6
  have hs7 := Rat.add_nonneg hs6 h7
  have hs8 := Rat.add_nonneg hs7 h8
  have hs9 := Rat.add_nonneg hs8 h9
  have hs10 := Rat.add_nonneg hs9 h10
  have hs11 := Rat.add_nonneg hs10 h11
  have hs12 := Rat.add_nonneg hs11 h12
  have hs13 := Rat.add_nonneg hs12 h13
  have hs14 := Rat.add_nonneg hs13 h14
  have hs15 := Rat.add_nonneg hs14 h15
  have hs16 := Rat.add_nonneg hs15 h16
  have hs17 := Rat.add_nonneg hs16 h17
  have hs18 := Rat.add_nonneg hs17 h18
  have hs19 := Rat.add_nonneg hs18 h19
  have hs20 := Rat.add_nonneg hs19 h20
  have hs21 := Rat.add_nonneg hs20 h21
  have hs22 := Rat.add_nonneg hs21 h22
  have hs23 := Rat.add_nonneg hs22 h23
  have hs24 := Rat.add_nonneg hs23 h24
  have hs25 := Rat.add_nonneg hs24 h25
  have hs26 := Rat.add_nonneg hs25 h26
  have hs27 := Rat.add_nonneg hs26 h27
  have hs28 := Rat.add_nonneg hs27 h28
  have hs29 := Rat.add_nonneg hs28 h29
  have hs30 := Rat.add_nonneg hs29 h30
  have hs31 := Rat.add_nonneg hs30 h31
  have hs32 := Rat.add_nonneg hs31 h32
  have hs33 := Rat.add_nonneg hs32 h33
  have hs34 := Rat.add_nonneg hs33 h34
  have hs35 := Rat.add_nonneg hs34 h35
  have hs36 := Rat.add_nonneg hs35 h36
  have hs37 := Rat.add_nonneg hs36 h37
  have hs38 := Rat.add_nonneg hs37 h38
  have hs39 := Rat.add_nonneg hs38 h39
  have hs40 := Rat.add_nonneg hs39 h40
  have hs41 := Rat.add_nonneg hs40 h41
  have hs42 := Rat.add_nonneg hs41 h42
  have hs43 := Rat.add_nonneg hs42 h43
  have hs44 := Rat.add_nonneg hs43 h44
  have hs45 := Rat.add_nonneg hs44 h45
  have hs46 := Rat.add_nonneg hs45 h46
  have hs47 := Rat.add_nonneg hs46 h47
  have hs48 := Rat.add_nonneg hs47 h48
  have hs49 := Rat.add_nonneg hs48 h49
  have hs50 := Rat.add_nonneg hs49 h50
  have hs51 := Rat.add_nonneg hs50 h51
  have hs52 := Rat.add_nonneg hs51 h52
  have hs53 := Rat.add_nonneg hs52 h53
  have hs54 := Rat.add_nonneg hs53 h54
  have hs55 := Rat.add_nonneg hs54 h55
  have hs56 := Rat.add_nonneg hs55 h56
  have hs57 := Rat.add_nonneg hs56 h57
  have hs58 := Rat.add_nonneg hs57 h58
  have hs59 := Rat.add_nonneg hs58 h59
  have hs60 := Rat.add_nonneg hs59 h60
  have hs61 := Rat.add_nonneg hs60 h61
  have hs62 := Rat.add_nonneg hs61 h62
  have hs63 := Rat.add_nonneg hs62 h63
  have hs64 := Rat.add_nonneg hs63 h64
  have hs65 := Rat.add_nonneg hs64 h65
  have hs66 := Rat.add_nonneg hs65 h66
  have hs67 := Rat.add_nonneg hs66 h67
  have hs68 := Rat.add_nonneg hs67 h68
  have hs69 := Rat.add_nonneg hs68 h69
  have hs70 := Rat.add_nonneg hs69 h70
  have hs71 := Rat.add_nonneg hs70 h71
  have hs72 := Rat.add_nonneg hs71 h72
  have hs73 := Rat.add_nonneg hs72 h73
  have hs74 := Rat.add_nonneg hs73 h74
  have hs75 := Rat.add_nonneg hs74 h75
  have hs76 := Rat.add_nonneg hs75 h76
  have hs77 := Rat.add_nonneg hs76 h77
  have hs78 := Rat.add_nonneg hs77 h78
  have hs79 := Rat.add_nonneg hs78 h79
  have hs80 := Rat.add_nonneg hs79 h80
  have hs81 := Rat.add_nonneg hs80 h81
  have hs82 := Rat.add_nonneg hs81 h82
  have hs83 := Rat.add_nonneg hs82 h83
  have hs84 := Rat.add_nonneg hs83 h84
  have hs85 := Rat.add_nonneg hs84 h85
  have hs86 := Rat.add_nonneg hs85 h86
  have hs87 := Rat.add_nonneg hs86 h87
  have hs88 := Rat.add_nonneg hs87 h88
  have hs89 := Rat.add_nonneg hs88 h89
  have hs90 := Rat.add_nonneg hs89 h90
  have hs91 := Rat.add_nonneg hs90 h91
  have hs92 := Rat.add_nonneg hs91 h92
  have hs93 := Rat.add_nonneg hs92 h93
  have hs94 := Rat.add_nonneg hs93 h94
  have hs95 := Rat.add_nonneg hs94 h95
  have hs96 := Rat.add_nonneg hs95 h96
  have hs97 := Rat.add_nonneg hs96 h97
  have hs98 := Rat.add_nonneg hs97 h98
  have hs99 := Rat.add_nonneg hs98 h99
  have hs100 := Rat.add_nonneg hs99 h100
  have hs101 := Rat.add_nonneg hs100 h101
  have hs102 := Rat.add_nonneg hs101 h102
  have hs103 := Rat.add_nonneg hs102 h103
  have hs104 := Rat.add_nonneg hs103 h104
  have hs105 := Rat.add_nonneg hs104 h105
  have hs106 := Rat.add_nonneg hs105 h106
  have hs107 := Rat.add_nonneg hs106 h107
  have hs108 := Rat.add_nonneg hs107 h108
  have hs109 := Rat.add_nonneg hs108 h109
  have hs110 := Rat.add_nonneg hs109 h110
  have hs111 := Rat.add_nonneg hs110 h111
  have hs112 := Rat.add_nonneg hs111 h112
  have hs113 := Rat.add_nonneg hs112 h113
  have hs114 := Rat.add_nonneg hs113 h114
  have hs115 := Rat.add_nonneg hs114 h115
  have hs116 := Rat.add_nonneg hs115 h116
  have hs117 := Rat.add_nonneg hs116 h117
  have hs118 := Rat.add_nonneg hs117 h118
  have hs119 := Rat.add_nonneg hs118 h119
  have hs120 := Rat.add_nonneg hs119 h120
  have hs121 := Rat.add_nonneg hs120 h121
  have hs122 := Rat.add_nonneg hs121 h122
  have hs123 := Rat.add_nonneg hs122 h123
  have hs124 := Rat.add_nonneg hs123 h124
  have hs125 := Rat.add_nonneg hs124 h125
  have hs126 := Rat.add_nonneg hs125 h126
  have hs127 := Rat.add_nonneg hs126 h127
  have hs128 := Rat.add_nonneg hs127 h128
  have hs129 := Rat.add_nonneg hs128 h129
  have hs130 := Rat.add_nonneg hs129 h130
  have hs131 := Rat.add_nonneg hs130 h131
  have hs132 := Rat.add_nonneg hs131 h132
  have hs133 := Rat.add_nonneg hs132 h133
  have hs134 := Rat.add_nonneg hs133 h134
  have hs135 := Rat.add_nonneg hs134 h135
  have hs136 := Rat.add_nonneg hs135 h136
  have hs137 := Rat.add_nonneg hs136 h137
  have hs138 := Rat.add_nonneg hs137 h138
  have hs139 := Rat.add_nonneg hs138 h139
  have hs140 := Rat.add_nonneg hs139 h140
  have hs141 := Rat.add_nonneg hs140 h141
  have hs142 := Rat.add_nonneg hs141 h142
  exact hs142

theorem identityB (a b c t : Rat) :
    P3 (2+a+b+c+1+t) (2+a+b+c) a (2+a+b) (1+t) (1+a+b+c) (c+a) = polyB a b c t := by
  unfold P3 I3 E3 H polyB
  grind

theorem caseB (a b c t : Rat) (ha : 0 <= a) (hb : 0 <= b) (hc : 0 <= c) (ht : 0 <= t) :
    0 <= P3 (2+a+b+c+1+t) (2+a+b+c) a (2+a+b) (1+t) (1+a+b+c) (c+a) := by
  rw [identityB]
  exact polyB_nonneg a b c t ha hb hc ht

#print axioms E3_identity
#print axioms slope_identity
#print axioms caseA1
#print axioms caseA2
#print axioms caseB
end KemenyInterpolation36
