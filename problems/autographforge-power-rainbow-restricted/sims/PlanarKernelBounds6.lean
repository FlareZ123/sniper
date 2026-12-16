import Std

namespace PlanarKernelBounds6

theorem boundPerType (m k e o c : Nat) (he : 1 <= e)
    (hm : m = k+o+c) (hk : k <= 2*e) (ho : o <= 4*e)
    (hc : c <= 1) : m <= 7*e := by omega

theorem boundPerTypeSmall (m k e : Nat) (he : 1 <= e)
    (hm : m <= k+2) (hk : k <= 2*e) : m <= 7*e := by omega

theorem kernelArithmetic (w h m n : Nat) (hw : 3 <= w)
    (hh : h <= 2*w-4) (hm : m <= 14*w-28) (hn : n = w+h+m) : n <= 17*w-32 := by
  omega

theorem threeRedArithmetic (w h m n : Nat) (hw : 3 <= w) (hh : h <= 2*w-4)
    (hm : m <= 14*w-28) (hn : n = w+h+m)
    (hc : w <= 9 \/ (w <= 11 /\ m = 0)) : n <= 121 := by
  omega

#print axioms boundPerType
#print axioms boundPerTypeSmall
#print axioms kernelArithmetic
#print axioms threeRedArithmetic
end PlanarKernelBounds6
