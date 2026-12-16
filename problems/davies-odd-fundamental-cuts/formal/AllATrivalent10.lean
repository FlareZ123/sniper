import Std

namespace AllATrivalent10
abbrev L := Nat
abbrev Occ := L × L × L
abbrev Req := Nat × Nat

def colors : List L := [1,2,3]

def groupLabels (g : Nat) : List Occ :=
  if g == 3 then colors.map (fun x => (x,x,0))
  else if g == 5 then colors.map (fun x => (x,0,x))
  else if g == 6 then colors.map (fun x => (0,x,x))
  else colors.flatMap (fun x => colors.filterMap (fun y =>
    if x == y then none else some (x,y,x ^^^ y)))

def groups (a b c t : Nat) : List Nat :=
  List.replicate a 3 ++ List.replicate b 5 ++ List.replicate c 6 ++ List.replicate t 7

def assignments : List Nat -> List (List Occ)
  | [] => [[]]
  | g::gs => (assignments gs).flatMap (fun tail => (groupLabels g).map (fun h => h::tail))

def coord (p : Nat) (o : Occ) : Nat :=
  if p == 0 then o.1 else if p == 1 then o.2.1 else o.2.2

def tuple (p : Nat) (xs : List Occ) : List L :=
  (xs.map (coord p)).filter (· != 0)

def good (xs : List L) : Bool := xs.foldl (· ^^^ ·) 0 != 0

def reqs (w : Nat) : List Req :=
  if w == 1 then [(0,0)] else if w == 2 then [(0,1)] else [(0,1),(0,2),(1,2)]

def accepts (r : Req) (xs : List L) : Bool :=
  r.1 == r.2 || xs[r.1]! != xs[r.2]!

def projectedIndependent (c : Nat) (xs ys : List L) : Bool :=
  if c == 0 then good xs && good ys else good xs || good ys

def parentShapes (w : Nat) : List (List L) :=
  if w == 1 then [[1]] else if w == 2 then [[1,2]]
  else [[1,1,2],[1,2,1],[1,2,2],[1,2,3]]

def supports (c : Nat) (asgn : List (List Occ)) (r s : Req) (p : List L) : Bool :=
  asgn.any fun xs =>
    let x := tuple 1 xs
    let y := tuple 2 xs
    tuple 0 xs == p && accepts r x && accepts s y && projectedIndependent c x y

def stateOK (c wp : Nat) (asgn : List (List Occ)) (r s : Req) : Bool :=
  let found := (parentShapes wp).filter (supports c asgn r s)
  if wp == 3 then found.contains [1,2,3] && 3 <= found.length else found.length == 1

def profileValid (a b c t : Nat) : Bool :=
  let wp := a+b+t
  let w1 := a+c+t
  let w2 := b+c+t
  1 <= wp && wp <= 3 && 1 <= w1 && w1 <= 3 && 1 <= w2 && w2 <= 3

def profileOK (a b c t : Nat) : Bool :=
  let asgn := assignments (groups a b c t)
  (reqs (a+c+t)).all fun r => (reqs (b+c+t)).all fun s => stateOK c (a+b+t) asgn r s

def profiles : List (Nat × Nat × Nat × Nat) :=
  (List.range 4).flatMap fun a => (List.range 4).flatMap fun b =>
    (List.range 4).flatMap fun c => (List.range 4).filterMap fun t =>
      if profileValid a b c t then some (a,b,c,t) else none

def profileFailed (x : Nat × Nat × Nat × Nat) : Bool :=
  !profileOK x.1 x.2.1 x.2.2.1 x.2.2.2

-- All 29 labeled rooted trivalent profiles; the single failed profile
-- is the pure triple junction (three groups on all three ports).
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_trivalent_closure : profiles.filter profileFailed = [(0,0,0,3)] := by decide

theorem profile_count : profiles.length = 29 := by decide

-- In the pure junction, both bad child rows would project to zero.
-- The two unequal-pair requirements differ in six of nine profiles.
def pureFailed : List (Req × Req) :=
  (reqs 3).flatMap fun r => (reqs 3).filterMap fun s =>
    if stateOK 0 3 (assignments (groups 0 0 0 3)) r s then none else some (r,s)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem pure_exact_obstruction : pureFailed.length = 6 := by decide

-- The elementary two-row projected-rank criterion used above.
theorem pair_row_equal_dependency : forall x : Fin 4,
  x.val != 0 -> x.val ^^^ x.val = 0 := by decide

end AllATrivalent10
#print axioms AllATrivalent10.exact_trivalent_closure
#print axioms AllATrivalent10.profile_count
#print axioms AllATrivalent10.pure_exact_obstruction
#print axioms AllATrivalent10.pair_row_equal_dependency
