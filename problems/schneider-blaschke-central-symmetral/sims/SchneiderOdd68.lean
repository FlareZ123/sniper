import Std.Tactic

/-! Finite exact arithmetic certificate for the 5-dimensional shifted orbit polytope.
The native_decide declarations explicitly trust Lean compiler evaluation; the named
strict scalar checks and edge_3 use kernel reduction/omega.
The real convex-geometric interpretation and tangent-cone coverage theorem are proved
in the accompanying manuscript, not asserted as Lean theorems here. -/
namespace SchneiderOdd68
abbrev Vec := List Int
abbrev Perm := List Nat
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def G : List Perm := [
  [0, 1, 2, 3, 4, 5],
  [0, 1, 4, 5, 2, 3],
  [0, 2, 1, 3, 5, 4],
  [0, 2, 5, 4, 1, 3],
  [0, 3, 4, 2, 5, 1],
  [0, 3, 5, 1, 4, 2],
  [0, 4, 1, 5, 3, 2],
  [0, 4, 3, 2, 1, 5],
  [0, 5, 2, 4, 3, 1],
  [0, 5, 3, 1, 2, 4],
  [1, 0, 2, 5, 4, 3],
  [1, 0, 4, 3, 2, 5],
  [1, 2, 0, 5, 3, 4],
  [1, 2, 3, 4, 0, 5],
  [1, 3, 2, 4, 5, 0],
  [1, 3, 5, 0, 2, 4],
  [1, 4, 0, 3, 5, 2],
  [1, 4, 5, 2, 0, 3],
  [1, 5, 3, 0, 4, 2],
  [1, 5, 4, 2, 3, 0],
  [2, 0, 1, 4, 5, 3],
  [2, 0, 5, 3, 1, 4],
  [2, 1, 0, 4, 3, 5],
  [2, 1, 3, 5, 0, 4],
  [2, 3, 1, 5, 4, 0],
  [2, 3, 4, 0, 1, 5],
  [2, 4, 3, 0, 5, 1],
  [2, 4, 5, 1, 3, 0],
  [2, 5, 0, 3, 4, 1],
  [2, 5, 4, 1, 0, 3],
  [3, 0, 4, 1, 5, 2],
  [3, 0, 5, 2, 4, 1],
  [3, 1, 2, 0, 5, 4],
  [3, 1, 5, 4, 2, 0],
  [3, 2, 1, 0, 4, 5],
  [3, 2, 4, 5, 1, 0],
  [3, 4, 0, 1, 2, 5],
  [3, 4, 2, 5, 0, 1],
  [3, 5, 0, 2, 1, 4],
  [3, 5, 1, 4, 0, 2],
  [4, 0, 1, 2, 3, 5],
  [4, 0, 3, 5, 1, 2],
  [4, 1, 0, 2, 5, 3],
  [4, 1, 5, 3, 0, 2],
  [4, 2, 3, 1, 5, 0],
  [4, 2, 5, 0, 3, 1],
  [4, 3, 0, 5, 2, 1],
  [4, 3, 2, 1, 0, 5],
  [4, 5, 1, 3, 2, 0],
  [4, 5, 2, 0, 1, 3],
  [5, 0, 2, 1, 3, 4],
  [5, 0, 3, 4, 2, 1],
  [5, 1, 3, 2, 4, 0],
  [5, 1, 4, 0, 3, 2],
  [5, 2, 0, 1, 4, 3],
  [5, 2, 4, 3, 0, 1],
  [5, 3, 0, 4, 1, 2],
  [5, 3, 1, 2, 0, 4],
  [5, 4, 1, 0, 2, 3],
  [5, 4, 2, 3, 1, 0]
]

def compose (a b : Perm) : Perm := b.map (fun i => a.getD i 0)
def gens : List Perm := [[1,2,3,4,0,5],[5,4,2,3,1,0]]
def extend (xs : List Perm) : List Perm :=
  (xs ++ xs.flatMap (fun x => gens.map (compose x))).eraseDups
def closure : Nat -> List Perm
  | 0 => [[0,1,2,3,4,5]]
  | n+1 => extend (closure n)

def act (g : Perm) (x : Vec) : Vec := g.map (fun i => x.getD i 0)
def scale (s : Int) (x : Vec) : Vec := x.map (s * ·)
def add (x y : Vec) : Vec := List.zipWith (· + ·) x y
def dot (x y : Vec) : Int := (List.zipWith (· * ·) x y).sum
def seed : Vec := [-2,1,1,1,0,-1]
def O : List Vec := (G.map (fun g => act g seed)).eraseDups
def P6 : List (Vec × Int) := O.map (fun a => (a,1)) ++ O.map (fun a => (scale (-1) a,-1))
def P : List (Vec × Int) := P6.map (fun (a,s) => (a.take 5,s))
def yCoord (x : Vec) : Vec := (x.take 5).map (fun a => a - x.getD 5 0)

structure Rep where
  x : Vec
  w : Vec
  d : Int
  deriving Repr

def reps : List Rep := [
  ⟨[-5, 1, 1, 1, 1, 1], [-5, 1, 1, 1, 1, 1], 12⟩,
  ⟨[-1, 0, 0, 0, 1, 0], [-2, 1, 1, 1, -2, 1], 3⟩,
  ⟨[-7, -1, 5, -1, 5, -1], [-19, 11, -7, 11, -7, 11], 24⟩,
  ⟨[-4, -1, -1, 2, 2, 2], [-8, 7, 7, -2, -2, -2], 12⟩,
  ⟨[-23, -5, 1, 13, 1, 13], [-41, 37, 19, -17, 19, -17], 66⟩,
  ⟨[-4, -4, 5, -1, 5, -1], [-6, -6, -3, 9, -3, 9], 21⟩,
  ⟨[-7, -7, 5, 5, -1, 5], [-5, -5, -5, -5, 25, -5], 30⟩
]

def vertices : List (Vec × Int) := reps.flatMap fun r =>
  G.flatMap fun g => [1,-1].map fun s => (yCoord (scale s (act g r.x)), r.d)

def eqRational (x y : Vec × Int) : Bool := scale y.2 x.1 == scale x.2 y.1

def choose {α : Type} : List α → Nat → List (List α)
  | _, 0 => [[]]
  | [], _+1 => []
  | a::as, k+1 => (choose as k).map (a::·) ++ choose as (k+1)

def det : Nat → List Vec → Int
  | 0, _ => 1
  | n+1, rows => (List.range (n+1)).foldl (fun acc j =>
      acc + (if j%2 == 0 then 1 else -1) * (rows.headD []).getD j 0 *
        det n (rows.tail.map (fun r => r.eraseIdx j))) 0

def cross4 (rows : List Vec) : Vec := (List.range 5).map fun j =>
  (if j%2 == 0 then 1 else -1) * det 4 (rows.map (fun r => r.eraseIdx j))

def normalizeRay (r : Vec) : Vec :=
  let k := r.foldl (fun a b => Nat.gcd a b.natAbs) 0
  if k == 0 then r else r.map (fun z => z / Int.ofNat k)

def active (r : Rep) : List Vec := (P.filter (fun (a,_) => dot a (yCoord r.x) == r.d)).map Prod.fst

def feasibleRay (as : List Vec) (u : Vec) : Bool :=
  u.any (· != 0) && as.all (fun a => dot a u <= 0)

def rays (r : Rep) : List Vec :=
  let as := active r
  (((choose as 4).map (fun c => normalizeRay (cross4 c))).flatMap
    (fun u => [u,scale (-1) u])).filter (feasibleRay as) |>.eraseDups

def slackCheck (r : Rep) : Bool :=
  r.d > 0 && r.x.sum == 0 && r.w.sum == 0 && P.all (fun (a,s) =>
    let gap := r.d - dot a (yCoord r.x)
    let delta := dot a (yCoord r.w) - s*r.d
    gap >= 0 && Int.ofNat delta.natAbs <= 5*gap)

def rankCheck (r : Rep) : Bool := (choose (active r) 5).any (fun c => det 5 c != 0)

def leastBound (r : Rep) (u : Vec) : Option (Int × Int) :=
  P.foldl (fun best (a,_) =>
    let p := dot a u
    let gap := r.d - dot a (yCoord r.x)
    if p <= 0 then best else
      match best with
      | none => some (gap,p)
      | some (g,q) => if gap*q < g*p then some (gap,p) else best) none

def endpointCheck (r : Rep) (u : Vec) : Bool :=
  match leastBound r u with
  | none => false
  | some (gap,p) => gap > 0 && p > 0 &&
      vertices.any (fun v => eqRational (add (scale p (yCoord r.x)) (scale gap u),r.d*p) v)

def edgeCheck (r : Rep) : Bool :=
  let rs := rays r
  !rs.isEmpty && rs.all (endpointCheck r)

-- Group list is generated by the two specified permutations: iteration from
-- identity gives all listed elements, and it is closed under both generators.
theorem group_generated : ((closure 12).all G.contains &&
  G.all (closure 12).contains) = true := by native_decide

theorem group_closed : G.all (fun a => gens.all (fun b => G.contains (compose a b))) = true := by native_decide

theorem normal_facts : (O.length == 60 && (P6.map Prod.fst).eraseDups.length == 120 &&
  O.all (fun a => a.sum == 0 && dot a a == 8) &&
  (O.foldl add [0,0,0,0,0,0]) == [0,0,0,0,0,0]) = true := by native_decide

-- Exact feasibility and shift interpolation on all seven orbit representatives.
theorem slack_all : reps.all slackCheck = true := by native_decide

theorem rank_all : reps.all rankCheck = true := by native_decide

theorem edge_1 : edgeCheck (reps.getD 0 (reps.headD ⟨[],[],1⟩)) = true := by native_decide

theorem edge_2 : edgeCheck (reps.getD 1 (reps.headD ⟨[],[],1⟩)) = true := by native_decide

theorem edge_3 : edgeCheck (reps.getD 2 (reps.headD ⟨[],[],1⟩)) = true := by decide

theorem edge_4 : edgeCheck (reps.getD 3 (reps.headD ⟨[],[],1⟩)) = true := by native_decide

theorem edge_5 : edgeCheck (reps.getD 4 (reps.headD ⟨[],[],1⟩)) = true := by native_decide

theorem edge_6 : edgeCheck (reps.getD 5 (reps.headD ⟨[],[],1⟩)) = true := by native_decide

theorem edge_7 : edgeCheck (reps.getD 6 (reps.headD ⟨[],[],1⟩)) = true := by native_decide

-- Strict kernel-checked scalar implications at the explicit t=1/20.
theorem shift_margin (gap delta : Int) (h : 0 ≤ gap)
    (lo : -5*gap ≤ delta) (hi : delta ≤ 5*gap) :
    0 ≤ 20*gap + delta ∧ 0 ≤ 20*gap-delta := by omega

theorem strict_facet : (21: Int)*7 < 19*8 := by decide

theorem slack_first : slackCheck (reps.getD 0 (reps.headD ⟨[],[],1⟩)) = true := by decide

#print axioms shift_margin
#print axioms strict_facet
#print axioms slack_first
#print axioms group_generated
#print axioms group_closed
#print axioms normal_facts
#print axioms slack_all
#print axioms rank_all
#print axioms edge_1
#print axioms edge_2
#print axioms edge_3
#print axioms edge_4
#print axioms edge_5
#print axioms edge_6
#print axioms edge_7

end SchneiderOdd68
