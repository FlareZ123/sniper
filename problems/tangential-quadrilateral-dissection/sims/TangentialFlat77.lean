import Std

namespace TangentialFlat77

theorem extended_left (x y d m dx seam : Rat)
    (hs : x+y=d+m) (hd : dx<d-x) (ht : y≤dx+seam) : m<seam := by grind

theorem extended_right (x y a b c m cx seam : Rat)
    (hs : a+c-x-y=b+m) (hd : cx<b+x-a) (ht : c-y≤cx+seam) : m<seam := by grind

theorem determinant_identity (x y u v : Rat) :
    (x*v-y*u)^2+(x*u+y*v)^2=(x*x+y*y)*(u*u+v*v) := by grind

theorem flat_gradient (p q r s k x z y : Rat)
    (hx : (1+k)*x=q-p) (hz : (1-k)*z=p-s) (hy : y= -x-z) :
    r-p+k*y-x+z=p-q+r-s := by grind

theorem hessian_expand (P Q PP QQ h x z : Rat)
    (hp : P*P+PP*PP=Q*Q+QQ*QQ) :
    (-PP+h*(-x-z))^2-(QQ+h*x)^2-(-QQ+h*z)^2+PP*PP =
      2*(Q*Q-P*P+h*PP*(x+z)-h*QQ*(x-z)+h*h*x*z) := by grind

theorem derivative_products (p q k h x z : Rat)
    (hx : (1+k)*x=q-p) (hz : (1-k)*z=p+q) (hh : h*h=1-k*k) :
    h*h*x*z=q*q-p*p ∧
    h*h*(x+z)=2*(q+k*p) ∧
    h*h*(x-z)= -2*(p+k*q) := by
  have h1 : ((1+k)*x)*((1-k)*z)=(q-p)*(p+q) := by rw [hx,hz]
  have h2 : (1-k)*((1+k)*x)=(1-k)*(q-p) := by rw [hx]
  have h3 : (1+k)*((1-k)*z)=(1+k)*(p+q) := by rw [hz]
  grind

theorem negative_axis (s c k h : Rat)
    (hs : 0<s) (hh : 0<h) (hkc : -1<k*c) :
    -s*(s*h+1+k*c)<0 := by
  have h1 := Rat.mul_pos hs hh
  have h2 : 0<s*h+1+k*c := by grind
  have h3 := Rat.mul_pos hs h2
  grind

#print axioms extended_left
#print axioms extended_right
#print axioms determinant_identity
#print axioms flat_gradient
#print axioms hessian_expand
#print axioms derivative_products
#print axioms negative_axis
end TangentialFlat77
