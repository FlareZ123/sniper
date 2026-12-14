import Std

namespace MinorityGeneral67

theorem residue_any_offsets (m w h S e U V : Int)
    (hw : w*w-S=m*U) (hp : w*h-e=m*V) :
    m ∣ S*(w*w+h*h)-S*S-e*e := by
  exact ⟨S*U+V*(w*h+e)-U*h*h, by grind⟩

theorem eliminate_any_offsets (A w h S e g ell : Int)
    (hp : w*h=A+e)
    (hs : g*(S*(w*w+h*h)-S*S-e*e)=ell*A) :
    g*S*(w-h)*(w-h)=(ell-2*g*S)*A+g*(S-e)*(S-e) := by grind

theorem positive_tau_pell (r A n g b z tau c S : Int)
    (h1 : n*n=r*A+S) (h2 : g*b*z*z=tau*A+c) :
    (r*g*b*z)*(r*g*b*z)-(r*g*b*tau)*n*n=(r*g*b)*(r*c-tau*S) := by grind

theorem zero_tau_pell (r A n y z e S : Int)
    (h1 : n*n=r*A+S) (h2 : y*y=z*z+4*(A+e)) :
    (r*y)*(r*y)-4*r*n*n=r*(r*(z*z+4*e)-4*S) := by grind

theorem zero_rhs_shape (r A n g S e2 z t : Int)
    (hn : n*n=r*A+S) (hz : g*S*z*z=t*A+g*e2*e2)
    (ht : r*g*e2*e2=t*S) (hr : r ≠ 0) (hg : g ≠ 0) :
    S*S*z*z=e2*e2*n*n := by
  have he : r*g*(S*S*z*z-e2*e2*n*n)=0 := by grind
  rcases Int.mul_eq_zero.mp he with h | h
  · rcases Int.mul_eq_zero.mp h with h | h
    · exact False.elim (hr h)
    · exact False.elim (hg h)
  · omega

theorem exceptional_r4 (S e f z : Int)
    (hs : S=e+f) (hz : S*z*z=f*f) (hy : z*z+4*e=S)
    (he : e ≠ 0) : 3*e+2*f=0 := by
  have hh : e*(3*e+2*f)=0 := by grind
  rcases Int.mul_eq_zero.mp hh with h | h
  · exact False.elim (he h)
  · exact h

end MinorityGeneral67

#print axioms MinorityGeneral67.residue_any_offsets
#print axioms MinorityGeneral67.eliminate_any_offsets
#print axioms MinorityGeneral67.positive_tau_pell
#print axioms MinorityGeneral67.zero_tau_pell
#print axioms MinorityGeneral67.zero_rhs_shape
#print axioms MinorityGeneral67.exceptional_r4
