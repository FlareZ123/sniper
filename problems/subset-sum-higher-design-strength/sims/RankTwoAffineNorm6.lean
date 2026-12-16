import Std

namespace RankTwoAffineNorm6

def aa (s : Int) := 2-2*s+s^2
def ll (s : Int) := 4-3*s
def tt (s : Int) := 2-6*s+4*s^2
def jj (s t x : Int) := t+x*s
def ww (s t x : Int) := tt s*(3-s)*(2-2*jj s t x-s)
def bb (s t x : Int) := -2*jj s t x-s+2*jj s t x*s
def base (s t x : Int) := jj s t x*(1-jj s t x)*(ll s)^2
def ee (s t x : Int) := -3*(jj s t x)^2-4*jj s t x*s
def ef (s t x : Int) := ee s t x-8*jj s t x*s-4*s^2
def H (s : Int) := 2*(aa s)^2
def N (s t x y r0 r1 e : Int) :=
  ww s t x*(-bb s t x+y+r0*s+r1*s^2)-2*aa s*(base s t x+aa s*e)
def alpha4 (t y : Int) := 32*t^2-6*t*y-20*t+6*y
def beta4 (t x y r0 : Int) := 6*(1-t)*r0+12*t^2+64*t*x+8*t*y-8*t-6*x*y-20*x-11*y+6
def gamma4 (t x y r0 r1 : Int) :=
  8*r0*t-6*r0*x-11*r0-6*r1*t+6*r1-10*t^2+24*t*x+10*t*y+32*t+32*x^2+8*x*y-8*x-6*y-11

def tail (s t x y r0 r1 : Int) :=
  8*(10*r0*t+8*r0*x-6*r0+8*r1*t-6*r1*x-11*r1-22*t^2-20*t*x+2*t*y+34*t+12*x^2+10*x*y+32*x+3*y-6)
  -4*s*(36*r0*t+12*r0*x-30*r0+12*r1*t-40*r1*x-32*r1-56*t^2+8*t*x+21*t*y+116*t+68*x^2+36*x*y+60*x-3*y-30)
  +2*s^2*(38*r0*t-8*r0*x-42*r0-8*r1*t-72*r1*x-28*r1-52*t^2+64*t*x+32*t*y+136*t+88*x^2+38*x*y+24*x-13*y-42)
  -2*s^3*(8*r0*t-6*r0*x-11*r0-6*r1*t-16*r1*x-2*r1-10*t^2+24*t*x+10*t*y+32*t+16*x^2+8*x*y-8*x-6*y-11)

theorem expansion (s t x y r0 r1 : Int) :
  4*N s t x y r0 r1 (ee s t x)-H s*(alpha4 t y+beta4 t x y r0*s+gamma4 t x y r0 r1*s^2)=s^3*tail s t x y r0 r1 := by
  simp only [N,H,aa,ww,tt,jj,bb,base,ll,ee,alpha4,beta4,gamma4,tail]
  grind

theorem flipped_expansion (s t x y r0 r1 : Int) :
  4*N s t x y r0 r1 (ef s t x)-H s*(alpha4 t y+(beta4 t x y r0+32*t)*s+(gamma4 t x y r0 r1+32*x+16)*s^2)=s^3*tail s t x y r0 r1 := by
  simp only [N,H,aa,ww,tt,jj,bb,base,ll,ee,ef,alpha4,beta4,gamma4,tail]
  grind

theorem radical_approx (s y r0 r1 : Int) :
  (y+r0*s+r1*s^2)^2-(y^2+2*y*r0*s+(r0^2+2*y*r1)*s^2)=s^3*(2*r0*r1+r1^2*s) := by grind

theorem correction_limit (t : Int) :
  3*(1-t)^2-2*(1-2*t)*(3-2*t)=2-5*(1-t)^2 := by grind

theorem norm_identity (D X Y a b : Int) :
  (a*X+D*b*Y)^2-D*(b*X+a*Y)^2=(a^2-D*b^2)*(X^2-D*Y^2) := by grind

theorem inverse_unit (D X Y a b : Int) (h : a^2-D*b^2=1) :
  a*(a*X+D*b*Y)-D*b*(b*X+a*Y)=X ∧
  -b*(a*X+D*b*Y)+a*(b*X+a*Y)=Y := by grind

#print axioms expansion
#print axioms flipped_expansion
#print axioms radical_approx
#print axioms correction_limit
#print axioms norm_identity
#print axioms inverse_unit
end RankTwoAffineNorm6
