import Std

namespace OppositeCofactor116

-- Twice the two means are used, so no division assumptions are hidden.
theorem mean_product (p q m n x t h D Y V : Int)
    (hpq : q-p=h) (hmn : m-n=D) (hY : Y=p+q) (hV : V=m+n)
    (hp : x=m*p-t) (hq : x=n*q+t) :
    D*Y-h*V=4*t ∧ 4*x=Y*V-h*D := by
  constructor <;> grind

theorem eliminated_mean (D Y h V t x : Int)
    (h1 : D*Y-h*V=4*t) (h2 : 4*x=Y*V-h*D) :
    4*D*x=h*V^2+4*t*V-h*D^2 := by grind

theorem fifth_factor (h J D y t : Int) (ht : t*t=1) :
    h*(2*J*(y^2-1)+t*D*y)^2+4*t*(2*J*(y^2-1)+t*D*y)-h*D^2-4*D*y =
    (y^2-1)*(4*h*J^2*(y^2-1)+4*t*h*J*D*y+h*D^2+8*t*J) := by grind

theorem zero_quotient (D h t Q : Int) (ht : t*t=1) :
    h*(t*D*Q)^2+4*t*(t*D*Q)-h*D^2 =
    h*D^2*(Q^2-1)+4*D*Q := by grind

#print axioms mean_product
#print axioms eliminated_mean
#print axioms fifth_factor
#print axioms zero_quotient
end OppositeCofactor116
