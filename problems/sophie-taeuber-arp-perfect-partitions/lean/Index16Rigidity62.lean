import Std

namespace Index16Rigidity62

theorem mass_difference (x y c e x' y' c' e' : Rat) :
    (2*x'*y' - c'^2 - e'^2) - (2*x*y - c^2 - e^2) =
      (y+y')*(x'-x) + (x+x')*(y'-y) - (c+c')*(c'-c) - (e+e')*(e'-e) := by
  grind

theorem energy_identity (a b u v : Rat) :
    (a-b)*(u^2*a-v^2*b) = (u*a-v*b)^2 - a*b*(u-v)^2 := by
  grind

def F (s t z : Rat) := s*t + 2*z*(s+t) + 3*z^2

theorem F_t_difference (s t t' z : Rat) :
    F s t z - F s t' z = (s+2*z)*(t-t') := by
  unfold F
  grind

theorem F_z_difference (s t p q : Rat) :
    F s t p - F s t q = (p-q)*(2*(s+t)+3*(p+q)) := by
  unfold F
  grind

theorem H0a_mass (b c p q r t : Rat)
    (hbc : 2*b*c-r^2=1) :
    2*(t+b)*(t+c) - (t+p)^2 - (t+q)^2 - 1 =
      2*t*(b+c-p-q) + r^2-p^2-q^2 := by
  grind

theorem H2p_mass (s t p : Rat) :
    2*(s+t+2*p)*(s+2*p) - 2*(s+p)^2 = 2*F s t p := by
  unfold F
  grind

theorem H2r_mass (s t r : Rat) :
    2*(s+2*r)*(t+2*r) - 2*r^2 = 2*F s t r := by
  unfold F
  grind

theorem denom_zero_obstruction (b c r : Rat) (h : 2*b*c-r^2=1) :
    b^2+c^2-r^2 = (b-c)^2+1 := by
  grind

end Index16Rigidity62
