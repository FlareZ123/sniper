import Std
namespace Projection35

theorem fourProjection (N U D h E : Nat)
    (hp : 2*N + U ≤ 28 + 2*D)
    (hu : 8 + 2*D ≤ U + 2*h)
    (hh : 2*h ≤ E) (he : E ≤ 5) : N ≤ 10+h ∧ N ≤ 12 := by omega

theorem mixedProjection (N U d q : Nat)
    (hp : 2*N+U ≤ 26+2*(d+q))
    (hu : 6+2*d ≤ U) (hq : q ≤ 1) : N ≤ 10+q ∧ N ≤ 11 := by omega

theorem mixedAnchor (c q B S Sout U d T : Nat)
    (hc : c ≤ 2) (hq : q ≤ 1)
    (hO : 6 ≤ S+d+q) (hU : 6+2*d ≤ U)
    (hT : 16+2*S+2*Sout ≤ T+2*c)
    (hBudget : U+T+4*B ≤ 32) :
    1+2*B+Sout ≤ c+q ∧ B ≤ 1 ∧
    (B=1 → c=2 ∧ q=1 ∧ Sout=0 ∧ U=6+2*d ∧ S+d+q=6) := by omega

theorem cleanMarkAnchor (c q m Sout S d U T : Nat)
    (hO : 6 ≤ S+d+q) (hU : 6+2*d ≤ U)
    (hT : 16+2*S+2*Sout+2*m ≤ T+2*c)
    (hBudget : U+T ≤ 32) :
    1+m+Sout ≤ c+q := by omega

-- Canonical mixed mask bit order (0,1),(0,2),(1,0),(1,2),(2,0),(2,1).
def arc (m i j : Nat) : Bool :=
  if i=j then false else m.testBit (2*i + if j<i then j else j-1)
def bitN (b : Bool) : Nat := if b then 1 else 0
def c (m : Nat) : Nat := bitN (arc m 2 0) + bitN (arc m 2 1)
def B (m : Nat) : Nat :=
  bitN (arc m 0 1 && arc m 1 0) + bitN (arc m 0 2 && arc m 2 0) + bitN (arc m 1 2 && arc m 2 1)
def marks (m : Nat) : Nat :=
  bitN (!arc m 0 1 && !arc m 0 2) + bitN (!arc m 1 0 && !arc m 1 2)
theorem mutualMasks : [5,18,19,21,22,26].all (fun m => B m == 1 && c m < 2) = true := by decide
theorem markedMasks : [1,2,3,16].all (fun m => B m == 0 && marks m > c m) = true := by decide
end Projection35
#print axioms Projection35.fourProjection
#print axioms Projection35.mixedProjection
#print axioms Projection35.mixedAnchor
#print axioms Projection35.cleanMarkAnchor
#print axioms Projection35.mutualMasks
#print axioms Projection35.markedMasks
