import Std

namespace RankTwoMiddle6

def A (d : Int) := 2*d^2-2*d+1
def L (d : Int) := 4*d-3
def T (d : Int) := A d-L d
def W (d j : Int) := T d*(3*d-1)*(2*d-2*j-1)
def base (d j : Int) := j*(d-j)*(L d)^2
def B2 (d j : Int) := -2*d*j-d+2*j
def B1 (d j : Int) := -2*d^2+2*d*j+3*d+2*j-2
def B0 (d j : Int) := 4*d-4*j-2
def C3 (d j : Int) := -j*(d-j)
def R (d j : Int) := (3*d-1)*(2*d-2*j-1)
def X (d j : Int) := A d-j*L d
def Y (d j : Int) := A d+(d-j)*L d
def t (d j : Int) := T d*X d j*Y d j
def q1 (d j : Int) := -j*(6*d^3-20*d^2*j-3*d^2+10*d*j^2+17*d*j+2*d-10*j^2-4*j)
def q0 (d j : Int) := -(2*d-2*j-1)*(6*d^3-16*d^2*j-8*d^2+8*d*j^2+14*d*j+5*d-6*j^2-4*j-1)

def polyP (d j k v p : Int) :=
  (A d*k^2+B2 d j*W d j*k+C3 d j*(W d j)^2)*p^2+
  (2*A d*k*v+B1 d j*W d j*k+W d j*T d*q1 d j)*p+
  A d*v^2+B0 d j*W d j*k+W d j*T d*q0 d j

def Pbar (j k p : Int) :=
  64*j^4*p^2+320*j^4*p+912*j^4+64*j^3*p^2+288*j^3*p+1088*j^3+
  16*j^2*k*p^2+88*j^2*k*p+184*j^2*k+16*j^2*p^2+64*j^2*p+448*j^2+
  8*j*k*p^2+40*j*k*p+112*j*k+64*j+k^2*p^2+6*k^2*p+9*k^2+16*k

theorem eval_Pbar (j k p : Int) : polyP 0 j k (t 0 j+3*k) p = Pbar j k p := by
  simp only [polyP,t,A,T,L,X,Y,B0,B1,B2,C3,W,q1,q0,Pbar]
  grind

theorem degenerateD (j k : Int) :
  9*Pbar j k (-3)-16*k = 16*(3*j+1)*(99*j^3+117*j^2+12*j*k+36*j+8*k) := by
  grind [Pbar]

theorem degenerateF (j k : Int) :
  27*Pbar j k (-3)-16*(3*k+4) = 16*(3*j+2)*(297*j^3+252*j^2+36*j*k+57*j+12*k-2) := by
  grind [Pbar]

theorem direct_offset (j : Int) : -9*j^2-3*j^2-4*j = -4*j*(1+3*j) := by grind
theorem flipped_offset (j : Int) : -9*j^2-3*j^2-12*j-4 = -4*(3*j^2+3*j+1) := by grind

def rad (d j : Int) := 8*d*j-4*j^2-4*j+1
def eD (j : Int) := -3*j^2-4*j
def eF (j : Int) := -3*j^2-12*j-4

theorem radical_fifth (d j b : Int) (h : b=5*j-d) :
  225*rad d j-(18*d+8*b-5)^2 = -100*(b-1)*(b+2) := by
  subst b
  grind [rad]

def remD (d b : Int) :=
  48*b^2*d^4+4*b^2*d^3-54*b^2*d^2+2*b^2*d+12*b^2-
  250*b*d^4+900*b*d^3-800*b*d^2+225*b*d-
  500*d^4+1400*d^3-1000*d^2+250*d

def remF (d b : Int) :=
  48*b^2*d^4+4*b^2*d^3-54*b^2*d^2+2*b^2*d+12*b^2+
  230*b*d^4-60*b*d^3+160*b*d^2-255*b*d+120*b+
  700*d^4-1000*d^3+1400*d^2-950*d+300

theorem fifth_direct (d j b : Int) (h : b=5*j-d) :
  5*W d j*(-15*B2 d j+d*(18*d+8*b-5))-150*A d*(base d j+A d*eD j)-6*d*(A d)^2*(19*d-2*b-50)=2*remD d b := by
  subst b
  simp only [W,T,L,A,B2,base,eD,remD]
  grind

theorem fifth_flipped (d j b : Int) (h : b=5*j-d) :
  5*W d j*(-15*B2 d j+d*(18*d+8*b-5))-150*A d*(base d j+A d*eF j)-6*d*(A d)^2*(19*d-2*b-10)=2*remF d b := by
  subst b
  simp only [W,T,L,A,B2,base,eF,remF]
  grind

theorem fifth_lattice (d j b : Int) (h : b=5*j-d) :
  19*d-2*b-50=5*(4*d-2*j-10)+d ∧
  19*d-2*b-10=5*(4*d-2*j-2)+d := by
  omega

theorem radical_two_fifths (d j b : Int) (h : b=5*j-2*d) :
  100*rad d j-(16*d+3*b-5)^2 = -25*(b-1)*(b+3) := by
  subst b
  grind [rad]

def rem2D (d b : Int) :=
  92*b^2*d^4-88*b^2*d^3+12*b^2*d^2-16*b^2*d+16*b^2+
  114*b*d^4+432*b*d^3-686*b*d^2+257*b*d+
  90*d^4+936*d^3-1014*d^2+339*d

def rem2F (d b : Int) :=
  92*b^2*d^4-88*b^2*d^3+12*b^2*d^2-16*b^2*d+16*b^2+
  754*b*d^4-848*b*d^3+594*b*d^2-383*b*d+160*b+
  1690*d^4-2264*d^3+2186*d^2-1261*d+400

theorem two_fifths_direct (d j b : Int) (h : b=5*j-2*d) :
  5*W d j*(-10*B2 d j+d*(16*d+3*b-5))-100*A d*(base d j+A d*eD j)-d*(A d)^2*(7*b+72*d-239)=rem2D d b := by
  subst b
  simp only [W,T,L,A,B2,base,eD,rem2D]
  grind

theorem two_fifths_flipped (d j b : Int) (h : b=5*j-2*d) :
  5*W d j*(-10*B2 d j+d*(16*d+3*b-5))-100*A d*(base d j+A d*eF j)-d*(A d)^2*(7*b+72*d+81)=rem2F d b := by
  subst b
  simp only [W,T,L,A,B2,base,eF,rem2F]
  grind

theorem two_fifths_resonance (d j b : Int) (h : b=5*j-2*d) :
  7*b+72*d-239 = 5*(7*j+12*d-48)+(1-2*d) ∧
  7*b+72*d+81 = 5*(7*j+12*d+16)+(1-2*d) := by omega

#print axioms radical_two_fifths
#print axioms two_fifths_direct
#print axioms two_fifths_flipped
#print axioms two_fifths_resonance
#print axioms eval_Pbar
#print axioms degenerateD
#print axioms degenerateF
#print axioms direct_offset
#print axioms flipped_offset
#print axioms radical_fifth
#print axioms fifth_direct
#print axioms fifth_flipped
#print axioms fifth_lattice

end RankTwoMiddle6
