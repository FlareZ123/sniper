import Lean

namespace NBExceptional7

def f (x : Rat) : Rat := 2*x*(1-x)
def arm (q t b : Rat) : Rat := (q-t)*(q-t)+2*b*(q-t)

theorem pattern_gap (z : Rat) :
    1/4+4*f (3*z)-6*f (2*z)-f (6*z)=1/4-12*z+48*z*z := by
  unfold f; grind

theorem arm_exchange (a b t u v : Rat) :
    arm (a-1) t u+arm (b+1) t v-arm a t u-arm b t v =
      -2*(a-b-1)+2*(v-u) := by
  unfold arm; grind

theorem bounded_arm_exchange (a b t u v : Rat)
    (hab : 4<=a-b) (hu : 0<=u) (hv : v<=2) :
    arm (a-1) t u+arm (b+1) t v < arm a t u+arm b t v := by
  have h := arm_exchange a b t u v
  grind

theorem cut_expansion (M s z : Rat) :
    2*(s+z)*(M-s-z)-2*s*(M-s)=2*(M-2*s)*z-2*z*z := by grind

def termNumer (m w : Rat) : Rat := 3*m*(w*w-9)-(2*w*w*w+w-57)
theorem terminal_expansion (m w z : Rat) :
    termNumer m (w+z)-termNumer m w =
      (6*m*w-6*w*w-1)*z+(3*m-6*w)*z*z-2*z*z*z := by
  unfold termNumer; grind

theorem central6 (p a b : Rat) (hp : p<=85/1000)
    (ha : -42/1000<=a) (hb : b<= -122/1000) :
    -p+3/2*(a-b)>3/100 := by grind

theorem central12 (p a b : Rat) (hp : -141/1000<=p)
    (ha : -6/1000<=a) (hb : b<= -122/1000) :
    p+3/2*(a-b)>3/100 := by grind

theorem adjacent (v p a b : Rat) (hv : -57/100<=v)
    (hp : -141/1000<=p) (ha : -25/1000<=a) (hb : b<= -122/1000) :
    2/3+v+p+3/2*(a-b)>1/10 := by grind

theorem far (u p a b : Rat) (hu : 2<=u)
    (hp : -141/1000<=p) (ha : -124/1000<=a) (hb : b<= -122/1000) :
    2/3*u*u-57/100*u+p+3/2*(a-b)>1 := by
  have h := Rat.mul_nonneg (show 0<=u by grind) (show 0<=u-2 by grind)
  grind

#print axioms pattern_gap
#print axioms arm_exchange
#print axioms bounded_arm_exchange
#print axioms cut_expansion
#print axioms terminal_expansion
#print axioms central6
#print axioms central12
#print axioms adjacent
#print axioms far
end NBExceptional7
