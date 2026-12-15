import Std
namespace Ratio60

def phi5 (y : Int) := y^4+y^3+y^2+y+1
def phi10 (y : Int) := y^4-y^3+y^2-y+1
def phi7 (y : Int) := y^6+y^5+y^4+y^3+y^2+y+1
def phi14 (y : Int) := y^6-y^5+y^4-y^3+y^2-y+1

theorem rem_7_5 (y : Int) : phi7 y - y^2*phi5 y = y+1 := by
  unfold phi7 phi5
  grind

theorem rem_14_5 (y : Int) : phi14 y - (y^2-2*y+2)*phi5 y = -2*y^3-y-1 := by
  unfold phi14 phi5
  grind

theorem rem_7_10 (y : Int) : phi7 y - (y^2+2*y+2)*phi10 y = 2*y^3+y-1 := by
  unfold phi7 phi10
  grind

theorem rem_14_10 (y : Int) : phi14 y - y^2*phi10 y = 1-y := by
  unfold phi14 phi10
  grind

theorem shifted_cyclotomic (r p m n F G Q R : Int)
    (hF : F=m*p) (hG : G=n*r) (hR : F-Q*G=R) : r ∣ R-m*(p-r) := by
  refine ⟨m-Q*n,?_⟩
  grind

#print axioms rem_7_5
#print axioms rem_14_5
#print axioms rem_7_10
#print axioms rem_14_10
#print axioms shifted_cyclotomic
end Ratio60
