import Std

/- Scalar algebra used in signed saddle dynamics, continuous insertion
   kernels and positivity-preserving tracking. The analytic and dynamical
   arguments are in saddle-dynamics-agent96.md. -/
namespace SaddleDynamics96

theorem oddEnvelope (x d m : Rat) :
    -(x-d)^2+4*(m+1/2)*(x-d) =
      -(x-d-1-2*m)^2+(2*m+1)^2 := by grind

theorem squareRootEnvelope (x d : Rat) :
    2*x-(x-d)^2 = (2*d+1)-(x-(d+1))^2 := by grind

theorem tiltTranslation (x d : Rat) :
    (x-d)^2-(x-2-d)^2 = 4*(x-d-1) := by grind

theorem splitProductExponent (m v : Rat) :
    2*((m+1)*(m+v)-m*(m+1)/2) - (m+v)^2-(m+v)
      = v*(1-v) := by grind

theorem signSplit (rho s : Rat) (h1 : -rho ≤ s) (h2 : s ≤ rho) :
    0 ≤ (rho+s)/2 ∧ 0 ≤ (rho-s)/2 ∧
      (rho+s)/2+(rho-s)/2=rho ∧ (rho+s)/2-(rho-s)/2=s := by grind

theorem marginPositive (a b e : Rat) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (he : 0 ≤ e) (he1 : e ≤ 1) :
    e*a ≤ e*a+(1-e)*b := by
  have h : 0 ≤ (1-e)*b := Rat.mul_nonneg (by grind) hb
  grind

theorem signedConvexMargin (h0 h z e : Rat) (he : 0 ≤ e) (he1 : e ≤ 1)
    (hz1 : -h ≤ z) (hz2 : z ≤ h) :
    e*h0 ≤ (e*h0+(1-e)*h)+(1-e)*z ∧
    e*h0 ≤ (e*h0+(1-e)*h)-(1-e)*z := by
  have hplus : 0 ≤ (1-e)*(h+z) := Rat.mul_nonneg (by grind) (by grind)
  have hminus : 0 ≤ (1-e)*(h-z) := Rat.mul_nonneg (by grind) (by grind)
  grind

theorem reserveError (h0 e err delta : Rat)
    (h : 0 ≤ e*h0) (h1 : err ≤ e*h0/4) (h2 : delta ≤ e*h0/4) :
    e*h0/2 ≤ e*h0-err-delta := by grind

theorem exponentInterpolation (a b theta : Rat)
    (ha : a ≤ b) (ht : 0 ≤ theta) (ht1 : theta ≤ 1) :
    a ≤ (1-theta)*a+theta*b ∧ (1-theta)*a+theta*b ≤ b := by
  have h1 : 0 ≤ theta*(b-a) := Rat.mul_nonneg ht (by grind)
  have h2 : 0 ≤ (1-theta)*(b-a) := Rat.mul_nonneg (by grind) (by grind)
  grind

theorem hatPartition (x : Rat) : (1-x/2)+x/2=1 := by grind

#print axioms oddEnvelope
#print axioms squareRootEnvelope
#print axioms tiltTranslation
#print axioms splitProductExponent
#print axioms signSplit
#print axioms marginPositive
#print axioms signedConvexMargin
#print axioms reserveError
#print axioms exponentInterpolation
#print axioms hatPartition
end SaddleDynamics96
