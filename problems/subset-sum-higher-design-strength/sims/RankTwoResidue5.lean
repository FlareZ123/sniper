import Std
namespace RankTwoResidue5

def D0 (c h e : Int) := 2*e*(c-h)-c*h

def an (c h m : Int) := 16*h^2*m-10*c*h*m+6*(c-h)*m^2

def bn (c h e m s : Int) :=
  3*(c-h)*D0 c h e + m*(6*h^2+32*h*e-4*c*h-10*c*e+3*c^2+16*s*c*h)
    + m^2*(-11*c+8*h-6*e)

def gn (c h e s : Int) :=
  -10*h^2+24*h*e+32*c*h+32*e^2-8*c*e-11*c^2+s*(32*c*e+16*c^2)

def gg (c h e m s : Int) :=
  2*m^2*D0 c h e*(8*h-6*e-11*c)
  +3*(c-h)*(m^2*(c^2-4*e^2-4*e*c)-(D0 c h e)^2)
  +2*m^3*gn c h e s+4*m^4*(10*h+8*e-6*c)

theorem beta_mod_m (c h e m d s : Int) :
  an c h m*d+bn c h e m s-3*(c-h)*D0 c h e =
  m*((16*h^2-10*c*h+6*(c-h)*m)*d+
    6*h^2+32*h*e-4*c*h-10*c*e+3*c^2+16*s*c*h+
    m*(-11*c+8*h-6*e)) := by
  simp only [an,bn]; grind

theorem numerator_mod_c (c h e m d s j : Int)
  (hm : m^2=h*(2*c-h)) (hj : h*d+e=c*j) :
  an c h m*d+bn c h e m s =
    2*h*((3*e-4*h)*h+(8*e+3*h)*m) +
    c*(12*c^2*j-6*c*e-18*c*h*j-25*c*h-10*c*j*m+3*c*m
      -6*e*h+6*h^2*j+30*h^2+16*h*j*m+16*h*m*s-4*h*m) := by
  simp only [an,bn,D0]
  grind

theorem norm_resonance (c h e m : Int) (hm : m^2=h*(2*c-h)) :
  ((3*e-4*h)*h+(8*e+3*h)*m)*((3*e-4*h)*h-(8*e+3*h)*m) =
  h^2*(25*h^2+24*e*h+73*e^2)-2*c*h*(8*e+3*h)^2 := by grind

theorem gamma_num (c h e m s : Int) :
  gg c h e m s + 3*(c-h)*(D0 c h e)^2 =
  m^2*(2*D0 c h e*(8*h-6*e-11*c)+3*(c-h)*(c^2-4*e^2-4*e*c)
    +2*m*gn c h e s+4*m^2*(10*h+8*e-6*c)) := by
  simp only [gg]; grind

theorem flip_D0 (c h E : Int) : D0 c h (E-c) = 2*E*(c-h)-c*(2*c-h) := by
  simp only [D0]; grind

theorem rational_part_cancellation (c h e s U : Int)
  (ha : c*U*gn c h e s = 2*(3*c^2-10*c*h+5*h^2)*((1-2*s)*h+2*c*s)) :
  c ∣ 10*(1-2*s)*h^3 := by
  refine ⟨U*gn c h e s - 2*(3*c-10*h)*((1-2*s)*h+2*c*s)-20*h^2*s, ?_⟩
  grind

#print axioms beta_mod_m
#print axioms numerator_mod_c
#print axioms norm_resonance
#print axioms gamma_num
#print axioms flip_D0
#print axioms rational_part_cancellation
end RankTwoResidue5
