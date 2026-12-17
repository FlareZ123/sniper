import Lean
set_option maxHeartbeats 1500000
namespace SmallQuotientRigidity140

theorem quadratic_at_center (t : Int) :
    -4*t+2*t^2+2*(2-4*t)*t*(1-t)+10*(t*(1-t))^2
      = -12*t^3+10*t^4 := by grind

theorem quadratic_difference (t b B : Int) :
    (2-4*t)*b+10*b^2-((2-4*t)*B+10*B^2)
      = (b-B)*(2-4*t+10*(b+B)) := by grind

theorem resultant_expansion (l z v e : Int) :
    2*(l^2+z*(2*v-l))*(3*l^2+z*(4*v-l))
      +l*e*(3*l^2+z*(8*v-6*l))
    = 3*l^3*(2*l+e)
      + z*(2*l^2*(4*v-l)+6*l^2*(2*v-l)
        +2*z*(2*v-l)*(4*v-l)+l*e*(8*v-6*l)) := by grind

theorem raw_resultant (l z s e q d : Int)
    (hq : l*q = l^2+z*(2*l+z-s))
    (hd : 2*d*s*z =
      2*(2*q-(l+z))*(4*q-(l+z))+(8*q-6*(l+z)+l)*e) :
    z ∣ 3*l^3*(2*l+e) := by
  let v := 2*l+z-s
  let c := 2*l^2*(4*v-l)+6*l^2*(2*v-l)
        +2*z*(2*v-l)*(4*v-l)+l*e*(8*v-6*l)
  have h1 : 2*l*q-l*(l+z)=l^2+z*(2*v-l) := by dsimp [v]; grind
  have h2 : 4*l*q-l*(l+z)=3*l^2+z*(4*v-l) := by dsimp [v]; grind
  have h3 : 8*l*q-6*l*(l+z)+l^2=3*l^2+z*(8*v-6*l) := by dsimp [v]; grind
  have h4 : l^2*(2*d*s*z) =
      2*(2*l*q-l*(l+z))*(4*l*q-l*(l+z))
        +l*e*(8*l*q-6*l*(l+z)+l^2) := by rw [hd]; grind
  rw [h1,h2,h3,resultant_expansion] at h4
  have h5 : l^2*(2*d*s*z) = 3*l^3*(2*l+e)+z*c := h4
  refine ⟨2*d*s*l^2-c, ?_⟩
  grind

theorem numeric_constant : (27:Int)^3*44 < 8*48^3 := by decide

#print axioms quadratic_at_center
#print axioms quadratic_difference
#print axioms resultant_expansion
#print axioms raw_resultant
#print axioms numeric_constant
end SmallQuotientRigidity140
