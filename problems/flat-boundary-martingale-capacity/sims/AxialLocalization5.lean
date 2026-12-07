import Lean
import Std

namespace AxialLocalization5

theorem centroid_advantage_identity (S q0 e p tS d a k v H : Rat)
    (he : e*(tS-a)=q0*d) :
    S*q0*(p*(tS+d)-k) - (q0+e)*S*(p*tS-k) + (v-(q0+e))*H
      = S*e*(k-p*a) - (q0+e-v)*H := by
  have h1 : S*p*(e*(tS-a))=S*p*(q0*d) := by rw [he]
  grind

theorem localization_mass (S e delta R v H : Rat)
    (h : 0 <= S*e*delta-(R-v)*H) : (R-v)*H <= S*e*delta := by grind

theorem chord_lower (d E0 E1 u : Rat)
    (hd : 0 <= d) (h0 : d <= E0) (h1 : 0 <= E1)
    (hu : 0 <= u) (hu' : u <= 1/2) :
    d/2 <= (1-u)*E0+u*E1 := by
  have h2 := Rat.mul_nonneg (show 0 <= 1-u by grind) (show 0 <= E0-d by grind)
  have h3 := Rat.mul_nonneg hu h1
  have h4 := Rat.mul_nonneg hd (show 0 <= 1/2-u by grind)
  grind

theorem unique_intersection_zero (p q x z : Rat)
    (hp : p != 0) (hq : q != 0) (h1 : p*x+q*z=0) (h2 : p*x-q*z=0) :
    x=0 ∧ z=0 := by
  have hx : p*x=0 := by grind
  have hz : q*z=0 := by grind
  grind

theorem sqrt_upper_squared (s L : Rat) (hs : 0 < s) :
    (s+L*L/(2*s))^2 >= s*s+L*L := by
  have h0 : 2*s != 0 := by grind
  have h1 : (L*L/(2*s))*(2*s)=L*L := by
    exact Rat.div_mul_cancel (by grind)
  have h2 : 0 <= (L*L/(2*s))*(L*L/(2*s)) := by
    by_cases h : 0 <= L*L/(2*s)
    · exact Rat.mul_nonneg h h
    · have h' : 0 <= -(L*L/(2*s)) := by grind
      have hh := Rat.mul_nonneg h' h'
      grind
  grind

#print axioms centroid_advantage_identity
#print axioms localization_mass
#print axioms chord_lower
#print axioms unique_intersection_zero
#print axioms sqrt_upper_squared
end AxialLocalization5
