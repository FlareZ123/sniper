import Std
set_option warningAsError true
set_option maxHeartbeats 1000000

namespace CentralHexagon94

-- A square stationary base half-angle satisfies w < 1-w^2.
-- The proof uses the real square-root comparison in the manuscript;
-- this is the cleared polynomial sign needed there.
theorem square_difference_positive (w : Rat)
    (hw : 0<w) (hh : 1/2<w)
    (heq : (1-w^2)^2=2*w^3) :
    w^2 < (1-w^2)^2 := by
  have hp : 0<2*w-1 := by grind
  have hs : 0<w^2 := by
    have hm := Rat.mul_pos hw hw
    grind
  have hm := Rat.mul_pos hp hs
  have hid : (2*w-1)*w^2=2*w^3-w^2 := by grind
  rw [hid, ← heq] at hm
  grind

theorem square_order (w : Rat) (hw : 0<w) (hw1 : w<1)
    (hhalf : 1/2<w) (heq : (1-w^2)^2=2*w^3) :
    w<1-w^2 := by
  have hs := square_difference_positive w hw hhalf heq
  have hw2 : w*w<1*w := Rat.mul_lt_mul_of_pos_right hw1 hw
  have hp : 0<1-w^2+w := by grind
  have hid : (1-w^2+w)*(1-w^2-w)=(1-w^2)^2-w^2 := by grind
  have hmul : 0<(1-w^2+w)*(1-w^2-w) := by grind
  have hcmp : (1-w^2+w)*0 < (1-w^2+w)*(1-w^2-w) := by grind
  have hpos : 0<1-w^2-w := Rat.lt_of_mul_lt_mul_left hcmp (by grind)
  grind

-- Opposite height skew at a stationary pair after denominator clearing.
theorem height_skew_identity (L u v p q : Rat)
    (hp : p*(1+u^2)=L*v*u^2) (hq : q*(1+v^2)=L*u*v^2) :
    (p-q)*(1+u^2)*(1+v^2)=L*u*v*(u-v)*(1-u*v) := by grind

theorem derivative_H_s (b d Q2 : Rat) (hQ2 : Q2=1+d^2) :
    -d*Q2+(2*b+d)*d^2=2*b*d^2-d := by grind

theorem derivative_K_s (d Q2 : Rat) (hQ2 : Q2=1+d^2) :
    -d*Q2+d^3 = -d := by grind

theorem derivative_ell_t (d Q2 : Rat) (hQ2 : Q2=1+d^2) :
    -2*d*Q2+2*d = -2*d^3 := by grind

theorem derivative_K_negative (d s : Rat) (hd : 0<d) (hs : d<s) :
    d^2-d*s<0 := by
  have hm := Rat.mul_lt_mul_of_pos_left hs hd
  grind

theorem six_three (M f : Nat) (hM : M<=6) (hpairs : 2*f<=M) :
    f<=3 := by omega

#print axioms square_difference_positive
#print axioms square_order
#print axioms height_skew_identity
#print axioms derivative_H_s
#print axioms derivative_K_s
#print axioms derivative_ell_t
#print axioms derivative_K_negative
#print axioms six_three
end CentralHexagon94
