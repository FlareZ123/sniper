import Std
namespace NBQuarticKernel47

theorem tail (t k : Int) (ht : t >= 2) (hk : k >= 1)
    (h : t >= 35 ∨ k >= 12) : 1000*(37*t+110*k-1163) >= 2940*(t+k-1) := by omega

theorem affine_difference (t k : Int) :
    10*(27*t+22*k-17) - 196*(t+11) = 2*(37*t+110*k-1163) := by omega

theorem min_margin : (1751*1000 : Int) >= 1278900 := by decide

theorem f_chord (x l h : Int) (hx : l <= x) (hx' : x <= h) :
    x*x <= (l+h)*x-l*h := by
  have p := Int.mul_nonneg (show 0 <= x-l by omega) (show 0 <= h-x by omega)
  grind

theorem aggregate (t k a w n2 j : Int)
    (hW : w = k-2+a) (hN : n2 = j-(t+1)) :
    2*w+(t+k-1)+n2 = 3*k-6+2*a+j := by omega

theorem atten_identity (s : Int) : 2*(s-2)+3=2*s-1 := by omega

#print axioms tail
#print axioms affine_difference
#print axioms min_margin
#print axioms f_chord
#print axioms aggregate
#print axioms atten_identity
end NBQuarticKernel47
