import Std
namespace TangentialAngle77

theorem product_difference (c k l u v y : Rat)
    (hy : y=(l-k)*(l+k)) (hs : u+v=2+2*k*l)
    (hp : u*v=(l+k)*(l+k)) :
    (2*c*u+y)*(2*c*v+y)-y*u*v =
      (4*c*c-2*k*(l-k))*((l+k)*(l+k))+
      4*c*(l-k)*(1+k*l)*(l+k) := by grind

theorem ratio_numerator (k l : Rat) (hk : k<=1) (hl : l<=1) :
    l+k<=1+k*l := by
  have h := Rat.mul_nonneg (show 0<=1-k by grind) (show 0<=1-l by grind)
  grind

theorem balanced_difference (c k : Rat) :
    4*c*c+2*(1-k)*(2*c-k)=(2*c+1-k)*(2*c+1-k)-(1-k*k) := by grind
theorem threshold_cubic (k : Rat) :
    (4*k*k-k-1)*(4*k*k-k-1)-(1-k*k)=2*k*(8*k*k*k-4*k*k-3*k+1) := by grind
theorem rational_bracket :
    (8*(775/1000 : Rat)^3-4*(775/1000)^2-3*(775/1000)+1<0) ∧
    (0<8*(776/1000 : Rat)^3-4*(776/1000)^2-3*(776/1000)+1) := by decide +kernel

#print axioms product_difference
#print axioms ratio_numerator
#print axioms balanced_difference
#print axioms threshold_cubic
#print axioms rational_bracket
end TangentialAngle77
