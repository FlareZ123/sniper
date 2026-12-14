import Std

/-! Scalar checks for the curved periodic collision-strip energy argument.
The real analytic implicit-function, overlap, measure and dimension arguments
are proved in the accompanying manuscript, not formalized here. -/
namespace OriveCurvature102

theorem phaseVelocity (k a b : Rat) (hk : k*k=2)
    (h1 : 2*a-2*b=0) (h2 : k*(a+b)=8) :
    a=2*k ∧ b=2*k := by
  have hab : a=b := by grind
  have hka : k*a=4 := by grind
  have hka2 : k*(a-2*k)=0 := by grind
  have hn : k ≠ 0 := by grind
  have ha : a=2*k := by grind
  exact ⟨ha, by grind⟩

theorem phaseAcceleration (k a b c d : Rat)
    (h1 : k*(a+b)=8)
    (h2 : -8+2*k*(a+b)+2*(c-d)=0) : d-c=4 := by grind

theorem graphCurvature (k a b c d : Rat) (hk : k*k=2)
    (ha : a=2*k) (hb : b=a) (hd : d-c=4) :
    2*(d*a-b*c)=a*a*a := by
  rw [hb,ha]
  grind

theorem slopeIdentity (q gx gy gu p : Rat)
    (h : (q-gy)*p=gx+q*gu) : q*(p-gu)=gx+gy*p := by grind

theorem accelerationIdentity (q gy guu gxuu gyuu gxx gxy gyy p a : Rat)
    (h : (q-gy)*a=q*q*guu+2*q*(gxuu+gyuu*p)+gxx+2*gxy*p+gyy*p*p) :
    q*(a-q*guu)=gy*a+2*q*(gxuu+gyuu*p)+gxx+2*gxy*p+gyy*p*p := by grind

theorem curvatureDifference (q m a b : Rat) :
    q*a-m*b=(q-m)*a+m*(a-b) := by grind

theorem domination (main err lower : Rat)
    (hm : main≥2*lower) (he : err≥ -lower) : main+err≥lower := by grind

theorem criticalScales (q t : Rat) (h : q*t=1) :
    q*t=1 ∧ q*q*(t*t)=1 ∧ q*q*q*(t*t*t)=1 := by
  refine ⟨h, ?_, ?_⟩ <;> grind

#print axioms phaseVelocity
#print axioms phaseAcceleration
#print axioms graphCurvature
#print axioms slopeIdentity
#print axioms accelerationIdentity
#print axioms curvatureDifference
#print axioms domination
#print axioms criticalScales
end OriveCurvature102
