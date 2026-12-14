import Std

set_option warningAsError true

-- Paired-center subtraction: if both sphere equations have the given affine
-- right sides, the scalar coefficient is determined by their difference.
theorem paired_subtraction (t s r U V a b c d : Rat)
    (h1 : (t-s)*U - V = (t-s)*a-b)
    (h2 : (t-r)*U - V = (t-r)*c-d) :
    (r-s)*U = (t-s)*a-(t-r)*c-b+d := by
  grind

-- Opposite-center sum, with the normal component cancelled.
theorem opposite_sum (t s r U V a b c d : Rat)
    (h1 : (t-s)*U - V = (t-s)*a-b)
    (h2 : (t-r)*U + V = (t-r)*c+d) :
    (2*t-s-r)*U = (t-s)*a+(t-r)*c-b+d := by
  grind

-- Sphere pole localization in scalar form (the null-line quadratic term vanishes).
theorem sphere_pole (A E B s r R : Rat)
    (hp : A+1+2*E+2*s*B=R)
    (hm : A+1-2*E+2*r*B=R) :
    A+(s+r)*B-R+1=0 := by
  grind

-- Every degree-four monomial of three variables has a square factor.
theorem degree_four_square (a b c : Nat) (h : a+b+c=4) :
    2 <= a ∨ 2 <= b ∨ 2 <= c := by omega

-- Scalar sum and difference used to extract the planar trace identities.
theorem planar_difference (r z F F1 F2 h h1 h2 V W : Rat)
    (hp : -r*V+z*W = -r*(F+r*F1+r*r*F2/2)+z*(h+r*h1+r*r*h2/2))
    (hm : r*V+z*W = r*(F-r*F1+r*r*F2/2)+z*(h-r*h1+r*r*h2/2)) :
    -2*r*V = -2*r*(F+r*r*F2/2-z*h1) := by
  grind

theorem planar_sum (r z F F1 F2 h h1 h2 V W : Rat)
    (hp : -r*V+z*W = -r*(F+r*F1+r*r*F2/2)+z*(h+r*h1+r*r*h2/2))
    (hm : r*V+z*W = r*(F-r*F1+r*r*F2/2)+z*(h-r*h1+r*r*h2/2)) :
    2*z*W = 2*z*h+z*r*r*h2-2*r*r*F1 := by
  grind

-- Shell relation scalar coefficient: alpha(Q-K) = L(c+qd).
theorem shell_alpha (Q K L c qd alpha D : Rat)
    (h1 : alpha*Q-L*qd-L*c=alpha*K)
    (h2 : D=2*(Q-K)) :
    D*alpha=2*L*(c+qd) := by grind

-- Restriction to source sphere and comparison of p and -p.
theorem sphere_trace_odd_even (c a p d : Rat)
    (h1 : (c+a)*p = -(c+a)*p+d/2)
    (h2 : (c-a)*(-p) = -(c-a)*(-p)+d/2) :
    c*p=0 := by grind

#print axioms paired_subtraction
#print axioms opposite_sum
#print axioms sphere_pole
#print axioms degree_four_square
#print axioms planar_difference
#print axioms planar_sum
#print axioms shell_alpha
#print axioms sphere_trace_odd_even
