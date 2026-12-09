import Std
namespace PrimitiveAlphabet53

-- The quadratic coefficient extraction after clearing denominators.
theorem quadratic_difference (A B a b : Int) :
    A*(a*a+b*b)+B*a*b - (A*((a+1)*(a+1)+(b-1)*(b-1))+B*(a+1)*(b-1)) =
      (2*A-B)*(b-a-1) := by grind

-- F-table crossing/nesting contribution, powers P,Q,R stand for
-- z^(h-1), z^(h-2), z^(h-3), respectively.
theorem shared_factor (P Q R : Int) :
    2*(20*P+15*Q) - (36*P+32*Q+2*R) = 4*P-2*Q-2*R := by grind

theorem chain_factor (z : Int) :
    (5*(z+4)) - 2*(5*z+8) = 4-5*z := by grind

theorem height_two_factor (z : Int) :
    (4*z-2)+(4-5*z)=2-z := by grind

theorem shifted_positive_coefficients (x : Int) :
    2*(2*(x+2)*(x+2)-(x+2)-1)+4-5*(x+2)=4*x*x+9*x+4 := by grind

-- The h>=3 adjacent factor is positive for every z>=2 and
-- P=z^(h-3)>=1; no exponent induction is needed in this inequality.
theorem factor_pos (z P : Int) (hz : 2 <= z) (hp : 1 <= P) :
    0 < 2*P*(2*z*z-z-1)+4-5*z := by
  have hx : 0 <= z-2 := by omega
  have hsq := Int.mul_nonneg (a := z-2) (b := z-2) hx hx
  have hc : 0 < 2*z*z-z-1 := by grind
  have hm := Int.mul_nonneg (a := P-1) (b := 2*z*z-z-1) (by omega) (by omega)
  grind

theorem height_two_negative (z : Int) (hz : 3 <= z) : 2-z < 0 := by omega

theorem triple_budget (s h : Int) (hs : 4 <= s) :
    2*s+2*h+1 < 3*s+2*h-1 := by omega

theorem heavy_budget (s h m u v X r : Int)
    (hh : s <= h) (hm : h+1 <= m) (hu : s <= u) (hv : s <= v)
    (hX : h <= X) (hr : 0 <= r) (hn : m+u+v+X+r <= 2*s+2*h+1) :
    m=h+1 ∧ u=s ∧ v=s ∧ X=h ∧ r=0 := by omega

theorem heavy_separator_bound (s h : Int) (hs : 4 <= s)
    (hb : h-1 <= (h+1-s)+2) : s=4 := by omega

theorem one_below_budget (s h u v w X r : Int)
    (hh : h=s-1) (hu : s <= u) (hv : s <= v) (hw : s <= w)
    (hX : h <= X) (hr : 0 <= r) (hn : u+v+w+X+r <= 2*s+2*h+1) :
    u=s ∧ v=s ∧ w=s ∧ X=h ∧ r=0 := by omega

theorem one_below_separator_bound (s h : Int) (hs : 4 <= s) (hh : h=s-1)
    (hb : h-1 <= 2) : s=4 := by omega

-- Positive support coefficients for height two after writing x=k-3.
theorem falling_height_two (x : Int) :
    6*x*(x+1)*(x+1)=24*x+30*x*(x-1)+6*x*(x-1)*(x-2) := by grind

#print axioms quadratic_difference
#print axioms shared_factor
#print axioms chain_factor
#print axioms height_two_factor
#print axioms shifted_positive_coefficients
#print axioms factor_pos
#print axioms height_two_negative
#print axioms triple_budget
#print axioms heavy_budget
#print axioms heavy_separator_bound
#print axioms one_below_budget
#print axioms one_below_separator_bound
#print axioms falling_height_two
end PrimitiveAlphabet53
