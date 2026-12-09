import Std
set_option maxHeartbeats 1000000
namespace TetraShell77

def f0 (a b L h : Rat) : Rat :=
  let R := 1-a+a*h
  let D := b-a
  (-2)*b*R*R+(12*L*b+D)*R-4*L*D

theorem radial_coeffs (a b L h : Rat)
    (e2 : -36*L*a*b+12*L*a+24*L*b-3*L-5*a*a*b+3*a*a+9*a*b-3*a-3*b=0)
    (e3 : 12*L*a*b+3*L+2*a*a*b-a*a-3*a*b=0) :
    f0 a b L h = L-b*a*a/3 + (2*b*a*a-3*L)*h-2*b*a*a*h*h := by
  unfold f0
  grind

theorem angular_decomp (a b L h p : Rat) :
    let R := 1-a+a*h
    let D := b-a
    let W := (8*L-4*R*p)*(b*R-D*p)
    let c := R*D/3
    let z := 4*L*b*R
    W = 2*p*f0 a b L h + (2*z-6*(z+c)*p+12*c*p*p) := by
  unfold f0
  grind

theorem angular_boundary (a b L S h : Rat)
    (e1 : 12*L*b-b+a-3*L*S*a=0) :
    4*L*b*(1-a+a*h)-(1-a+a*h)*(b-a)/3 = L*S*a*(1-a+a*h) := by
  grind

theorem radial_nonneg (c L h p : Rat) (hc : 0 ≤ c) (hL : 0 ≤ L-c)
    (hh : 0 ≤ h) (hh1 : h ≤ 1) (hp : 0 ≤ p) :
    0 ≤ p*h*h*(1-h)*(L-c+c*h) := by
  have hs : 0 ≤ 1-h := by grind
  exact Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg hp hh) hh) hs) (Rat.add_nonneg hL (Rat.mul_nonneg hc hh))

theorem angular_nonneg (R c z p : Rat) (hr : 0 ≤ R) (hc : 0 ≤ c)
    (hz : c ≤ z) (hp : 0 ≤ p) (hp1 : p ≤ 1) :
    0 ≤ p*p*(1-p)*R*(z-c*p) := by
  have hs : 0 ≤ 1-p := by grind
  have hcp : 0 ≤ c*(1-p) := Rat.mul_nonneg hc hs
  have hd : 0 ≤ z-c*p := by grind
  exact Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg hp hp) hs) hr) hd

#print axioms radial_coeffs
#print axioms angular_decomp
#print axioms angular_boundary
#print axioms radial_nonneg
#print axioms angular_nonneg
end TetraShell77
