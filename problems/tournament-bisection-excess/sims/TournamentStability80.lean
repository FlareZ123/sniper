import Std.Tactic

-- Algebraic bridge checks, not a formalization of the combinatorial/asymptotic proof.

theorem product_pos (a t : Int) :
    (2*t+1)*(2*(a-t)+1) = 2*(a+2*t*(a-t))+1 := by
  grind

theorem product_neg (g u : Int) :
    (2*u-1)*(2*(g-u)+3) = 2*(2*u*(g-u)+4*u-g-2)+1 := by
  grind

theorem count_identity (k s h a b g e : Int)
    (he : (2*s+1)*(-k+a)+2*(k-s-h)*b+2*h*(k-g)+e=0) :
    k*(1-2*(b-(s-h))) = a+2*s*(a-b)-2*h*(g+b)+e := by
  grind

theorem count_pos (s h a b g e : Int) :
    a+2*s*(a-b)-2*h*(g+b)+e =
      a+2*(s-h)*(a-b)+2*h*(a-g-2*b)+e := by
  grind

theorem count_neg (s h a b g e : Int) :
    a+2*s*(a-b)-2*h*(g+b)+e =
      a+2*(s-h)*(g+b)+2*s*(a-g-2*b)+e := by
  grind

theorem square_completion (a t : Int) :
    a*a-4*t*(a-t) = (2*t-a)*(2*t-a) := by
  grind

theorem even_median_gap (c S u v : Nat) (hc : S < c)
    (h : c*(v-u) ≤ S) (hu : u ≤ v) : u=v := by
  by_cases hn : u=v
  · exact hn
  · have h1 : 1 ≤ v-u := by omega
    have h2 : c*1 ≤ c*(v-u) := Nat.mul_le_mul_left c h1
    omega

#print axioms product_pos
#print axioms product_neg
#print axioms count_identity
#print axioms count_pos
#print axioms count_neg
#print axioms square_completion
#print axioms even_median_gap
