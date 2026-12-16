import Std
namespace FermatWeber18Endpoint
open Lean.Grind
open Std
attribute [local instance] Semiring.natCast Ring.intCast

section Ring
variable {F : Type} [CommRing F]

theorem matching_difference (a b c d P : F) :
  (a*b+c*d-2*P)-(a*d+b*c-2*P)=(c-a)*(d-b) := by grind

theorem other_difference (a b c d P : F) :
  (a*c+b*d-2*P)-(a*d+b*c-2*P)=(b-a)*(d-c) := by grind

theorem bracket_identity (p q : F) :
  2*(p+q-2*p*q)=(p-q)^2+(p+q)*(2-p-q) := by grind

theorem block_product (a c H Q X Y : F)
    (h1 : (a+H)*X=Q*Y) (h2 : (c+H)*Y=Q*X) :
    ((a+H)*(c+H)-Q^2)*X*Y=0 := by grind

theorem homogenization (a b c d : F) (h : a^2+b^2+c^2+d^2=4) :
    (a^2+b^2+c^2+d^2)*(a*d+b*c)-8*a*b*c*d=4*(a*d+b*c-2*a*b*c*d) := by grind

-- Use m = max alpha, lambda * (4*m) = 1, gamma = (p-lambda*alpha)/(1-lambda).
theorem split_weight_sum (l a b c d g1 g2 g3 g4 : F)
    (ha : a+b+c+d=1)
    (h1 : 4*(1-l)*g1=1-4*l*a) (h2 : 4*(1-l)*g2=1-4*l*b)
    (h3 : 4*(1-l)*g3=1-4*l*c) (h4 : 4*(1-l)*g4=1-4*l*d) :
    4*(1-l)*(g1+g2+g3+g4-1)=0 := by grind

theorem split_mean (l a b c d x y z u g1 g2 g3 g4 : F)
    (ha : a*x+b*y+c*z+d*u=0)
    (h1 : 4*(1-l)*g1=1-4*l*a) (h2 : 4*(1-l)*g2=1-4*l*b)
    (h3 : 4*(1-l)*g3=1-4*l*c) (h4 : 4*(1-l)*g4=1-4*l*d) :
    4*(1-l)*(g1*x+g2*y+g3*z+g4*u)=x+y+z+u := by grind
end Ring

section Ordered
variable {F : Type} [Field F] [LE F] [LT F] [LawfulOrderLT F]
    [IsLinearOrder F] [OrderedRing F]

theorem product_monotone (a c H T : F) (ha : 0 ≤ a) (hc : 0 ≤ c)
    (hH : 0 ≤ H) (hT : H ≤ T) :
    H^2*(a+T)*(c+T) ≤ T^2*(a+H)*(c+H) := by
  have h1 := OrderedRing.mul_nonneg (show 0 ≤ a*c by exact OrderedRing.mul_nonneg ha hc)
    (show 0 ≤ (T-H)*(T+H) by exact OrderedRing.mul_nonneg (by grind) (by grind))
  have h2 := OrderedRing.mul_nonneg (show 0 ≤ a+c by grind)
    (show 0 ≤ H*T*(T-H) by
      exact OrderedRing.mul_nonneg (OrderedRing.mul_nonneg hH (by grind)) (by grind))
  grind

theorem balanced_split (m l : F) (hm : 0 < m) (hm2 : 8*m ≤ 3) (hl : 4*m*l=1) :
    2 ≤ 3*l := by
  by_cases h : 2 ≤ 3*l
  · exact h
  · exfalso
    have hh := OrderedRing.mul_pos (show 0 < 2-3*l by grind) hm
    grind

theorem split_nonnegative (m l a : F) (hm : 0 < m) (ha : a ≤ m) (hl : 4*m*l=1) :
    0 ≤ 1-4*l*a := by
  have h0 : 0 ≤ l := by
    by_cases h : 0 ≤ l
    · exact h
    · exfalso
      have hh := OrderedRing.mul_pos hm (show 0 < -l by grind)
      grind
  have h1 := OrderedRing.mul_nonneg h0 (show 0 ≤ m-a by grind)
  grind

theorem ratio_bound (r a d : F) (hr : 6*r ≤ 5) (ha : 1-r ≤ a) (hd : d ≤ 1+r) :
    d ≤ 11*a := by grind

theorem ratio_bound_separated (r a d : F) (hr : 15*r ≤ 13) (ha : 1-r ≤ a) (hd : d ≤ 1+r) :
    d ≤ 14*a := by grind
end Ordered
end FermatWeber18Endpoint

#print axioms FermatWeber18Endpoint.matching_difference
#print axioms FermatWeber18Endpoint.other_difference
#print axioms FermatWeber18Endpoint.bracket_identity
#print axioms FermatWeber18Endpoint.block_product
#print axioms FermatWeber18Endpoint.homogenization
#print axioms FermatWeber18Endpoint.split_weight_sum
#print axioms FermatWeber18Endpoint.split_mean
#print axioms FermatWeber18Endpoint.product_monotone
#print axioms FermatWeber18Endpoint.balanced_split
#print axioms FermatWeber18Endpoint.split_nonnegative
#print axioms FermatWeber18Endpoint.ratio_bound
#print axioms FermatWeber18Endpoint.ratio_bound_separated
