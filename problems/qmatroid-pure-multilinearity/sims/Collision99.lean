import Std

/-! The exact binary 2x2 diagonal-block criterion used by the rank-one
collision obstruction. Matrices and vectors are bit packed by columns.
The rank-metric geometric reduction is proved in the accompanying note. -/
namespace Collision99
abbrev Mat := BitVec 4
abbrev Vec := BitVec 2

def ev (m : Mat) (v : Vec) : Vec :=
  (if v.getLsbD 0 then m.extractLsb' 0 2 else 0) ^^^
  (if v.getLsbD 1 then m.extractLsb' 2 2 else 0)
def traceZero (m : Mat) : Bool := m.getLsbD 0 == m.getLsbD 3
def words (a b c : Mat) : List Mat := [0,a,b,c,a^^^b,a^^^c,b^^^c,a^^^b^^^c]
def vectors : List Vec := [1,2,3]
def dot (v w : Vec) : Bool :=
  (v.getLsbD 0 && w.getLsbD 0) ^^ (v.getLsbD 1 && w.getLsbD 1)
def nonzeroEval (a b c : Mat) : Bool :=
  vectors.all fun q => (words a b c).any fun r => ev r q != 0
-- A collision is a q,alpha with alpha(q)=1 and alpha kills the pencil at q.
def collision (a b c : Mat) : Bool :=
  vectors.any fun q => vectors.any fun alpha =>
    dot alpha q && (words a b c).all fun r => !(dot alpha (ev r q))
def exceptional (a b c : Mat) : Bool :=
  (words a b c).all (fun r => [0,6,11,13].contains r) &&
  ([6,11,13] : List Mat).all (fun r => (words a b c).contains r)
def criterion (a b c : Mat) : Bool :=
  (words a b c).contains 9 || exceptional a b c

def good (a b c : Mat) : Bool :=
  (!(traceZero a && traceZero b && traceZero c && nonzeroEval a b c)) ||
    (!collision a b c == criterion a b c)

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 8192 in
theorem block_classification : ∀ a b c : Mat, good a b c = true := by decide

theorem collision_iff (a b c : Mat)
    (ha : traceZero a = true) (hb : traceZero b = true) (hc : traceZero c = true)
    (h : nonzeroEval a b c = true) :
    (!collision a b c) = criterion a b c := by
  have p := block_classification a b c
  cases hcol : collision a b c <;> simp [good,ha,hb,hc,h,hcol] at p ⊢ <;> exact p

-- The binary evaluation rows responsible for the incompatible lift conditions.
theorem parity_conflict (u v w : Bool) (hu : u = true) (hv : v = true)
    (hw : w = true) (lin : w = (u ^^ v)) : False := by
  simp [hu,hv,hw] at lin

#print axioms block_classification
#print axioms collision_iff
#print axioms parity_conflict
end Collision99
