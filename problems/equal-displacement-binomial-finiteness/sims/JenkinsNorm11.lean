import Std

namespace JenkinsNorm11
set_option maxHeartbeats 1000000

def offset (n k t z : Int) : Int :=
  6*(2*n-t+1)*(2*k+t+1)-24*z*z-24*z+5*(t*t-1)

def K (j z T : Int) : Int :=
  126000*j*z*z+126000*z*T+65625*T*T+
  2*((46488*j-63000)*z-22375*j*T+12363*T)

theorem centered_square (n k t : Int) :
  let z := n-k-t
  let j := offset n k t z
  6*(n+k+1)^2 = 30*z*z+24*z-5*(t*t-1)+j := by
  simp [offset]
  grind

theorem centered_parity (n k t : Int) :
  (n+k+1-(n-k-t)-t-1)%2=0 := by omega

theorem K_identity (j z T : Int) :
  K j z T = 2625*(48*j*z*z+48*z*T+25*T*T)+
    2*((46488*j-63000)*z-22375*j*T+12363*T) := by
  simp [K]
  grind

theorem norm_identity (j l c : Rat) :
  48*(j*l*c)^2+48*l*(j*l*c)+25*j*l*l =
  j*l*l*(48*j*c*c+48*c+25) := by grind

theorem rational_root_offset (n : Int) :
  48*(-3*(n*n-4))*25*25 + 48*25*25*(12*(n-2)) +
  25*25*(12*(n-2))^2 = 0 := by grind

#print axioms centered_square
#print axioms centered_parity
#print axioms K_identity
#print axioms norm_identity
#print axioms rational_root_offset
end JenkinsNorm11
