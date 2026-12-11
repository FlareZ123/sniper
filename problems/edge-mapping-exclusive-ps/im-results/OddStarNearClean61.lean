import Std.Tactic

namespace OddStarNearClean61

-- h is the number of zero-internal-indegree residual leaves.
theorem residualH (q k Z h : Nat)
    (hLocal : 2*q + Z ≤ 10*k)
    (hInd : 30*h ≤ 4*q + 9*k + 4*Z) :
    30*h + 4*q ≤ 49*k := by omega

theorem localHighDeficit (q k h L : Nat) (hk : 3 ≤ k)
    (hq : q ≤ 4*k) (hh : 30*h + 4*q ≤ 49*k)
    (hL : L+2*q+h+4=12*k) :
    5*(k-1) ≤ 2*L := by omega

theorem localTwo (q h L : Nat) (hq : q ≤ 8) (hmod : (q+2)%5=0)
    (hh : h ≤ q) (h8 : q=8 → h=0)
    (hL : L+2*q+h+4=24) : 4 ≤ L := by
  have hqcases : q=3 ∨ q=8 := by omega
  rcases hqcases with hq3|hq8
  · omega
  · have hh0 := h8 hq8
    omega

theorem markedPenalty (M c B F : Nat)
    (hc : 4 ≤ c) (hmarks : 2*M ≤ c)
    (hNotZero : c ≠ 2*M)
    (hOne : c = 2*M+1 → 1 ≤ B)
    (hideal : B = 0 → F = 0 → 2*M+4 ≤ c) :
    2*M ≤ c-4+3*B+2*F := by
  by_cases hb : B=0
  · by_cases hf : F=0
    · have h := hideal hb hf
      omega
    · by_cases hd : c=2*M+1
      · have h := hOne hd
        omega
      · omega
  · omega

theorem combine (K C G N E W I L delta : Nat)
    (hK : K ≤ C+G+N+2*E)
    (hcenters : C+G ≤ I)
    (hclean : 2*C ≤ I+5*W)
    (hbudget : G+2*N ≤ W)
    (hhigh : 5*E ≤ 2*L)
    (hdelta : delta = I+W+L) : 12*K ≤ 11*delta := by omega

theorem edgeBound (D n m K delta : Nat)
    (hK : K+2*m=D*n)
    (hdelta : delta+4*n=12*K)
    (hslack : 12*K ≤ 11*delta) : 60*m+11*n ≤ 30*(D*n) := by omega

end OddStarNearClean61

#print axioms OddStarNearClean61.residualH
#print axioms OddStarNearClean61.localHighDeficit
#print axioms OddStarNearClean61.localTwo
#print axioms OddStarNearClean61.markedPenalty
#print axioms OddStarNearClean61.combine
#print axioms OddStarNearClean61.edgeBound
