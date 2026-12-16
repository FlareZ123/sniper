import Std

namespace C6PeripheralZero74

-- A zero-cost tree spends exactly two units on extra and uncharged ports.
theorem zeroBudget (b k p q t U : Int)
    (ht : t = k-b) (hU : U = k-p)
    (hq : q = 2*(k-1)-b-p) (hz : q = 0) : t+U=2 := by omega

theorem allLeafBudget (t U L : Int) ( _ht : 0<=t) ( _hU : 0<=U)
    (h : t+U=2) (hL : 2<=L) (hle : L<=t+U) : L=2 := by omega

theorem oneUnchargedEndpoint (extra uncharged : Int)
    (he : 0<=extra) (hu : 0<=uncharged) (h : extra+uncharged=1) :
    (extra=0 ∧ uncharged=1) ∨ (extra=1 ∧ uncharged=0) := by omega

theorem noDoubleSameColor (cost otherLeaf : Int)
    (hc : 2<=cost) (hl : 1<=otherLeaf) : 2<cost+otherLeaf := by omega

theorem noZeroMarkedGroup (m e p : Int) (hm : 2<=m)
    (he : m-1<=e) (hp : p<=m) (hz : 2*e-p=0) :
    m=2 ∧ e=1 ∧ p=2 := by omega

theorem repeatedPortRank (pieces interfaces marks R : Int)
    (hp : 1<=pieces ∧ pieces<=2) (hi : interfaces<=2*pieces)
    (hm : 1<=marks) (hR : R=interfaces-pieces-marks+1) : R<=2 := by omega

theorem onePieceCycle (interfaces marks R : Int)
    (hi : interfaces<=2) (hm : 1<=marks) (hR : R=interfaces-marks)
    (hr : 1<=R) : interfaces=2 ∧ marks=1 ∧ R=1 := by omega

-- Undirected simple-path reflection, independent of any numerical solver.
def adjacent (edges : List (Nat × Nat)) (u v : Nat) : Bool :=
  edges.any fun e => (e.1 == u && e.2 == v) || (e.1 == v && e.2 == u)
def findPath (edges : List (Nat × Nat)) (n target : Nat) : Nat → Nat → List Nat → Bool
  | 0, u, _ => u == target
  | k+1, u, seen => (List.range n).any fun v =>
      !seen.contains v && adjacent edges u v && findPath edges n target k v (v::seen)
def PathFrom (edges : List (Nat × Nat)) (n target : Nat) : Nat → Nat → List Nat → Prop
  | 0, u, _ => u = target
  | k+1, u, seen => ∃ v : Nat, v < n ∧ v ∉ seen ∧ adjacent edges u v = true ∧
       PathFrom edges n target k v (v::seen)
theorem findPath_iff (edges : List (Nat × Nat)) (n target k u : Nat) (seen : List Nat) :
    findPath edges n target k u seen = true ↔ PathFrom edges n target k u seen := by
  induction k generalizing u seen with
  | zero => simp [findPath, PathFrom]
  | succ k ih =>
    simp [findPath, PathFrom, List.any_eq_true, Bool.and_eq_true, ih, and_assoc]

def outside : List (Nat × Nat) :=
  [(0,1),(0,2),(2,3),(3,4),(4,1),(0,5),(5,6),(6,7),(7,1),(0,8),(8,9),(9,1)]

-- x=0,y=1,a=10,b=11. Path blocks are disjoint, with local C at o+2.
-- Boolean flags indicate an extra B on the corresponding side and its charged mark.
def farPiece (o : Nat) (l r : Bool) : List (Nat × Nat) :=
  [(10,o),(o+4,11)] ++
  (if l then [(o,o+1),(o+1,o+2),(o+1,o+5),(o+5,0),(o+5,o+6)]
        else [(o,o+2)]) ++
  (if r then [(o+2,o+3),(o+3,o+4),(o+3,o+7),(o+7,1),(o+7,o+8)]
        else [(o+2,o+4)])
def twoPieces (l r l' r' : Bool) : List (Nat × Nat) :=
  outside ++ [(10,0),(11,1)] ++ farPiece 12 l r ++ farPiece 21 l' r'
def witness (l r l' r' : Bool) : Nat × Nat :=
  if l then (10,13) else if l' then (10,22) else if r then (11,15)
  else if r' then (11,24) else (10,3)

set_option maxRecDepth 10000
set_option maxHeartbeats 0

-- One exhibited nonedge has no five-path for every one of the sixteen patterns.
theorem twoPieceExclusion (l r l' r' : Bool) :
    let (a,b) := witness l r l' r'
    adjacent (twoPieces l r l' r') a b = false ∧
    ¬ PathFrom (twoPieces l r l' r') 30 b 5 a [a] := by
  cases l <;> cases r <;> cases l' <;> cases r' <;>
    simp only [witness, Bool.false_eq_true, ite_false, ite_true] <;>
    rw [← findPath_iff] <;> decide

-- Single repeated-port eight-cycle: a-u1-u2-c1-v1-v2-c2-w-a.
-- The three internal charged marks have hub colors X,Y,Y.
def eightCycle : List (Nat × Nat) := outside ++
  [(10,11),(11,12),(12,13),(13,14),(14,15),(15,16),(16,17),(17,10),
   (10,0),(12,18),(18,0),(18,21),(14,19),(19,1),(19,22),(15,20),(20,1),(20,23)]
theorem eightCycleExclusion : adjacent eightCycle 10 12 = false ∧
    ¬ PathFrom eightCycle 24 12 5 10 [10] := by
  rw [← findPath_iff]
  decide

#print axioms zeroBudget
#print axioms allLeafBudget
#print axioms oneUnchargedEndpoint
#print axioms noDoubleSameColor
#print axioms noZeroMarkedGroup
#print axioms repeatedPortRank
#print axioms onePieceCycle
#print axioms findPath_iff
#print axioms twoPieceExclusion
#print axioms eightCycleExclusion

end C6PeripheralZero74
