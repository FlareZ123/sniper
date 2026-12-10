import Std.Tactic

-- Algebraic identities used by the exact characteristic-uniform certificate.
-- These lemmas check scalar arithmetic, not the full finite search.
theorem eisenstein_product (a b c d : Int) :
  let e := a*c-b*d
  let f := a*d+b*c-b*d
  e*e-e*f+f*f = (a*a-a*b+b*b)*(c*c-c*d+d*d) := by
  dsimp
  grind

theorem norm_identity (a b w : Int) :
    (a+b*w)*(a-b-b*w)+b*b*(w*w+w+1)=a*a-a*b+b*b := by
  grind

theorem norm_congruence (a b w p k l : Int)
    (hroot : w*w+w+1=p*k) (hzero : a+b*w=p*l) :
    a*a-a*b+b*b=p*(l*(a-b-b*w)+b*b*k) := by
  calc
    _ = (a+b*w)*(a-b-b*w)+b*b*(w*w+w+1) := (norm_identity a b w).symm
    _ = _ := by rw [hroot,hzero]; grind

theorem cube_factor (w : Int) :
    (w-1)*(w*w+w+1)=w*w*w-1 := by grind

theorem combine_rows (a b c d x y u v : Int)
    (h1 : a*x+b*y=u) (h2 : c*x+d*y=v) :
    (a*c-c*a)*x+(a*d-c*b)*y=a*v-c*u := by
  calc
    _ = a*(c*x+d*y)-c*(a*x+b*y) := by grind
    _ = _ := by rw [h1,h2]

theorem difference_witness (a b c : Int) (h1 : a=0) (h2 : b=0)
    (hc : a-b=c) : c=0 := by omega

theorem unit_four (p k : Int) (hp : 5 <= p) : p*k ≠ 4 := by
  intro h
  by_cases hk : k <= 0
  · have := Int.mul_nonpos_of_nonneg_of_nonpos (by omega : 0 <= p) hk
    omega
  · have := Int.mul_le_mul_of_nonneg_left (by omega : 1 <= k) (by omega : 0 <= p)
    omega

#print axioms eisenstein_product
#print axioms norm_identity
#print axioms norm_congruence
#print axioms cube_factor
#print axioms combine_rows
#print axioms difference_witness
#print axioms unit_four
