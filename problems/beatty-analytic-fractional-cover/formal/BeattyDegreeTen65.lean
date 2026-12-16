import Std

namespace BeattyDegreeTen65

abbrev Vec := List Int

def patterns : Nat → List Vec
  | 0 => [[]]
  | n+1 => [-1,0,1].flatMap fun a => (patterns n).map (a :: ·)

def balanced (a : Vec) : Bool := a.sum == 0 && a.any (· != 0)
def rot (a : Vec) (k : Nat) : Vec := a.drop k ++ a.take k
def neg (a : Vec) : Vec := a.map (- ·)
def orbit (a : Vec) : List Vec := (List.range 5).flatMap fun k => [rot a k, rot (neg a) k]
def reps : List Vec := [[-1,-1,0,1,1],[-1,-1,1,0,1],[-1,0,0,0,1],[-1,0,0,1,0],[-1,0,1,-1,1]]
def isrep (a : Vec) : Bool := reps.any fun r => (orbit r).contains a

theorem pattern_count : ((patterns 5).filter balanced).length = 50 := by decide

theorem pattern_cover : ((patterns 5).filter balanced).all isrep = true := by decide

def det3 (a b c d e f g h i : Int) : Int := a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)
def get (a : Vec) (i : Nat) : Int := a[i]?.getD 0
-- Matrix of convolution on the basis e_j-e_4, j=0,...,3.
def entry (a : Vec) (i j : Nat) : Int := get a ((i+5-j)%5) - get a ((i+1)%5)
def det4 (a : Vec) : Int :=
  let m := entry a
  m 0 0 * det3 (m 1 1) (m 1 2) (m 1 3) (m 2 1) (m 2 2) (m 2 3) (m 3 1) (m 3 2) (m 3 3)
  - m 0 1 * det3 (m 1 0) (m 1 2) (m 1 3) (m 2 0) (m 2 2) (m 2 3) (m 3 0) (m 3 2) (m 3 3)
  + m 0 2 * det3 (m 1 0) (m 1 1) (m 1 3) (m 2 0) (m 2 1) (m 2 3) (m 3 0) (m 3 1) (m 3 3)
  - m 0 3 * det3 (m 1 0) (m 1 1) (m 1 2) (m 2 0) (m 2 1) (m 2 2) (m 3 0) (m 3 1) (m 3 2)

theorem determinant_table : reps.map det4 = [5,25,5,5,5] := by decide

def conv (t a : Vec) : Vec := (List.range 5).map fun i => ((List.range 5).map fun j => get t ((i+5-j)%5) * get a j).sum

def mapTable : List (Nat × Nat × Vec) := [
 (0,2,[1,-1,0,0,-1]),(0,3,[0,-1,0,-1,0]),(0,4,[2,0,0,2,-1]),
 (2,3,[1,0,0,0,1]),(2,4,[1,0,0,1,0]),(3,4,[0,1,-1,1,0])]

def validMap (r : Nat × Nat × Vec) : Bool := conv r.2.2 (reps[r.1]?.getD []) == reps[r.2.1]?.getD []

theorem convolution_table : mapTable.all validMap = true := by decide

theorem projector_trace_det (a b : Rat) :
  (1-a)*(1+b)+(1-b)*(1+a) = 2*(1-a*b) := by grind

-- K = 1-X-X^{-1}. Witnesses for all omission types under rotation/reflection.
def K : Vec := [1,-1,0,0,-1]
def witnesses : List (Int × Vec × List Nat) := [
 (4,[3,3,2,2,2],[0,1]),
 (8,[7,2,7,4,4],[0,2]),
 (8,[1,1,1,4,1],[5,6]),
 (4,[2,2,2,1,1],[5,7]),
 (12,[1,1,6,1,3],[0,5]),
 (6,[5,1,3,1,2],[0,6]),
 (6,[5,2,2,1,2],[0,7])]

def validWitness (t : Vec) (r : Int × Vec × List Nat) : Bool :=
  let (m,x,excluded) := r
  let phase := (x ++ conv t x).map (· % m)
  (m > 0) && x.length == 5 && x.sum % m == 0 &&
    (List.range 10).all fun i => excluded.contains i || (get phase i > 0 && 2 * get phase i <= m)

theorem omission_witnesses : witnesses.all (validWitness K) = true := by decide

theorem negative_K_full : validWitness (neg K) (4,[1,1,2,2,2],[]) = true := by decide

-- Uniform fifth-grid witnesses for convolution sums of ±2 or ±3, or identity.
theorem uniform_witnesses :
  ([([0,-1,0,-1,0],2),([2,0,0,2,-1],2),([1,0,0,0,1],1),([1,0,0,1,0],1),
     ([0,1,0,1,0],1),([-2,0,0,-2,1],1),([-1,0,0,0,-1],2),([-1,0,0,-1,0],2),([1,0,0,0,0],1)] : List (Vec × Int)).all
      (fun r => validWitness r.1 (5,List.replicate 5 r.2,[])) = true := by decide

end BeattyDegreeTen65

#print axioms BeattyDegreeTen65.pattern_count
#print axioms BeattyDegreeTen65.pattern_cover
#print axioms BeattyDegreeTen65.determinant_table
#print axioms BeattyDegreeTen65.convolution_table
#print axioms BeattyDegreeTen65.projector_trace_det
#print axioms BeattyDegreeTen65.omission_witnesses
#print axioms BeattyDegreeTen65.negative_K_full
#print axioms BeattyDegreeTen65.uniform_witnesses
