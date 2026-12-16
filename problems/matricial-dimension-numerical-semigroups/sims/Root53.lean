import Std

set_option maxHeartbeats 1000000 in
theorem laurent_r2 (b c z w r1 : Int) :
  -5*b*(z+w)*z - 10*b*z*z - (5*(-5*b*z-r1)+c)*z =
  z*(10*b*z-5*b*w-c+5*r1) := by grind

set_option maxHeartbeats 1000000 in
theorem laurent_r3 (b c z w r1 : Int) :
  -5*b*z*((z+w)*(z+w)+w*z) - 20*b*z*z*(z+w) - 10*b*z*z*z
    - (-5*b*z-r1)*(5*z*(z+w)+10*z*z)
    - c*(z*(z+w)+5*z*z) =
  10*b*z*z*(w-2*z) - 15*r1*z*z +
    (w+6*z)*(z*(10*b*z-5*b*w-c+5*r1)) := by grind

def invCoeff (r z : Int) (n : Nat) : Int :=
  if n = 0 then 1 else
    (if n >= 7 then r * invCoeff r z (n-7) else 0) +
    (if n >= 8 then invCoeff r z (n-8) else 0) -
    (if n >= 15 then (z+r) * invCoeff r z (n-15) else 0)
termination_by n

theorem inverse25to27 (r z : Int) :
  invCoeff r z 25 = 0 ∧ invCoeff r z 26 = 0 ∧ invCoeff r z 27 = 0 := by
  simp [invCoeff]

set_option maxHeartbeats 5000000 in
theorem inverse28to32 (r z : Int) :
  invCoeff r z 28 = r^4 ∧
  invCoeff r z 29 = r^3-3*r^2*z ∧
  invCoeff r z 30 = r^2-4*r*z+z^2 ∧
  invCoeff r z 31 = r-3*z ∧
  invCoeff r z 32 = 1 := by
  simp [invCoeff]
  grind

set_option maxHeartbeats 1000000 in
theorem difference31 (r z t0 t1 t2 t3 : Int) :
  ((r-3*z)*t0+(r^2-4*r*z+z^2)*t1+(r^3-3*r^2*z)*t2+r^4*t3) -
  r*(t0+(r-3*z)*t1+(r^2-4*r*z+z^2)*t2+(r^3-3*r^2*z)*t3) =
  z*(-3*t0+(-r+z)*t1+(r^2-r*z)*t2+3*r^3*t3) := by grind

theorem cubic_constant (z w : Rat) (h : 2*w = 5*z) : w-2*z = z/2 := by grind

#print axioms laurent_r2
#print axioms laurent_r3
#print axioms inverse25to27
#print axioms inverse28to32
#print axioms difference31
#print axioms cubic_constant
