import Std

namespace SymmetricSquareTrade28

/- The small residual-cover core of the analytic symmetric-factor proof.
   A cross pair (i,j) means vertices y_i,z_j.  A rectangle (a,k)
   consists of the four directed A-K paths through a common exterior vertex. -/
abbrev Pair := Nat × Nat
abbrev Rect := Pair × Pair
abbrev Cell := Nat × Nat

def pairs (t : Nat) : List Pair :=
  (List.range t).flatMap fun i => (List.range t).map fun j => (i,j)

def cells (t : Nat) (r : Rect) : List Cell :=
  let ((i,j),(p,q)) := r
  [(i,p), (i,t+q), (t+j,p), (t+j,t+q)]

def allCells (t : Nat) : List Cell :=
  (List.range (2*t)).flatMap fun i => (List.range (2*t)).map fun j => (i,j)

def residual2 : List Cell :=
  [(0,1),(0,2),(1,0),(1,3),(2,0),(2,3),(3,1),(3,2)]
def residual3 : List Cell :=
  [(0,1),(0,2),(0,3),(0,4),
   (1,0),(1,2),(1,3),(1,4),
   (2,0),(2,5),
   (3,0),(3,2),(3,4),(3,5),
   (4,1),(4,3),
   (5,0),(5,2),(5,3),(5,4)]

def allowed (t : Nat) (res : List Cell) : List Rect :=
  ((pairs t).flatMap fun a => (pairs t).map fun k => (a,k)).filter fun r =>
    (cells t r).all fun p => res.contains p

def subsets {α : Type} : List α → List (List α)
  | [] => [[]]
  | a::as => let ss := subsets as; ss ++ ss.map (a::·)

def exactCover (t : Nat) (res : List Cell) (rs : List Rect) : Bool :=
  let cs := rs.flatMap (cells t)
  let typesOK := rs.all fun r => rs.all fun s => r.1 != s.2
  typesOK && (allCells t).all fun p =>
    cs.count p == (if res.contains p then 1 else 0)

def hasCover (t : Nat) (res : List Cell) : Bool :=
  (subsets (allowed t res)).any (exactCover t res)

-- Exhaustive finite arithmetic checks; no native_decide or sorry.
theorem allowed_two_count : (allowed 2 residual2).length = 2 := by decide
theorem allowed_three_count : (allowed 3 residual3).length = 11 := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_two_trade_cover : hasCover 2 residual2 = false := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_three_path_trade_cover : hasCover 3 residual3 = false := by decide

-- A second check ties the literal residuals to the local K graphs and A matching.
def mate (t i : Nat) : Nat := if i < t then i+t else i-t

def edge2 (i j : Nat) : Bool :=
  [(0,1),(1,0),(2,3),(3,2)].contains (i,j)
def edge3 (i j : Nat) : Bool :=
  [(0,1),(1,0),(1,2),(2,1),(1,5),(5,1),
   (3,5),(5,3),(4,5),(5,4)].contains (i,j)

def computedResidual (t : Nat) (edge : Nat → Nat → Bool) : List Cell :=
  (allCells t).filter fun (i,j) => i != j && !(edge (mate t i) j)

theorem residual_two_exact : computedResidual 2 edge2 = residual2 := by decide
theorem residual_three_exact : computedResidual 3 edge3 = residual3 := by decide

#print axioms allowed_two_count
#print axioms allowed_three_count
#print axioms no_two_trade_cover
#print axioms no_three_path_trade_cover
#print axioms residual_two_exact
#print axioms residual_three_exact

end SymmetricSquareTrade28
