import Std
set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace FourRunResidues3

-- x=r-2, y=s-2; all factors have nonnegative coefficients.
def cert (x y : Nat) : Nat :=
  81504 +
  172776*y^1 +
  145076*y^2 +
  64856*y^3 +
  16856*y^4 +
  2552*y^5 +
  212*y^6 +
  8*y^7 +
  190824*x^1 +
  376622*x^1*y^1 +
  291161*x^1*y^2 +
  121144*x^1*y^3 +
  29878*x^1*y^4 +
  4350*x^1*y^5 +
  345*x^1*y^6 +
  12*x^1*y^7 +
  177684*x^2 +
  319065*x^2*y^1 +
  216960*x^2*y^2 +
  79184*x^2*y^3 +
  17296*x^2*y^4 +
  2219*x^2*y^5 +
  148*x^2*y^6 +
  4*x^2*y^7 +
  86536*x^3 +
  138816*x^3*y^1 +
  78696*x^3*y^2 +
  23262*x^3*y^3 +
  4065*x^3*y^4 +
  394*x^3*y^5 +
  15*x^3*y^6 +
  23912*x^4 +
  33882*x^4*y^1 +
  14984*x^4*y^2 +
  3185*x^4*y^3 +
  376*x^4*y^4 +
  21*x^4*y^5 +
  3720*x^5 +
  4650*x^5*y^1 +
  1463*x^5*y^2 +
  182*x^5*y^3 +
  9*x^5*y^4 +
  292*x^6 +
  325*x^6*y^1 +
  60*x^6*y^2 +
  3*x^6*y^3 +
  8*x^7 +
  8*x^7*y^1

def pos (x y : Nat) : Nat :=
  let r := x+2; let s := y+2; let n := x+y+4; let p := r*s
  let rm := x+1; let rp := x+3; let r2 := x+4
  let sm := y+1; let sp := y+3; let s2 := y+4
  let nm := x+y+3; let np := x+y+5; let n2 := x+y+6
  4*r*rm*n*sm*sp*s2*nm*np*n2 + 8*rm*rp*r2*n*sm*nm*np*n2 +
  4*rm*r2*n*sm*s2*nm*np*n2 + 4*rp*p*p*(x+y+2)*rp*r2*sp*s2

def neg (x y : Nat) : Nat :=
  let r := x+2; let s := y+2; let n := x+y+4; let p := r*s
  let rm := x+1; let rp := x+3; let r2 := x+4
  let sm := y+1; let sp := y+3; let s2 := y+4
  let nm := x+y+3; let np := x+y+5; let n2 := x+y+6
  let q := 2*n*np+p*(2*n+1)+p*p
  4*q*rm*rp*r2*sm*s2*nm + rm*rp*r2*sm*sp*s2*nm*np*n2

theorem certificateIdentity (x y : Nat) : pos x y = neg x y + cert x y := by
  unfold pos neg cert
  grind

theorem certificateNonneg (x y : Nat) : neg x y ≤ pos x y := by
  rw [certificateIdentity]
  omega

-- Triple quotient with one positive offset d. No division in this identity.
theorem triple (t i j k d : Int) :
  (t+i)*(t+j)*(t+k+d) =
  (t+k)*(t*t+(i+j+d)*t+(i*j+d*(i+j-k))) + d*(i-k)*(j-k) := by grind

-- Exact obstruction signs from literal small polynomials, with the height factor removed.
theorem small31 : (19*(-2:Int)^3 + 54*(-2:Int)^2 + 35*(-2:Int)+12)=6 := by decide
-- N=7, derivative at -2 is -120, including the factor 3 and 3t+1.
theorem small32 : 3*(-2:Int)*(-1)*(-5)*(11*(-2:Int)^3+31*(-2:Int)^2+20*(-2:Int)+8) = -120 := by decide

-- Exact corrected residual pair budget at (4,2), K=3.
theorem patch42 :
  139 = 18+1+1+60+1+58 ∧
  295 = 18*6+4+2+60*3+1 ∧
  166 = 18*9+3+1 := by decide

#print axioms certificateIdentity
#print axioms certificateNonneg
#print axioms triple
#print axioms small31
#print axioms small32
#print axioms patch42
end FourRunResidues3
