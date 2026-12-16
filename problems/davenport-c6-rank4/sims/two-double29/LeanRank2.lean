
import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace TwoDouble29
abbrev F := Fin 5

-- Inverse-shape bridge for the rank-two union of the double rows.
-- N=[[a,b],[b,a]], M=[[r,s],[t,u]], and N*M=I.
theorem inverse_shape :
    ∀ r s t u a b : F,
      a*r+b*t=1 → a*s+b*u=0 →
      b*r+a*t=0 → b*s+a*u=1 → r=u ∧ s=t := by decide

theorem rank_two_incompatible :
    ∀ r s a b : F,
      a*r+b*s=1 → a*s+b*r=0 →
      a+r=1 → a+s=1 → False := by decide


#print axioms inverse_shape
#print axioms rank_two_incompatible
end TwoDouble29
