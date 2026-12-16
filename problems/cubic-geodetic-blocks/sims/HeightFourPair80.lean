import Std
namespace HeightFourPair80
set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- Literal 23-vertex core: p0..p4, q0..q4, w, z2,x2,z3,x3,
-- a22,b22,a23,b23,a32,b32,a33,b33.
def edges : List (Nat × Nat) :=
  [(0,1),(1,2),(2,3),(3,4),(4,0),(5,6),(6,7),(7,8),(8,9),(9,5),
   (0,10),(10,5),(2,11),(7,12),(3,13),(8,14),
   (11,15),(15,16),(16,12),(11,17),(17,18),(18,14),
   (13,19),(19,20),(20,12),(13,21),(21,22),(22,14)]
def V : List Nat := List.range 23
def edge (u v : Nat) : Bool := edges.contains (u,v) || edges.contains (v,u)
def dm : Array (Array Nat) := #[
  #[0,1,2,2,1,2,3,4,4,3,1,3,5,3,5,4,5,4,5,4,5,4,5],
  #[1,0,1,2,2,3,4,5,5,4,2,2,5,3,5,3,4,3,4,4,5,4,5],
  #[2,1,0,1,2,4,5,5,5,5,3,1,4,2,4,2,3,2,3,3,4,3,4],
  #[2,2,1,0,1,4,5,5,5,5,3,2,4,1,4,3,4,3,4,2,3,2,3],
  #[1,2,2,1,0,3,4,5,5,4,2,3,5,2,5,4,5,4,5,3,4,3,4],
  #[2,3,4,4,3,0,1,2,2,1,1,5,3,5,3,5,4,5,4,5,4,5,4],
  #[3,4,5,5,4,1,0,1,2,2,2,5,2,5,3,4,3,5,4,4,3,5,4],
  #[4,5,5,5,5,2,1,0,1,2,3,4,1,4,2,3,2,4,3,3,2,4,3],
  #[4,5,5,5,5,2,2,1,0,1,3,4,2,4,1,4,3,3,2,4,3,3,2],
  #[3,4,5,5,4,1,2,2,1,0,2,5,3,5,2,5,4,4,3,5,4,4,3],
  #[1,2,3,3,2,1,2,3,3,2,0,4,4,4,4,5,5,5,5,5,5,5,5],
  #[3,2,1,2,3,5,5,4,4,5,4,0,3,3,3,1,2,1,2,4,4,4,4],
  #[5,5,4,4,5,3,2,1,2,3,4,3,0,3,3,2,1,4,4,2,1,4,4],
  #[3,3,2,1,2,5,5,4,4,5,4,3,3,0,3,4,4,4,4,1,2,1,2],
  #[5,5,4,4,5,3,3,2,1,2,4,3,3,3,0,4,4,2,1,4,4,2,1],
  #[4,3,2,3,4,5,4,3,4,5,5,1,2,4,4,0,1,2,3,4,3,5,5],
  #[5,4,3,4,5,4,3,2,3,4,5,2,1,4,4,1,0,3,4,3,2,5,5],
  #[4,3,2,3,4,5,5,4,3,4,5,1,4,4,2,2,3,0,1,5,5,4,3],
  #[5,4,3,4,5,4,4,3,2,3,5,2,4,4,1,3,4,1,0,5,5,3,2],
  #[4,4,3,2,3,5,4,3,4,5,5,4,2,1,4,4,3,5,5,0,1,2,3],
  #[5,5,4,3,4,4,3,2,3,4,5,4,1,2,4,3,2,5,5,1,0,3,4],
  #[4,4,3,2,3,5,5,4,3,4,5,4,4,1,2,5,5,4,3,2,3,0,1],
  #[5,5,4,3,4,4,4,3,2,3,5,4,4,2,1,5,5,3,2,3,4,1,0]]
def dist (u v : Nat) : Nat := dm[u]![v]!
def ports : List Nat := [1,4,6,9,10,15,16,17,18,19,20,21,22]
-- A shortest path to each target has one decreasing neighbor at every
-- non-target vertex; all distances are <=5.
def coreCheck : Bool := V.all (fun u => V.all (fun v =>
  dist u v <= 5 && (dist u v == 0) == (u == v) &&
    V.all (fun t => !edge u t || dist u v <= dist t v + 1) &&
    (u == v || (V.filter (fun t => edge u t && dist t v + 1 == dist u v)).length == 1)))
theorem coreGeodetic : coreCheck = true := by decide

-- G_i= i, C_i=5+i, D_i=10+i, A=15. Height h is a Nat.
abbrev S := Nat × Nat
abbrev J := S × S
def pat (t i : Nat) : Nat × Nat :=
  if t < 5 then let j := (i+5-t)%5; (min j (5-j),t)
  else if t < 10 then let k:=t-5;let j:=(i+5-k)%5;
    ((#[0,0,1,1,1] : Array Nat)[j]!, ((#[0,1,1,3,0] : Array Nat)[j]!+k)%5)
  else if t < 15 then let k:=t-10;let j:=(i+5-k)%5;
    ((#[0,1,1,1,1] : Array Nat)[j]!, ((#[0,0,2,3,0] : Array Nat)[j]!+k)%5)
  else (0,i)
def f (s : S) (i : Nat) := s.2 + (pat s.1 i).1
def w (s : S) (i : Nat) := (pat s.1 i).2
def mv (s t : S) (outer : Bool := false) : Bool := (List.range 5).all (fun i =>
  let x:=f s i; let y:=f t i;
  (if outer then x<=y else x<=y+1) && y<=x+1 && (x==y || w s i == w t i))
def states : List S := (List.range 5).flatMap (fun h =>
  (List.range (if h+1<4 then 5 else if h+1==4 then 15 else 16)).map (fun t => (t,h+1)))
def corner (s : S) : Bool := (s.1==2 || s.1==3) && s.2<=3
def forbidden (s t : S) : Bool := (corner s && t==(7,4)) || (corner t && s==(7,4))
-- Endpoints exact profiles relative to the displayed pentagons.
def ep (u : Nat) : J := match u with
  | 1 => ((1,0),(0,3)) | 4 => ((4,0),(0,3))
  | 6 => ((0,3),(1,0)) | 9 => ((0,3),(4,0)) | 10 => ((0,1),(0,1))
  | 15 => ((2,2),(2,3)) | 16 => ((2,3),(2,2))
  | 17 => ((2,2),(3,3)) | 18 => ((2,3),(3,2))
  | 19 => ((3,2),(2,3)) | 20 => ((3,3),(2,2))
  | 21 => ((3,2),(3,3)) | _ => ((3,3),(3,2))
def epCheck : Bool := ports.all (fun u => (List.range 5).all (fun i =>
  f (ep u).1 i == dist u i && f (ep u).2 i == dist u (5+i)))
theorem endpointProfiles : epCheck = true := by decide

-- Enumerate one-pentagon exterior path projections first, then zip; this
-- independently covers every possible joint sequence without using metric
-- compatibility between P and Q, hence is a necessary-condition relaxation.
def singlePaths (s t : S) (k : Nat) : List (List S) :=
  match k with
  | 0 => []
  | 1 => (states.filter (fun a => mv s a true && mv t a true)).map (fun a => [a])
  | 2 => (states.filter (fun a => mv s a true)).flatMap (fun a =>
      (states.filter (fun b => mv a b && mv t b true)).map (fun b => [a,b]))
  | _ => (states.filter (fun a => mv s a true)).flatMap (fun a =>
      (states.filter (fun b => mv a b)).flatMap (fun b =>
        (states.filter (fun c => mv b c && mv t c true)).map (fun c => [a,b,c])))
def jointPaths (u v k : Nat) : List (List J) :=
  (singlePaths (ep u).1 (ep v).1 k).flatMap (fun a =>
    ((singlePaths (ep u).2 (ep v).2 k).map (fun b => a.zip b)).filter
      (fun p => p.all (fun (s,t) => !forbidden s t)))
def diagonals : List (Nat × Nat) := [(15,21),(15,22),(16,21),(16,22),(17,19),(17,20),(18,19),(18,20)]
def shortPairs : List (Nat × Nat × Nat) := ports.flatMap (fun u =>
  (ports.filter (· > u)).flatMap (fun v =>
    ([2,3,4].filter (fun l => l<dist u v && !(jointPaths u v (l-1)).isEmpty)).map (fun l => (u,v,l))))
-- Kernel computation of every permitted strictly shorter exterior path length.
-- Split into separate finite cases to keep reduction small.
def shortCheck (u : Nat) : Bool := (ports.filter (· > u)).all (fun v =>
  [2,3,4].all (fun l => if l < dist u v then
      ((jointPaths u v (l-1)).isEmpty == !(l==4 && diagonals.contains (u,v))) else true))
theorem shortcuts1 : shortCheck 1 = true := by decide
theorem shortcuts4 : shortCheck 4 = true := by decide
theorem shortcuts6 : shortCheck 6 = true := by decide
theorem shortcuts9 : shortCheck 9 = true := by decide
theorem shortcuts10 : shortCheck 10 = true := by decide
theorem shortcuts15 : shortCheck 15 = true := by decide
theorem shortcuts16 : shortCheck 16 = true := by decide
theorem shortcuts17 : shortCheck 17 = true := by decide
theorem shortcuts18 : shortCheck 18 = true := by decide
theorem shortcuts19 : shortCheck 19 = true := by decide
theorem shortcuts20 : shortCheck 20 = true := by decide
theorem shortcuts21 : shortCheck 21 = true := by decide
-- For unlike-letter diagonals, only the stated simultaneous C2 middle.
theorem mixed15_22 : jointPaths 15 22 3 = [[((2,3),(2,3)),((7,4),(7,4)),((3,3),(3,3))]] := by decide
theorem mixed16_21 : jointPaths 16 21 3 = [[((2,3),(2,3)),((7,4),(7,4)),((3,3),(3,3))]] := by decide
theorem mixed17_20 : jointPaths 17 20 3 = [[((2,3),(3,3)),((7,4),(7,4)),((3,3),(2,3))]] := by decide
theorem mixed18_19 : jointPaths 18 19 3 = [[((2,3),(3,3)),((7,4),(7,4)),((3,3),(2,3))]] := by decide
-- Adjacent corners of each four-pair block.
theorem diagonalDistances : (diagonals.all (fun (u,v) => dist u v == 5)) = true := by decide
-- All P/Q paths to every core vertex used in the proof are represented.
theorem noShortCoreEdge : (ports.all (fun u => ports.all (fun v =>
  u==v || (dist u v == 1) || (List.range 10).any (fun t => dist u t != dist v t)))) = true := by decide

-- If a convex core's gate p is absent from every nongated profile,
-- an edge from a gated p-sector to a state with no active p is impossible:
-- all target distances would have to remain equal, but their unique zero
-- minimum occurs at p on one side and at a different portal on the other.
theorem noDisjointGateEdge (h k d e : Nat) (hd : 0<d)
    (hp : h = k+e) (hq : h+d=k) : False := by omega

theorem layerCount (e n4 n : Nat) (he : e<=5) (hn4 : n4+2*e=40) (hn : 40+n4<=n) : 70<=n := by omega

#print axioms coreGeodetic
#print axioms endpointProfiles
#print axioms shortcuts1
#print axioms shortcuts4
#print axioms shortcuts6
#print axioms shortcuts9
#print axioms shortcuts10
#print axioms shortcuts15
#print axioms shortcuts16
#print axioms shortcuts17
#print axioms shortcuts18
#print axioms shortcuts19
#print axioms shortcuts20
#print axioms shortcuts21
#print axioms mixed15_22
#print axioms mixed16_21
#print axioms mixed17_20
#print axioms mixed18_19
#print axioms diagonalDistances
#print axioms noShortCoreEdge
#print axioms noDisjointGateEdge
#print axioms layerCount
end HeightFourPair80
