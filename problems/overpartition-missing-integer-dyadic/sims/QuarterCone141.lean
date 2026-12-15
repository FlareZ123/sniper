import Std
namespace QuarterCone141

theorem quarter_norm (s a d : Int) :
    (a-2*s)^2+(4*d-a+4*s)*a=4*(s*s+a*d) := by grind

theorem quarter_strip (s a d : Int) :
    (0 < 2*(a-2*s)+(4*d-a+4*s) ∧
      2*(a-2*s)+(4*d-a+4*s) < 2*a ∧ 0 < 4*d-a+4*s) ↔
    (-a < 4*d ∧ 4*d < a ∧ a < 4*(s+d)) := by omega

theorem negative_norm (w f c : Int) :
    (w+2*f)^2-(4*f+4*w-c)*f=w*w+c*f := by grind

theorem negative_strip (w f c : Int) :
    (4*f < 4*f+4*w-c ∧ 4*f+4*w-c < 4*(w+2*f-f)) ↔
    (0<c ∧ c<4*w) := by omega

theorem positive_cutoff (w e c Q L : Int) (hL : Q*e=2*L) :
    w*w+e*c+L*L-e*c = w*w+L*L ∧
    w*w+L*L+Q*e*w=(w+L)^2 := by
  constructor <;> grind

theorem exclusion_square (w e c Q L H : Int)
    (hH : H=w*w+e*c) (hL : Q*e=2*L) :
    (w+L)^2-(H+L*L)=e*(Q*w-c) := by grind

theorem layer_norm (q t a e : Int) : (q*t)^2+a*(q*q*e)=q*q*(t*t+a*e) := by grind

#print axioms quarter_norm
#print axioms quarter_strip
#print axioms negative_norm
#print axioms negative_strip
#print axioms positive_cutoff
#print axioms exclusion_square
#print axioms layer_norm
end QuarterCone141
