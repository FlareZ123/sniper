import Std

namespace CenteredProduct97

-- Elementary rational arithmetic with explicit numerator-denominator pairs.
abbrev Q := Int × Int
def add (x y : Q) : Q := (x.1*y.2+y.1*x.2,x.2*y.2)
def mul (x y : Q) : Q := (x.1*y.1,x.2*y.2)
def neg (x : Q) : Q := (-x.1,x.2)
def sub (x y : Q) : Q := add x (neg y)
def eq (x y : Q) : Bool := x.1*y.2 == y.1*x.2
def pow (x : Q) : Nat → Q | 0 => (1,1) | n+1 => mul x (pow x n)
def a : Q := (1,13)
def cp : Q := (49,3600)
def cm : Q := (1,72)
def tp : Q := (300,91)
def tm : Q := (10,13)
def lam : Q := (20123,276822)

theorem pure_x : eq (sub (3,2) (mul (5,2) a))
  (add (mul (5,2) (add (mul cp (pow tp 3)) (mul cm (pow tm 3)))) lam) = true := by decide

theorem cross_xxy : eq (sub (15,2) (mul (45,2) a))
  (mul (45,2) (add (mul (mul cp (pow tp 2)) (8,5)) (mul (mul cm (pow tm 2)) (12,5)))) = true := by decide

theorem cross_xqy : eq (sub (1,1) (mul (15,1) a))
  (mul (15,1) (add (mul (mul cp tp) (-4,5)) (mul (mul cm tm) (12,5)))) = true := by decide

theorem cross_xyy : eq (6,1) (mul (mul (15,1) (add (mul cp tp) (mul cm tm))) (36,5)) = true := by decide

theorem pure_y : eq (1,72) (add cp (1,3600)) = true ∧ eq (1,72) cm = true ∧
  eq (sub (1,9) a) (4,117) = true := by decide

theorem costs : eq (16*13,13+15) (52,7) = true ∧
  eq (16*15,15+15) (8,1) = true ∧ (52+8*7 : Int)<16*7 := by decide

end CenteredProduct97
