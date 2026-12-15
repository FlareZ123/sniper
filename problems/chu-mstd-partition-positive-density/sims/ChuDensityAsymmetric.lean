import Std

set_option maxHeartbeats 2000000

namespace ChuDensityAsymmetric

def blocks : List Nat := [0,2,5]
def reflectionCount (q : Nat) : Nat :=
  (blocks.filter (fun a => blocks.contains ((q+10-a)%10))).length

theorem reflectionTable : (List.range 10).map reflectionCount = [2,0,2,0,1,2,0,2,0,0] := by decide

theorem noReflectedTriple : (List.range 10).all (fun q => decide (reflectionCount q <= 2)) = true := by decide

theorem weightedOverlap (M r n1 n2 : Nat) (hr : r < M) (h1 : n1 <= 2) (h2 : n2 <= 2) :
    (r+1)*n1+(M-r-1)*n2 <= 2*M := by
  calc
    (r+1)*n1+(M-r-1)*n2 <= (r+1)*2+(M-r-1)*2 :=
      Nat.add_le_add (Nat.mul_le_mul_left (r+1) h1) (Nat.mul_le_mul_left (M-r-1) h2)
    _ = 2*M := by omega

theorem oldAnchorRoom (M F : Nat) (hm : M >= 128) (hf : F >= M) : F/2-32 >= M/4 := by omega

theorem newAnchorRoom (M : Nat) (hm : M >= 128) : M-4 >= M/4 := by omega

theorem newPartner (M s x : Nat) (hx : x < 6*M) (hs : s >= 7*M-1) : s-x >= M := by omega

theorem oldPartner (M s x : Nat) (hx : x < 6*M) (hs : s >= 16*M) : s-x >= 10*M := by omega

theorem latePairs (M s a L b : Nat) (hs : s >= 100*M)
    (ha : a <= 10*M) (hl : L+2*a = s+1) (hb : 10*b <= 3*L+30*M) :
    10*(L/2-b) >= s := by omega

#print axioms reflectionTable
#print axioms noReflectedTriple
#print axioms weightedOverlap
#print axioms oldAnchorRoom
#print axioms newAnchorRoom
#print axioms newPartner
#print axioms oldPartner
#print axioms latePairs
end ChuDensityAsymmetric
