import Std

/- Algebraic interfaces for the cubic mixed degree--Kirchhoff theorem.
   Graph geometry and resistance inequalities are proved in the manuscript.
   No axioms beyond Lean's standard foundations; no native_decide. -/
namespace MixedCubic79

theorem edge_expansion (x y : Rat) :
    1 = (1-x)*(1-y)+x+y-x*y := by grind

theorem rooted_square (n a l : Rat) :
    (n-a)^2/3 - (l*(n-a-1/4) - 3*l^2/4) =
      3/4*(l-2*(n-a)/3)^2 + l/4 := by grind

theorem contracted_square (L l : Rat) :
    (L+3/4)^2/3 - (l*L-3*l^2/4+3*l/4) =
      3/4*(l-2*(L+3/4)/3)^2 := by grind

theorem product_max (n h L : Rat) (_hn : 0 ≤ n) (hh : 0 ≤ h)
    (hL : 0 ≤ L) (hs : h+L=n) : h^2*L^2/3 ≤ n^4/48 := by
  have sq_nonneg (x : Rat) : 0 ≤ x*x := by
    by_cases hx : 0 ≤ x
    · exact Rat.mul_nonneg hx hx
    · have hnx : 0 ≤ -x := by grind
      have hn2 := Rat.mul_nonneg hnx hnx
      have hident : (-x)*(-x)=x*x := by grind
      rw [hident] at hn2
      exact hn2
  have h1 := sq_nonneg (h-L)
  have h2 := sq_nonneg n
  have h3 : n^2/4-h*L = (h-L)*(h-L)/4 := by grind
  have h4 : 0 ≤ n^2/4-h*L := by rw [h3]; grind
  have hab : 0 ≤ h*L := Rat.mul_nonneg hh hL
  have h5 : n^2 = n*n := by grind
  have hsum : 0 ≤ n^2/4+h*L := by rw [h5]; grind
  have hm := Rat.mul_nonneg h4 hsum
  have h6 : (n^2/4-h*L)*(n^2/4+h*L) = n^4/16-h^2*L^2 := by grind
  rw [h6] at hm
  grind

theorem core_product (h L : Rat) :
    (h^2-h)*(L^2/3+L/6) =
    h^2*L^2/3 + h^2*L/6 - h*L^2/3 - h*L/6 := by grind

theorem forced_hub_deficit (l j d e : Rat) (_he : 0 ≤ e)
    (_hl : 0 ≤ l) (hj : l-e ≤ j) (hjd : j/d ≤ e) :
    l/2 - 3*e/2 ≤ j/2 - j/d := by grind

theorem near_core_cubic (h L l f : Rat) (n : Rat)
    (hh : h=n/2) (hL : L=n/2) (hl : l=n/3) (hf : f=n/6) :
    h^2*L/6 - h*L^2/3 + l^3/3 + 3*f*l^2/2 = 25*n^3/1296 := by grind

theorem broom_cubic (n a b c : Rat) (ha : a=n/2) (hb : b=n/3)
    (hc : c=n/6) :
    -a^2*b/4-a*b^2/4+a^2*c-a*b*c+b^3/3+3*c*b^2/2 =
      25*n^3/1296 := by grind

theorem broom_quartic (n a b c : Rat) (ha : a=n/2) (hb : b=n/3)
    (hc : c=n/6) : a^2*(b^2/4+b*c)=n^4/48 := by grind

#print axioms edge_expansion
#print axioms rooted_square
#print axioms contracted_square
#print axioms product_max
#print axioms core_product
#print axioms forced_hub_deficit
#print axioms near_core_cubic
#print axioms broom_cubic
#print axioms broom_quartic
end MixedCubic79
