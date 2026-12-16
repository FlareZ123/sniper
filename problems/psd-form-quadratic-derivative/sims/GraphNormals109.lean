import Std
namespace GraphNormals109

-- The exact scalar gluing slack is shared by every atom, including repetitions.
theorem commonSlack (b r n s : Rat) (h : b*b*(r+n)=1) :
    b*r - (s-b*b*n)/b = (1-s)/b := by
  by_cases hb : b=0
  · simp [hb] at h
  · grind

-- A positive-reserve mixture only needs to absorb the finite pair deficit.
theorem mixIdentity (r n p t : Rat) :
    (1-t)*r+t*(16*p-n)=r-t*(r+n)+16*t*p := by grind

-- Complementation in the odd support: marginal half plus forbidden joint
-- occupancy forces one endpoint of every edge in each positive-weight row.
theorem edgeSplit (a b c d : Rat) (ht : a+b+c+d=1)
    (hm1 : b+d=1/2) (hm2 : c+d=1/2) (hforbid : d=0) : a=0 := by grind

-- Degree-six monomials with exponents 0/1/2: the number of odd
-- coordinates is twice the number of missing squared coordinates.
theorem oddCount (k o : Nat) (h : 2*k+o=6) : k<=3 ∧ o=2*(3-k) := by omega

-- For the explicit universal-vertex example, the independent triples are
-- {0,1,j}, j=3..6; the four distinguished coordinates give an identity minor.
def incidence (t : List Nat) (i : Nat) : Nat := if t.contains i then 1 else 0
def exampleTriples : List (List Nat) := [[0,1,3],[0,1,4],[0,1,5],[0,1,6]]
theorem exampleMinor : exampleTriples.map (fun t => [3,4,5,6].map (incidence t)) =
    [[1,0,0,0],[0,1,0,0],[0,0,1,0],[0,0,0,1]] := by decide +kernel

#print axioms commonSlack
#print axioms mixIdentity
#print axioms edgeSplit
#print axioms oddCount
#print axioms exampleMinor
end GraphNormals109
