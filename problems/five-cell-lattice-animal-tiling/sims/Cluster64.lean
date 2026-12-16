import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace Cluster64
abbrev Row := Int × Int × Int
abbrev Pt := Nat × Nat

def colors (a b : Nat) (u : Pt) : Nat × Nat × Nat :=
  (u.1 % 5, u.2 % 5, (u.1*a+u.2*b)%5)
def ell : List Pt := (List.range 5).map (fun k => (1,k)) ++ [(0,1)]
def row (p q r : Nat) : List Row :=
  if p == 0 || q == 0 || r == 0 then []
  else if p != q && p != r && q != r then
    let m := ((List.range 5).filter (fun t => t != 0 && t != p && t != q && t != r)).headD 0
    let c := (3*m)%5
    [(if p == c then -2 else 1, if q == c then -2 else 1, if r == c then -2 else 1)]
  else if p == q && p != r && p != (2*r)%5 then [(1,-1,0)]
  else if p == r && p != q && p != (2*q)%5 then [(1,0,-1)]
  else if q == r && q != p && q != (2*p)%5 then [(0,1,-1)]
  else []
def rows (a b : Nat) : List Row :=
  ell.flatMap (fun u => let (p,q,r) := colors a b u; row p q r)
def rank (rs : List Row) : Nat :=
  if rs.isEmpty then 0
  else if rs.any (fun x => rs.any (fun y => x.1*y.2.1 != y.1*x.2.1)) then 2
  else 1
def cases : List Pt := (List.range 5).flatMap (fun a =>
  ((List.range 5).map (fun b => (a,b))).filter (fun p => p != (0,0) && p != (1,0) && p != (0,1)))
def expected (a b : Nat) : Nat :=
  if (a,b) == (4,4) then 0
  else if [(2,4),(3,3),(4,2)].contains (a,b) then 1 else 2
theorem normalized_four_class_rank :
  cases.all (fun p => rank (rows p.1 p.2) == expected p.1 p.2) = true := by decide
theorem normalized_four_class_count : cases.length = 22 := by decide
def collinearCases : List (Nat × Nat × Nat) := [(1,2,3),(1,2,4),(1,3,4),(2,3,4)]
def collinearRows (p q r : Nat) : List Row :=
  (List.range 5).flatMap (fun s => row ((s*p)%5) ((s*q)%5) ((s*r)%5))
theorem collinear_four_class_rank :
  collinearCases.all (fun p => rank (collinearRows p.1 p.2.1 p.2.2) == 1) = true := by decide

def parityPoints : List Nat := [0,1,2,3]
def parityMultisets : List (List Nat) := parityPoints.flatMap (fun a => parityPoints.flatMap (fun b =>
  parityPoints.flatMap (fun c => parityPoints.map (fun d => [a,b,c,d]))))
def mult (bs : List Nat) (p : Nat) : Nat := (bs.filter (fun x => x == p)).length
def char (p x : Nat) : Nat := ((p%2)*(x%2)+(p/2)*(x/2))%2
def turn (x : Nat) : Nat := x/2+2*(x%2)
def bothBalanced (bs : List Nat) (p : Nat) : Bool :=
  (bs.filter (fun x => char p x == 0)).length == 2 &&
  (bs.filter (fun x => char p (turn x) == 0)).length == 2
theorem parity_split_classification :
  parityMultisets.all (fun bs =>
    ([1,2,3].any (bothBalanced bs)) == (parityPoints.all (fun x => mult bs x <= 2) &&
      (((parityPoints.filter (fun x => mult bs x > 0)).length != 3) ||
       parityPoints.any (fun x => mult bs x == 2 && mult bs (3-x) == 0)))) = true := by decide

abbrev Placement := Nat × Bool × Nat × Nat
def placements : List Placement :=
  [(0,true,0,0),(0,true,1,1),(2,false,0,2),(2,true,1,2),(4,false,0,0),(4,false,1,1)]
def cells (p : Placement) : List Nat :=
  let (j,forward,a,b) := p
  let k := if forward then j+1 else j-1
  ([0,1,2].map (fun t => 6*j+3*a+(b+t)%3)) ++
  ([0,1].map (fun s => 6*k+3*((a+s)%2)+b))
def cover : List Nat := placements.flatMap cells
theorem strip_certificate_length : cover.length = 30 := by decide
theorem strip_certificate_unique :
  (List.range 30).all (fun n => (cover.filter (fun x => x == n)).length == 1) = true := by decide
end Cluster64
