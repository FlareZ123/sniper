import Std.Tactic
namespace DaoCubeClass76
theorem commonDegree (m h k n : Int) (hn : n = 21+3*m-3*h-3*k-4) : n=17+3*m-3*(h+k) := by omega
theorem largeCellImpossible (m s c row col r d : Int) (hc : 17+3*m-3*s<=c) (hrow : row+col=14+m-s) (hr : r=2*m-s) (hd : r+1<=d) (hcross : c<=row+col-d) (hm : 0<=m) (hm2 : m<=2) (hs : 0<=s) (hs2 : s<=2*m) : m=2 ∧ s=4 ∧ c=11 := by omega
theorem smallCellsRequireTwoCubePairs (m s c r : Int) (hm : 0<=m) (hm2 : m<=2) (hs : 0<=s) (_hs2 : s<=2*m) (hr : r=2*m-s) (hc : 17+3*m-3*s<=c) (hcap : c<=9*r) : m=2 ∧ s<=2 := by omega
theorem bothCubePairsCapacity (h k n1 n2 r1 r2 : Int)
    (hh : 0<=h) (hh2 : h<=2) (hk : 0<=k) (hk2 : k<=2)
    (hn1 : n1=8-h) (hn2 : n2=8-k) (hr1 : r1=2-h) (hr2 : r2=2-k) :
    (h+k=0 ∧ 3*(r1*n1+r2*n2)=96) ∨
    (h+k=1 ∧ 3*(r1*n1+r2*n2)=69) ∨
    (h+k=2 ∧ 3*(r1*n1+r2*n2)<=48) ∨ h+k>=3 := by
  have hh' : h=0 ∨ h=1 ∨ h=2 := by omega
  have hk' : k=0 ∨ k=1 ∨ k=2 := by omega
  rcases hh' with h0|h1|h2 <;> rcases hk' with k0|k1|k2 <;>
    subst h <;> subst k <;> subst n1 <;> subst n2 <;> subst r1 <;> subst r2 <;> decide
theorem crossingContradiction0 (s : Int) (hlo : 1978<=18*s) (hhi : s<=96) : False := by omega
theorem crossingContradiction1 (s : Int) (hlo : 1300<=18*s) (hhi : s<=69) : False := by omega
theorem crossingContradiction2 (s : Int) (hlo : 1054<=18*s) (hhi : s<=48) : False := by omega
theorem bound0 (c : Int) (hc : 23<=c) : 1978<=c*(10*c-144) := by
  have h1 : (86 : Int) <= 10*c-144 := by omega
  have h2 := Int.mul_le_mul_of_nonneg_left h1 (by omega : 0<=c)
  omega
theorem bound1 (c : Int) (hc : 20<=c) : 1300<=c*(10*c-135) := by
  have h1 : (65 : Int) <= 10*c-135 := by omega
  have h2 := Int.mul_le_mul_of_nonneg_left h1 (by omega : 0<=c)
  omega
theorem bound2 (c : Int) (hc : 17<=c) : 1054<=c*(10*c-108) := by
  have h1 : (62 : Int) <= 10*c-108 := by omega
  have h2 := Int.mul_le_mul_of_nonneg_left h1 (by omega : 0<=c)
  omega
theorem tripleLineDegree (bUnit bZero : Int) (hu : 2*bUnit<=4) (hz : bZero<=2) (h : bUnit+bZero=8) : False := by omega
theorem rankOneBranch (r1 r2 r3 d : Int) (h1 : r1<=4) (h2 : r2<=4) (h3 : r3<=4) (hs : r1+r2+r3=3*d) : d<=4 := by omega
end DaoCubeClass76
#print axioms DaoCubeClass76.commonDegree
#print axioms DaoCubeClass76.largeCellImpossible
#print axioms DaoCubeClass76.smallCellsRequireTwoCubePairs
#print axioms DaoCubeClass76.bothCubePairsCapacity
#print axioms DaoCubeClass76.crossingContradiction0
#print axioms DaoCubeClass76.crossingContradiction1
#print axioms DaoCubeClass76.crossingContradiction2
#print axioms DaoCubeClass76.bound0
#print axioms DaoCubeClass76.bound1
#print axioms DaoCubeClass76.bound2
#print axioms DaoCubeClass76.tripleLineDegree
#print axioms DaoCubeClass76.rankOneBranch
