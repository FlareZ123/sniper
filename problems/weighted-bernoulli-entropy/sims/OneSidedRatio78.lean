import Std.Tactic
set_option maxHeartbeats 0
namespace OneSidedRatio78

def A0 (r t : Rat) : Rat := r * (r - t)^2
def A1 (r t : Rat) : Rat := 2*r^2*t + 5*r^2 - 3*r*t^2 - 8*r*t + r + t^2 - 2*t
def A2 (r t : Rat) : Rat := 2*r*t^2 + 8*r*t + 6*r - 3*t^2 - 2*t + 1
def A3 (t : Rat) : Rat := 2*(1+t)^2

theorem cubic (r t s : Rat) :
  (r+s-2*t*(1-s))*(r^2+4*r*s+s+2*s^2)+t^2*(1-s)*(1-2*s)*(r+s) =
  A0 r t + A1 r t*s + A2 r t*s^2 + A3 t*s^3 := by
  unfold A0 A1 A2 A3
  grind

theorem quad_complete (a b c s : Rat) :
  4*a*(a*s^2+b*s+c) = (2*a*s+b)^2 + (4*a*c-b^2) := by grind

theorem coeff2 (r t : Rat) :
  A2 r t - (1+t)^2*(1+2*t) = 2*(r-t)*(t^2+4*t+3) := by
  unfold A2
  grind


def A0s (R t d : Rat) : Rat := R*(R-t*d)^2
def A1s (R t d : Rat) : Rat := (2*t+5)*R^2+(-3*t^2-8*t+1)*R*d+(t^2-2*t)*d^2
def A2s (R t d : Rat) : Rat := (2*t^2+8*t+6)*R+(-3*t^2-2*t+1)*d

theorem scale_discriminant (r t d : Rat) :
  4*A2s (r*d) t d*A0s (r*d) t d-(A1s (r*d) t d)^2 =
  d^4*(4*A2 r t*A0 r t-(A1 r t)^2) := by
  unfold A0s A1s A2s A0 A1 A2
  grind

theorem global_discriminant (y : Rat) :
  let d := 8*y+3
  let R := y^2*(d+3)
  4*A2s R (y^2) d*A0s R (y^2) d-(A1s R (y^2) d)^2 =
  y^6*(5328*y^5+10004*y^4+8448*y^3+6119*y^2+1680*y+72-4096*y^10-3072*y^9-10048*y^8-4512*y^7-2724*y^6) := by
  dsimp
  unfold A0s A1s A2s
  grind

theorem mass : (5328+10004+8448+6119+1680+72 : Nat) = 31651 ∧
  (4096+3072+10048+4512+2724 : Nat) = 24452 ∧ 24452 < 31651 := by decide +kernel

def G (c t : Rat) : Rat := 4*A2 (c*t) t*A0 (c*t) t-(A1 (c*t) t)^2

theorem ratio31 (t : Rat) : 160000*G (31/20) t =
  t^2*(926404*t^4+2790372*t^3+2152879*t^2+388280*t-32400) := by
  unfold G A0 A1 A2
  grind

theorem ratio30 (t : Rat) : 16*G (3/2) t =
  t^2*(72*t^4+216*t^3+167*t^2+28*t-4) := by
  unfold G A0 A1 A2
  grind

theorem ratio28 (t : Rat) : 625*G (7/5) t =
  t^2*(1519*t^4+4452*t^3+3274*t^2+260*t-225) := by
  unfold G A0 A1 A2
  grind

theorem ratio27 (t : Rat) : 160000*G (27/20) t =
  t^2*(259524*t^4+736452*t^3+485759*t^2-37160*t-67600) := by
  unfold G A0 A1 A2
  grind

theorem ratio43 (t : Rat) : 81*G (4/3) t =
  t^2*(112*t^4+312*t^3+191*t^2-36*t-36) := by
  unfold G A0 A1 A2
  grind

theorem endpoint31 : G (31/20) (1/15) > 0 := by decide +kernel
theorem endpoint30 : G (3/2) (1/9) > 0 := by decide +kernel
theorem endpoint28 : G (7/5) (1/4) > 0 := by decide +kernel
theorem endpoint27 : G (27/20) (1/3) > 0 := by decide +kernel
theorem endpoint43 : G (4/3) (1/2) > 0 := by decide +kernel

theorem columns : (5952*20+19*19 : Nat) = 119401 := by decide +kernel
theorem profiles : (21*20*19*18 : Nat)/24 = 5985 ∧ 5952+19+14=5985 := by decide +kernel

theorem sparse2 : let p : Rat := 1/16; let q := 1-p; let s := 1-2*p; let U := 1-3*p*q
  s^32/((1-s^32)^2*U^2)*2*(16*2/(15*p*q)+9*s^2*2*1/(32*16*15*(p*q)^2)) < (2/3)*2^2 := by decide +kernel
theorem sparse3 : let p : Rat := 1/16; let q := 1-p; let s := 1-2*p; let U := 1-3*p*q
  s^30/((1-s^30)^2*U^3)*2*(15*3/(14*p*q)+9*s^2*3*2/(32*15*14*(p*q)^2)) < (2/3)*3^2 := by decide +kernel
theorem sparse4 : let p : Rat := 1/16; let q := 1-p; let s := 1-2*p; let U := 1-3*p*q
  s^28/((1-s^28)^2*U^4)*2*(14*4/(13*p*q)+9*s^2*4*3/(32*14*13*(p*q)^2)) < (2/3)*4^2 := by decide +kernel

#print axioms cubic
#print axioms quad_complete
#print axioms coeff2
#print axioms scale_discriminant
#print axioms global_discriminant
#print axioms mass
#print axioms ratio31
#print axioms ratio30
#print axioms ratio28
#print axioms ratio27
#print axioms ratio43
#print axioms endpoint31
#print axioms endpoint30
#print axioms endpoint28
#print axioms endpoint27
#print axioms endpoint43
#print axioms columns
#print axioms profiles
#print axioms sparse2
#print axioms sparse3
#print axioms sparse4
end OneSidedRatio78
