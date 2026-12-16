import Lean
open Lean.Grind

namespace KantorEvenAgent41

variable {K : Type} [CommRing K] [IsCharP K 2]

def N (a b : K) : K := a^2+a*b+b^2

def f1 (x y z : K) : K := x+N y z
def f2 (x y z : K) : K := y^3+z^3+x*z
def f3 (x y z : K) : K := z^3+y^2*z+y*z^2+x*y

def diff (x y z U V W t : K) : K :=
  U*(f1 (x+t*U) (y+t*V) (z+t*W)-f1 x y z) +
  V*(f2 (x+t*U) (y+t*V) (z+t*W)-f2 x y z) +
  W*(f3 (x+t*U) (y+t*V) (z+t*W)-f3 x y z)

set_option maxHeartbeats 1000000 in
theorem exact_line (x y z U V W t : K) :
    diff x y z U V W t =
      (N V W)^2*t^3 + N V W*(U+(V+W)*y+W*z)*t^2 +
      (U+(V+W)*y+W*z)^2*t := by
  unfold diff f1 f2 f3 N
  grind

theorem double_norm (x y z U V W : K) :
    diff x y z U V W 1 = N (U+(V+W)*y+W*z) (N V W) := by
  rw [exact_line]
  unfold N
  grind

theorem root_cube (a : K) (h : a^2+a+1=0) : a^3=1 := by
  grind

theorem cube_translate (a b c t : K) (ha : a*c=b^2) :
    a^2*(a*t^3+b*t^2+c*t)=(a*t+b)^3-b^3 := by
  grind

theorem norm_block (a b : K) (h : a+b=1) (h' : N a b=1) : a^2=a := by
  unfold N at h'
  grind

theorem nonsquare_tensor (lU lD pU pD polar : K)
    (h : pD*lU^2=lD^2*pU+lU*lD*polar) (hz : lD=0) (ho : lU=1) : pD=0 := by
  grind

#print axioms exact_line
#print axioms double_norm
#print axioms root_cube
#print axioms cube_translate
#print axioms norm_block
#print axioms nonsquare_tensor
end KantorEvenAgent41
