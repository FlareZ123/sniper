import Std
namespace NearFullCubic67

def P (x : Int) : Int := x*x*x-x

theorem pair_factor (x y : Int) : P x + P y = (x+y)*(x*x-x*y+y*y-1) := by
  unfold P
  grind

theorem average_factor (x y z : Int) (hz : 2*z=x+y) :
    8*(P x+P y+P z) = (x+y)*(9*(x+y)*(x+y)-24*x*y-12) := by
  unfold P
  grind

theorem pair_product (x y : Int) :
    P x + P y = (x+y)*((x+y)*(x+y)-3*x*y-1) := by
  unfold P
  grind

theorem product_difference (x y u v : Int) (hs : x+y=u+v) :
    x*y-u*v = (x-u)*(v-x) := by
  grind

theorem pair_unique (x y u v : Int) (hs : x+y=u+v) (hp : x*y=u*v) :
    (x=u ∧ y=v) ∨ (x=v ∧ y=u) := by
  have t := product_difference x y u v hs
  have hz : (x-u)*(v-x)=0 := by omega
  rcases Int.mul_eq_zero.mp hz with h | h <;> omega

theorem margin (h a b e f : Int) (hh : 0 < h) (hab : 4*(a+b) ≤ 3*h)
    (he : 16*(e+f) ≤ h) : h < (h-a-e)+(h-b-f) := by omega

theorem old_catalog_new :
    P 60501 + P 33761 = 6*43322844421220 ∧
    P 53312 + P 47683 = 6*43322844421220 ∧
    P 63384 + P 17424 = 6*43322844421220 ∧
    P 63496 + P 15791 = 6*43322844421220 ∧
    P 63819 < 6*43322844421220 ∧ 6*43322844421220 < P 63820 := by decide

#print axioms pair_factor
#print axioms average_factor
#print axioms pair_product
#print axioms product_difference
#print axioms pair_unique
#print axioms margin
#print axioms old_catalog_new
end NearFullCubic67
