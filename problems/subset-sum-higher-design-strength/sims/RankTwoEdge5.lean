import Std

namespace RankTwoEdge5

def A (d : Int) := 2*d^2-2*d+1
def L (d : Int) := 4*d-3
def T (d : Int) := A d-L d
def W (d j : Int) := T d*(3*d-1)*(2*d-2*j-1)
def base (d j : Int) := j*(d-j)*(L d)^2
def B2 (d j : Int) := -2*d*j-d+2*j
def C3 (d j : Int) := -j*(d-j)
def rad (d j : Int) := 8*d*j-4*j^2-4*j+1
def eD (j : Int) := -3*j^2-4*j
def eF (j : Int) := -3*j^2-12*j-4
def S (s : Int) := s*(s-1)
def M (d j : Int) := 72*d*j-180*j^2-300*j+9

theorem discriminant (d j : Int) : (B2 d j)^2-4*A d*C3 d j=d^2*rad d j := by
  simp only [A,B2,C3,rad]
  grind

theorem f_one (d j : Int) : A d+B2 d j+C3 d j=(d-j-1)*(2*d-j-1) := by
  grind [A,B2,C3]

theorem direct_mod_factor (j : Int) :
    -4*j*(1+3*j)^2=(1+3*j)*(-4*j*(1+3*j)) := by grind

theorem flip_mod_factor (j : Int) :
    -4*(2*j+1)-4*(j+1)*(1+3*j)^2=(3*j+2)*(-4*(3*j^2+3*j+1)) := by grind

theorem direct_offset (j : Int) : -9*j^2+eD j = -4*j*(1+3*j) := by grind [eD]

theorem flip_offset (j : Int) : -9*j^2+eF j = -4*(3*j^2+3*j+1) := by grind [eF]

theorem nearD_offset (d s : Int) : eD (d-s)-(-3*s^2+4*s)=d*(-3*d+6*s-4) := by grind [eD]

theorem nearF_offset (d s : Int) : eF (d-s)-(-3*s^2+12*s-4)=d*(-3*d+6*s-12) := by grind [eF]

theorem near_rad (d s : Int) : rad d (d-s)=(2*d-1)^2-4*S s := by grind [rad,S]

theorem upper_radical (d s : Int) :
    (2*d^2-d-S s)^2-d^2*((2*d-1)^2-4*S s)=2*S s*d+(S s)^2 := by grind

theorem lower_radical (d s : Int) :
    (2*d^3-d^2-S s*d-S s)^2-d^4*((2*d-1)^2-4*S s)=
      -S s*(2*d^3-2*d^2-S s*(d+1)^2) := by grind

theorem q_diff (d j : Int) :
    3*(A d)^2-W d j=(12*j+22)*d^3-(40*j+32)*d^2+(36*j+14)*d-8*j-1 := by
  simp only [A,W,T,L]
  grind

theorem q0_diff (d j : Int) :
    2*d*W d j-(6*d-6*j-11)*(A d)^2=
      (32*j-24)*d^3+(60-24*j)*d^2-(8*j+42)*d+6*j+11 := by
  simp only [A,W,T,L]
  grind

theorem small_square (d j : Int) :
    (6*d-6*j-11)^2*rad d j-4*d^2*M d j=
    12*d*(6*j+11)*(4*j^2+4*j-1)+8*d*(6*j+11)^2*j-(6*j+11)^2*(4*j^2+4*j-1) := by
  simp only [rad,M]
  grind

def betaN (d j e : Int) := W d j*(-B2 d j)-2*A d*base d j-2*(A d)^2*e+d*(A d)^2*(10*j-3)

theorem beta_direct (d j : Int) : betaN d j (eD j)=
    (64*j^2-16*j-22)*d^4+(-104*j^2+96*j+32)*d^3+(60*j^2-92*j-14)*d^2+(-20*j^2+28*j+1)*d+8*j^2 := by
  simp only [betaN,eD,W,T,L,A,B2,base]
  grind

theorem beta_flip (d j : Int) : betaN d j (eF j)=
    (64*j^2+48*j+10)*d^4+(-104*j^2-32*j-32)*d^3+(60*j^2+36*j+50)*d^2+(-20*j^2-36*j-31)*d+8*j^2+16*j+8 := by
  simp only [betaN,eF,W,T,L,A,B2,base]
  grind

def nearN (d s e r : Int) := W d (d-s)*(d*(-B2 d (d-s)+2*d^2-d-S s)-r)-2*d*A d*base d (d-s)-2*d*(A d)^2*e+2*d^2*(A d)^2*(2*s+3)

theorem nearD_hi (d s : Int) : nearN d s (-3*s^2+4*s) 0 = 2*((32*s^2-38*s+22)*d^5+(-6*s^3-43*s^2+49*s-32)*d^4+(20*s^3-2*s+14)*d^3+(-18*s^3+17*s^2-14*s-1)*d^2+(4*s^3-2*s^2+2*s)*d) := by
  simp only [nearN,W,T,L,A,B2,base,S]
  grind

theorem nearD_lo (d s : Int) : nearN d s (-3*s^2+4*s) (S s) = 2*((32*s^2-38*s+22)*d^5+(-6*s^3-43*s^2+49*s-32)*d^4+(14*s^3+9*s^2-5*s+14)*d^3+(2*s^3-13*s^2-4*s-1)*d^2+(-14*s^3+25*s^2-7*s)*d+4*s^3-6*s^2+2*s) := by
  simp only [nearN,W,T,L,A,B2,base,S]
  grind

theorem nearF_hi (d s : Int) : nearN d s (-3*s^2+12*s-4) 0 = 2*((32*s^2-70*s+38)*d^5+(-6*s^3-43*s^2+113*s-64)*d^4+(20*s^3-66*s+46)*d^3+(-18*s^3+17*s^2+18*s-17)*d^2+(4*s^3-2*s^2-6*s+4)*d) := by
  simp only [nearN,W,T,L,A,B2,base,S]
  grind

theorem nearF_lo (d s : Int) : nearN d s (-3*s^2+12*s-4) (S s) = 2*((32*s^2-70*s+38)*d^5+(-6*s^3-43*s^2+113*s-64)*d^4+(14*s^3+9*s^2-69*s+46)*d^3+(2*s^3-13*s^2+28*s-17)*d^2+(-14*s^3+25*s^2-15*s+4)*d+4*s^3-6*s^2+2*s) := by
  simp only [nearN,W,T,L,A,B2,base,S]
  grind

theorem M_mod8 (d j : Int) : M d j-1=8*(9*d*j-22*j^2-37*j+1)-4*j*(j+1) := by grind [M]

#print axioms discriminant
#print axioms f_one
#print axioms direct_mod_factor
#print axioms flip_mod_factor
#print axioms direct_offset
#print axioms flip_offset
#print axioms nearD_offset
#print axioms nearF_offset
#print axioms near_rad
#print axioms upper_radical
#print axioms lower_radical
#print axioms q_diff
#print axioms q0_diff
#print axioms small_square
#print axioms beta_direct
#print axioms beta_flip
#print axioms nearD_hi
#print axioms nearD_lo
#print axioms nearF_hi
#print axioms nearF_lo
#print axioms M_mod8
end RankTwoEdge5
