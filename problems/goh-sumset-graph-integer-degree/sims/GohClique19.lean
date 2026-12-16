import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace GohClique19

theorem leadingCutoff (q : Nat) (hq : 180 <= q) :
    209 * (q+6) < 216*q := by omega

theorem weightedCutoff (q : Nat) (hq : 117 <= q) :
    209*(q-1)+1026 < 216*q := by omega

theorem leadingIdentity (b c : Int) :
    (2*b+4*c+3)*(2*b+c-1)-18*b*c =
      3*(b-1)+(b-c)*(4*(b-c)+1) := by grind

theorem endpointIdentity (b c : Int) :
    (2*b+4*c-4)*(2*b+c-1)-18*b*(c-1) =
      (2*b-2*c+2)^2 := by grind

theorem endpointTransfer (L E l e h : Int) (hh : h>=1)
    (hl : l<=L) (he : e<=E) : e+(h-1)*l<=E+(h-1)*L := by
  have hm := Int.mul_le_mul_of_nonneg_left hl (by omega : 0<=h-1)
  omega

#print axioms leadingCutoff
#print axioms weightedCutoff
#print axioms leadingIdentity
#print axioms endpointIdentity
#print axioms endpointTransfer
end GohClique19
