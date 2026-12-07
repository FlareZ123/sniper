import Std

/- Local exact certificates for the surface-block construction. The topology,
   nerve lemma, integral homology and presentation proof are analytic. -/
namespace DowkerFive24

def rp4 : List (List Nat) :=
  [[0,1,3,4],[0,1,9,10],[0,3,9,12],[1,2,4,5],
   [1,2,10,11],[2,5,11,12],[3,4,6,7],[3,6,11,12],
   [4,5,7,8],[5,8,9,12],[6,7,10,11],[7,8,9,10]]

def degree (F : List (List Nat)) (u : Nat) : Nat :=
  (F.filter fun f => f.contains u).length

theorem rp4_literal : rp4.length = 12 ∧
    rp4.all (fun f => f.length == 4) = true ∧
    (List.range 13).all (fun u => degree rp4 u ≤ 4) = true ∧
    ((List.range 13).filter fun u => degree rp4 u == 3) = [0,2,6,8] := by decide

def pants : List (List Nat) :=
  [[0,4,5,1],[8,12,13,9],[2,3,7,6],[6,7,11,10],[10,11,15,14],
   [0,2,6,4],[4,6,10,8],[8,10,14,12],[1,5,7,3],[5,9,11,7],[9,13,15,11],
   [0,1,16,17],[1,3,17,18],[3,2,18,19],[2,0,19,16],
   [12,14,20,21],[14,15,21,22],[15,13,22,23],[13,12,23,20],
   [4,8,24,25],[8,9,25,26],[9,5,26,27],[5,4,27,24]]

def annulus : List (List Nat) :=
  [[0,1,8,9],[1,2,9,10],[2,3,10,11],[3,0,11,8],
   [4,5,8,9],[5,6,9,10],[6,7,10,11],[7,4,11,8]]

theorem pants_literal : pants.length = 23 ∧
    pants.all (fun f => f.length == 4) = true ∧
    (List.range 28).all (fun u => degree pants u ≤ 5) = true ∧
    (List.range 12).all (fun u => degree pants (u+16) == 2) = true := by decide

theorem annulus_literal : annulus.length = 8 ∧
    annulus.all (fun f => f.length == 4) = true ∧
    (List.range 8).all (fun u => degree annulus u == 2) = true ∧
    (List.range 4).all (fun u => degree annulus (u+8) == 4) = true := by decide

-- The three four-edge decompositions of a common six-cycle.
def patches : List (List (List Nat)) :=
  [[[5,0,1],[1,2],[2,3,4],[4,5]],
   [[0,1,2],[2,3],[3,4,5],[5,0]],
   [[1,2,3],[3,4],[4,5,0],[0,1]]]

def cycleEdges : List (List Nat) :=
  (List.range 6).map fun u => [u,(u+1)%6]

def subset (s t : List Nat) : Bool := s.all fun x => t.contains x

def inside (s : List Nat) (F : List (List Nat)) : Bool := F.any fun t => subset s t

def allSubsets : List (List Nat) :=
  (List.range 64).map fun m => (List.range 6).filter fun j => (m / 2^j)%2 == 1

theorem patch_degrees : (List.range 6).all (fun u =>
    (patches.map fun F => degree F u).sum == 5) = true := by decide

theorem patch_overlap : (List.range 3).all (fun i => (List.range 3).all (fun j =>
    if i < j then allSubsets.all (fun s =>
      (inside s patches[i]! && inside s patches[j]!) == inside s cycleEdges)
    else true)) = true := by decide

theorem patch_sizes : patches.all (fun F =>
    F.length == 4 && (F.filter fun t => t.length == 3).length == 2 &&
      (F.filter fun t => t.length == 2).length == 2) = true := by decide

-- Count all incidence vertices, cells, and edges after signed-digit gluing.
theorem block_counts (k b g t : Nat)
    (hg : g = 3*k+2*b+1) (ht : t+1 = k+b) :
    4*g+2*t+4*(2*k+b)+16*(k+b) = 38*k+30*b+2 ∧
    1+8*(2*k+b)+23*(k+b) = 39*k+31*b+1 ∧
    4*(1+8*(2*k+b)+23*(k+b))+6*t+2 = 162*k+130*b := by omega

theorem logarithmic_bound (k b K : Nat) (hk : k ≤ K+1) (hb : 2*b ≤ k) :
    2*(77*k+61*b+3) ≤ 215*(K+1)+6 ∧
    162*k+130*b ≤ 227*(K+1) := by omega

-- Eight triangles on six octahedron vertices; each chooses one from each
-- of three opposite pairs. A proper subset of cardinality 3,4,5 covers at
-- most 1,2,4 of them, respectively.
def octFaces : List (List Nat) :=
  [0,1].flatMap fun a => [2,3].flatMap fun b => [4,5].map fun c => [a,b,c]

theorem octPatchCapacity : allSubsets.all (fun s =>
    if s.length == 3 then (octFaces.filter fun f => subset f s).length ≤ 1
    else if s.length == 4 then (octFaces.filter fun f => subset f s).length ≤ 2
    else if s.length == 5 then (octFaces.filter fun f => subset f s).length ≤ 4
    else true) = true := by decide

theorem octMembershipBound (n3 n4 n5 : Nat)
    (hnerve : 4 ≤ n3+n4+n5) (hcover : 8 ≤ n3+2*n4+4*n5) :
    15 ≤ 3*n3+4*n4+5*n5 := by omega

theorem octTripleCapSevenImpossible (a b c : Nat)
    (ha : 15 ≤ a) (hb : 15 ≤ b) (hc : 15 ≤ c) : ¬ a+b+c ≤ 7*6 := by omega

theorem tripleStaircaseImpossible (v e d : Nat) (hv : 0 < v)
    (hcore : 3*v ≤ 2*e) (hdegree : 5*e ≤ d) : ¬ d ≤ 7*v := by omega

#print axioms rp4_literal
#print axioms pants_literal
#print axioms annulus_literal
#print axioms patch_degrees
#print axioms patch_overlap
#print axioms patch_sizes
#print axioms block_counts
#print axioms logarithmic_bound
#print axioms octPatchCapacity
#print axioms octMembershipBound
#print axioms octTripleCapSevenImpossible
#print axioms tripleStaircaseImpossible
end DowkerFive24
