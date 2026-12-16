import Std

namespace EndpointAbsorber40

def Full (N a d k : Int) : Prop :=
  0 < a ∧ a ≤ d ∧ 1 < d ∧ a + (k-1)*d ≤ N ∧ N < a+k*d

def a0 (x p q r : Int) := x+2*q-4*p-7*r
def b0 (x p q r : Int) := x-2*q-2*p-5*r
def c0 (x r : Int) := x-9*r
def l1 (p q r : Int) := 2*p-q+2*r
def l2 (p q r : Int) := 2*p+2*q-r
def l3 (p q r : Int) := -p+2*q+2*r

theorem trade_coordinates (x p q r : Int) :
  a0 x p q r + l1 p q r = b0 x p q r + 3*q ∧
  a0 x p q r + 2*l1 p q r = c0 x r + 6*r ∧
  b0 x p q r + l2 p q r = c0 x r + 3*r ∧
  b0 x p q r + 2*l2 p q r = a0 x p q r + 6*p ∧
  c0 x r + l3 p q r = a0 x p q r + 3*p ∧
  c0 x r + 2*l3 p q r = b0 x p q r + 6*q ∧
  c0 x r + 9*r = x := by
  unfold a0 b0 c0 l1 l2 l3
  omega

theorem full_rows (N x p q r : Int)
    (hN : 1000 ≤ N) (hx : 24*N ≤ 25*x) (hx' : x ≤ N)
    (hp : 389*N ≤ 3000*p) (hp' : 3000*p ≤ 391*N)
    (hq : 359*N ≤ 3000*q) (hq' : 3000*q ≤ 361*N)
    (hr : 259*N ≤ 3000*r) (hr' : 3000*r ≤ 261*N) :
  Full N (a0 x p q r) (3*p) 3 ∧
  Full N (b0 x p q r) (3*q) 3 ∧
  Full N (c0 x r) (3*r) 4 ∧
  Full N (a0 x p q r) (l1 p q r) 3 ∧
  Full N (b0 x p q r) (l2 p q r) 3 ∧
  Full N (c0 x r) (l3 p q r) 3 := by
  unfold Full a0 b0 c0 l1 l2 l3
  simp only [Int.reduceSub]
  repeat' constructor
  all_goals omega

theorem point_order (N x p q r : Int)
    (hN : 1000 ≤ N)
    (hp : 389*N ≤ 3000*p) (hp' : 3000*p ≤ 391*N)
    (hq : 359*N ≤ 3000*q) (hq' : 3000*q ≤ 361*N)
    (hr : 259*N ≤ 3000*r) (hr' : 3000*r ≤ 261*N) :
  b0 x p q r < a0 x p q r ∧
  a0 x p q r < c0 x r ∧
  c0 x r < b0 x p q r + 3*q ∧
  b0 x p q r + 3*q < c0 x r + 3*r ∧
  c0 x r + 3*r < a0 x p q r + 3*p ∧
  a0 x p q r + 3*p < c0 x r + 6*r ∧
  c0 x r + 6*r < b0 x p q r + 6*q ∧
  b0 x p q r + 6*q < a0 x p q r + 6*p ∧
  a0 x p q r + 6*p < x := by
  unfold a0 b0 c0
  repeat' constructor
  all_goals omega

theorem modulus_order (N p q r : Int)
    (hN : 1000 ≤ N)
    (hp : 389*N ≤ 3000*p) (hp' : 3000*p ≤ 391*N)
    (hq : 359*N ≤ 3000*q) (hq' : 3000*q ≤ 361*N)
    (hr : 259*N ≤ 3000*r) (hr' : 3000*r ≤ 261*N) :
  3*r < l3 p q r ∧ l3 p q r < l1 p q r ∧
  l1 p q r < 3*q ∧ 3*q < 3*p ∧ 3*p < l2 p q r := by
  unfold l1 l2 l3
  repeat' constructor
  all_goals omega

#print axioms trade_coordinates
#print axioms full_rows
#print axioms point_order
#print axioms modulus_order
end EndpointAbsorber40
