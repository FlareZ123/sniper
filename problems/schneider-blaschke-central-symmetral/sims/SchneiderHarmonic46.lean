import Std
open Std Lean.Grind

namespace SchneiderHarmonic46
variable {R : Type u} [CommRing R] [LE R] [LT R]
  [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R]

def eig (l : R) : R := l*(l+2)
def alpha (l : R) : R := (l-1)*(l+3)
def fourK (l m n : R) : R :=
  4*eig l*eig m - (eig l+eig m-eig n)^2 - 4*(eig l+eig m+eig n) + 24

omit [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
theorem K_sym (l m n : R) : fourK l m n = fourK n m l := by
  unfold fourK
  grind

omit [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
theorem K_top (l m : R) : fourK l m (l+m) = 8*(l-1)*(m-1)*(l+m+3) := by
  unfold fourK eig
  grind

omit [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
theorem K_low (l : R) : fourK l l 2 = 24*alpha l := by
  unfold fourK eig alpha
  grind

omit [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
theorem K_mean (l : R) : fourK l l 0 = -8*alpha l := by
  unfold fourK eig alpha
  grind

omit [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
theorem K_centered (l m n : R) :
  fourK l m n = 2*(eig n-2)*(alpha l+alpha m) - (alpha l-alpha m)^2 - eig n*(eig n-8) := by
  unfold fourK eig alpha
  grind

omit [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
theorem K_concavity (a b c t : R) :
  4*a*b-(a+b-c-t)^2-4*(a+b+c+t)+24 -
  (4*a*b-(a+b-c)^2-4*(a+b+c)+24) = t*(2*(a+b-c)-4-t) := by grind

omit [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
theorem root_difference (x y c : R) :
  2*(c-2)*(x^2+y^2) - (x^2-y^2)^2 - c*(c-8) - 4*(c-2)*x*y =
  (x-y)^2*(2*(c-2)-(x+y)^2)-c*(c-8) := by grind

omit [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
theorem product_square (s c : R) :
  (s-48)*(2*(c-2)-s) = (c-26)^2-(s-(c+22))^2 := by grind

theorem product_bound (s t c : R) (hc : 8 <= c) (hs : 48 <= s) (ht : 0 <= t)
    (hts : t <= s-48) : t*(2*(c-2)-s) <= c*(c-8) := by
  by_cases hh : 2*(c-2)-s <= 0
  · have h1 := OrderedRing.mul_nonneg ht (show 0 <= -(2*(c-2)-s) by grind)
    have h2 := OrderedRing.mul_nonneg (show 0 <= c by grind) (show 0 <= c-8 by grind)
    grind
  · have h1 := OrderedRing.mul_nonneg (show 0 <= s-48-t by grind) (show 0 <= 2*(c-2)-s by grind)
    have h2 := OrderedRing.mul_nonneg (show 0 <= c-26 by grind) (show 0 <= (44:R) by grind)
    have h3 := OrderedRing.sq_nonneg (a := s-(c+22))
    grind

omit [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
theorem lacunary_ratio_rewrite (l : R) :
  (l+1)*(l+3)*(4*l*(l+1)-2) + 2*(l-1)*(2*l+3) = 4*l^4+20*l^3+30*l^2+6*l-12 := by grind

theorem lacunary_ratio_lower (l : R) (hl : 7 <= l) :
  (l-6)*((l+1)*(l+3)*(4*l*(l+1)-2)+2*(l-1)*(2*l+3)) <=
  2*l^3*(l-1)*(2*l+3) := by
  let t := l-7
  have ht : 0 <= t := by grind
  have t2 := OrderedRing.mul_nonneg ht ht
  have t3 := OrderedRing.mul_nonneg t2 ht
  have t4 := OrderedRing.mul_nonneg t3 ht
  grind

theorem cubic_improved_constants : (4*1036 : Int) < 65^2 := by decide
theorem cubic_tail_round : (65*35+137 : Int)*50 < 99*1225 := by decide
theorem cubic_tail_near : (65*39*1000+137*1000+219*(1521+1) : Int)*50 < 99*1521*1000 := by decide

end SchneiderHarmonic46
#print axioms SchneiderHarmonic46.K_sym
#print axioms SchneiderHarmonic46.K_top
#print axioms SchneiderHarmonic46.K_low
#print axioms SchneiderHarmonic46.K_mean
#print axioms SchneiderHarmonic46.K_centered
#print axioms SchneiderHarmonic46.K_concavity
#print axioms SchneiderHarmonic46.root_difference
#print axioms SchneiderHarmonic46.product_square
#print axioms SchneiderHarmonic46.product_bound
#print axioms SchneiderHarmonic46.lacunary_ratio_rewrite
#print axioms SchneiderHarmonic46.lacunary_ratio_lower
#print axioms SchneiderHarmonic46.cubic_improved_constants
#print axioms SchneiderHarmonic46.cubic_tail_round
#print axioms SchneiderHarmonic46.cubic_tail_near
