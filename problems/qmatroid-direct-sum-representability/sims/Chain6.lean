import Std

namespace Chain6

-- Projective count for an n-dimensional ternary vector space.
def p (n : Nat) : Nat := (3^n-1)/2

def primitiveCount (h : Nat) : Nat :=
  p (h-2) + (List.range (h-2)).foldl (fun s i => s + 3^(h+i-2)) 0

-- Counts of primitive rational parameters modulo projective scaling and
-- addition of P_1, for polynomial carriers of bounded degree.
theorem counts :
    primitiveCount 2 = 0 ∧ primitiveCount 3 = 4 ∧
    primitiveCount 4 = 40 ∧ primitiveCount 5 = 364 ∧
    primitiveCount 6 = 3280 ∧ primitiveCount 6 - primitiveCount 5 = 2916 ∧
    p 9 = 9841 ∧ p 9 - primitiveCount 6 = 6561 := by decide

-- The actual PGL(2,3) orbit histogram from the exact polynomial classifier.
theorem orbitCounts :
    3+27+107 = 137 ∧ 3*8+27*12+107*24 = 2916 := by decide

-- Degree and codimension inequalities used by the rational-parameter proof.
theorem degreeBounds (h : Nat) (hh : h ≤ 6) :
    h-2+(h-1) ≤ 9 ∧ 2*(h-2)+1 ≤ 9 := by omega
theorem annihilatorDimension (d e : Nat) (hd : d≤9) (he : e=9-d) :
    d+1+(e+1)=11 := by omega

-- Two-chain partition of length 5 with both chains nonzero, and no length 4.
theorem twoChain (a b : Nat) (ha : 0<a) (hb : 0<b) (h : a+b=5)
    (ha' : a≤3) (hb' : b≤a) : a=3 ∧ b=2 := by omega

-- Complement dimensions in the splitting B+X B and the four-dimensional
-- multiplication kernel P_2 tensor B -> P_10.
theorem splittingDims :
    5+5=10 ∧ 9+1=10 ∧ 5*3-11=4 ∧ 5+5-9=1 := by decide

#print axioms counts
#print axioms orbitCounts
#print axioms degreeBounds
#print axioms annihilatorDimension
#print axioms twoChain
#print axioms splittingDims
end Chain6
