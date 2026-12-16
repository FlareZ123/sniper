import Std

namespace ShortResetMixing143

def D (c x0 x1 x2 : Int) := x0-x1+c*(x2-x1)

theorem D_sum (c x0 x1 x2 x3 : Int) :
    D c x0 x1 x2 + D c x1 x2 x3 = x0-x2+c*(x3-x1) := by
  simp [D]
  grind

theorem D_odd (k x0 x1 x2 : Int) (h : (x0-x1)%2=1) :
    D (2*k) x0 x1 x2 % 2 = 1 := by
  unfold D
  have hEq : 2*k*(x2-x1)=2*(k*(x2-x1)) := by grind
  rw [hEq]
  omega

theorem D_pair_mod_four (k ell x0 x1 x2 x3 : Int)
    (h02 : (x0-x2)%4=2) (h13 : x3-x1=2*ell) :
    (D (2*k) x0 x1 x2+D (2*k) x1 x2 x3)%4=2 := by
  rw [D_sum, h13]
  have heq : 2*k*(2*ell)=4*(k*ell) := by grind
  rw [heq]
  omega

theorem two_bit_maps (A d e : Int) :
    (-(-A)=A) ∧ (-(-A+d)=A-d) ∧ (-(-A)+e=A+e) := by omega

theorem relative_even_cycle_shape (a b : Int)
    (h0 : (a*0+b-0)%4=2) (h1 : (a*1+b-1)%4=2) :
    a%4=1 ∧ b%4=2 := by omega

theorem parity_rescale (c k r y : Int) :
    (1+4*c)*(2*y+r)+(4*k+2) = 2*((1+4*c)*y+2*c*r+2*k+1)+r := by grind

#print axioms D_sum
#print axioms D_odd
#print axioms D_pair_mod_four
#print axioms two_bit_maps
#print axioms relative_even_cycle_shape
#print axioms parity_rescale

end ShortResetMixing143
