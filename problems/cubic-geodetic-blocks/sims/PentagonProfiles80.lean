import Std

/- Exact finite certificate for A80's adjacent-pentagon obstruction.
   Vertices a,b,c,d,e,f,u,v,x,y; ports a,c,d,f,x,y.
   3 in a weight vector marks an inactive port (not a distance).
   This checks finite profile data; graph-to-profile reduction is analytic. -/
namespace PentagonProfiles80
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def distances : List (List Nat) := [
 [0,1,2,2,3,3,1,2,2,3],
 [2,1,0,3,3,2,2,1,2,3],
 [2,3,3,0,1,2,1,2,3,2],
 [3,3,2,2,1,0,2,1,3,2],
 [2,1,2,3,2,3,3,3,0,1],
 [3,2,3,2,1,2,3,3,1,0]]
def portVertex : List Nat := [0,2,3,5,8,9]
def indices := List.range 6
def targets := List.range 10

def weightVectors : Nat → List (List Nat)
 | 0 => [[]]
 | n+1 => (List.range 4).flatMap (fun w => (weightVectors n).map (fun ws => w::ws))

def cost (ws : List Nat) (p v : Nat) : Nat :=
 if ws[p]! == 3 then 100 else ws[p]! + distances[p]![v]!
def low (ws : List Nat) (v : Nat) : Nat :=
 indices.foldl (fun m p => min m (cost ws p v)) 100
def win (ws : List Nat) (v : Nat) : List Nat :=
 indices.filter (fun p => cost ws p v == low ws v)
def legal (ws : List Nat) : Bool :=
 ws.contains 0 && targets.all (fun v => (win ws v).length == 1) &&
 indices.all (fun p => ws[p]! == 3 || win ws portVertex[p]! == [p])

def table : List (List Nat) := [
 [0,1,1,0,1,1], [0,1,1,0,3,3], [0,3,1,2,1,3], [0,3,1,2,3,2],
 [0,3,1,3,3,0], [0,3,3,2,1,1], [0,3,3,3,3,3], [1,0,0,1,1,1],
 [1,0,0,1,3,3], [1,1,2,2,0,3], [1,1,3,3,0,0], [1,2,0,3,2,3],
 [1,2,0,3,3,1], [1,3,0,3,0,3], [1,3,3,1,0,0], [2,1,3,0,2,3],
 [2,1,3,0,3,1], [2,2,1,1,3,0], [2,3,3,0,1,1], [3,0,2,1,1,3],
 [3,0,2,1,3,2], [3,0,2,3,1,1], [3,0,3,1,3,0], [3,0,3,3,3,3],
 [3,1,1,3,0,0], [3,1,3,0,0,3], [3,2,0,3,1,1], [3,3,0,3,3,3],
 [3,3,1,1,0,0], [3,3,3,0,3,3], [3,3,3,3,0,3], [3,3,3,3,3,0]]

theorem table_complete : (weightVectors 6).filter legal = table := by decide

def activeCount (ws : List Nat) := (ws.filter (· != 3)).length

theorem boundary_weight_one : table.all (fun ws =>
  activeCount ws == 1 || (ws.filter (· == 0)).length != 1 || ws.contains 1) = true := by decide

def profileCount := table.length
def states := List.range profileCount
def gated (i : Nat) := activeCount table[i]! == 1

def values (i : Nat) := targets.map (low table[i]!)
def winners (i : Nat) := targets.map (fun v => (win table[i]! v).head!)
def profileData : List (List Nat × List Nat) := [
 ([0,1,1,1,1,0,1,1,1,1],[0,0,1,2,3,3,0,3,4,5]),
 ([0,1,1,1,1,0,1,1,2,2],[0,0,1,2,3,3,0,3,0,3]),
 ([0,1,2,1,2,2,1,2,1,2],[0,0,0,2,2,3,0,0,4,4]),
 ([0,1,2,1,2,2,1,2,2,2],[0,0,0,2,2,3,0,0,0,5]),
 ([0,1,2,1,1,2,1,2,1,0],[0,0,0,2,5,5,0,0,5,5]),
 ([0,1,2,2,2,2,1,2,1,1],[0,0,0,0,5,3,0,0,4,5]),
 ([0,1,2,2,3,3,1,2,2,3],[0,0,0,0,0,0,0,0,0,0]),
 ([1,1,0,0,1,1,1,1,1,1],[0,1,1,2,2,3,2,1,4,5]),
 ([1,1,0,0,1,1,1,1,2,2],[0,1,1,2,2,3,2,1,1,2]),
 ([1,1,1,2,2,2,2,2,0,1],[0,4,1,2,4,3,0,1,4,4]),
 ([1,1,1,2,1,2,2,2,0,0],[0,4,1,5,5,5,0,1,4,5]),
 ([1,2,2,0,1,2,1,2,2,2],[0,0,1,2,2,2,2,2,4,2]),
 ([1,2,2,0,1,2,1,2,2,1],[0,0,1,2,2,2,2,2,5,5]),
 ([1,1,2,0,1,2,1,2,0,1],[0,4,4,2,2,2,2,2,4,4]),
 ([1,1,2,2,1,1,2,2,0,0],[0,4,4,5,5,3,0,3,4,5]),
 ([2,2,1,2,1,0,2,1,2,2],[0,1,1,3,3,3,3,3,4,3]),
 ([2,2,1,2,1,0,2,1,2,1],[0,1,1,3,3,3,3,3,5,5]),
 ([2,2,2,1,1,1,2,2,1,0],[0,5,1,2,5,3,2,3,5,5]),
 ([2,2,2,2,1,0,2,1,1,1],[0,4,3,3,3,3,3,3,4,5]),
 ([2,1,0,2,2,1,2,1,1,2],[1,1,1,2,3,3,1,1,4,4]),
 ([2,1,0,2,2,1,2,1,2,2],[1,1,1,2,3,3,1,1,1,5]),
 ([2,1,0,2,2,2,2,1,1,1],[1,1,1,2,5,1,1,1,4,5]),
 ([2,1,0,2,1,1,2,1,1,0],[1,1,1,5,5,3,1,1,5,5]),
 ([2,1,0,3,3,2,2,1,2,3],[1,1,1,1,1,1,1,1,1,1]),
 ([2,1,1,1,1,2,2,2,0,0],[4,4,1,2,5,5,2,1,4,5]),
 ([2,1,1,2,1,0,2,1,0,1],[4,4,1,3,3,3,3,3,4,4]),
 ([2,2,2,0,1,2,1,2,1,1],[2,4,1,2,2,2,2,2,4,5]),
 ([2,3,3,0,1,2,1,2,3,2],[2,2,2,2,2,2,2,2,2,2]),
 ([2,1,2,1,1,1,2,2,0,0],[4,4,4,2,5,3,2,3,4,5]),
 ([3,3,2,2,1,0,2,1,3,2],[3,3,3,3,3,3,3,3,3,3]),
 ([2,1,2,3,2,3,3,3,0,1],[4,4,4,4,4,4,4,4,4,4]),
 ([3,2,3,2,1,2,3,3,1,0],[5,5,5,5,5,5,5,5,5,5])]

theorem profile_data_complete : states.map (fun i => (values i, winners i)) = profileData := by decide


structure Move where
  dest : Nat
  shift : Int
  down : Nat
  deriving Repr, DecidableEq, Inhabited

def makeMove (i j : Nat) (delta : Int) : Option Move :=
 let f := profileData[i]!.1
 let g := profileData[j]!.1
 let p := profileData[i]!.2
 let q := profileData[j]!.2
 let diff := targets.map (fun v => (Int.ofNat g[v]!) + delta - Int.ofNat f[v]!)
 if targets.all (fun v => -1 <= diff[v]! && diff[v]! <= 1 &&
      (diff[v]! == 0 || p[v]! == q[v]!)) then
   some ⟨j, delta, targets.foldl (fun m v => if diff[v]! == -1 then m + 2^v else m) 0⟩
 else none

def moves (i : Nat) := states.flatMap (fun j =>
  ([-1,0,1] : List Int).filterMap (makeMove i j))
def moveTable : List (List Move) := [
 [⟨0,-1,1023⟩,⟨0,0,0⟩,⟨0,1,0⟩,⟨1,-1,255⟩,⟨2,-1,331⟩,⟨3,-1,75⟩,⟨5,-1,835⟩,⟨7,0,12⟩,⟨15,-1,180⟩,⟨16,-1,692⟩,⟨18,-1,944⟩],
 [⟨0,1,0⟩,⟨1,-1,1023⟩,⟨1,0,0⟩,⟨1,1,0⟩,⟨8,0,12⟩],
 [⟨0,1,32⟩,⟨2,-1,1023⟩,⟨2,0,0⟩,⟨2,1,0⟩,⟨6,-1,199⟩,⟨11,0,24⟩,⟨13,0,792⟩],
 [⟨0,1,32⟩,⟨3,-1,1023⟩,⟨3,0,0⟩,⟨3,1,0⟩,⟨6,-1,455⟩,⟨11,0,24⟩,⟨12,0,536⟩],
 [⟨4,-1,1023⟩,⟨4,0,0⟩,⟨4,1,0⟩,⟨12,0,8⟩],
 [⟨0,1,32⟩,⟨5,-1,1023⟩,⟨5,0,0⟩,⟨5,1,0⟩,⟨14,0,816⟩],
 [⟨2,1,0⟩,⟨3,1,0⟩,⟨6,-1,1023⟩,⟨6,0,0⟩,⟨6,1,0⟩],
 [⟨0,0,33⟩,⟨7,-1,1023⟩,⟨7,0,0⟩,⟨7,1,0⟩,⟨8,-1,255⟩,⟨11,-1,89⟩,⟨12,-1,601⟩,⟨19,-1,422⟩,⟨20,-1,166⟩,⟨21,-1,902⟩,⟨26,-1,856⟩],
 [⟨1,0,33⟩,⟨7,1,0⟩,⟨8,-1,1023⟩,⟨8,0,0⟩,⟨8,1,0⟩],
 [⟨9,-1,1023⟩,⟨9,0,0⟩,⟨9,1,0⟩,⟨30,-1,786⟩],
 [⟨10,-1,1023⟩,⟨10,0,0⟩,⟨10,1,0⟩,⟨30,-1,258⟩],
 [⟨2,0,259⟩,⟨3,0,3⟩,⟨7,1,4⟩,⟨11,-1,1023⟩,⟨11,0,0⟩,⟨11,1,0⟩,⟨27,-1,760⟩],
 [⟨3,0,3⟩,⟨4,0,771⟩,⟨7,1,4⟩,⟨12,-1,1023⟩,⟨12,0,0⟩,⟨12,1,0⟩,⟨27,-1,248⟩],
 [⟨2,0,1⟩,⟨13,-1,1023⟩,⟨13,0,0⟩,⟨13,1,0⟩],
 [⟨5,0,65⟩,⟨14,-1,1023⟩,⟨14,0,0⟩,⟨14,1,0⟩,⟨18,0,160⟩],
 [⟨0,1,1⟩,⟨15,-1,1023⟩,⟨15,0,0⟩,⟨15,1,0⟩,⟨19,0,262⟩,⟨20,0,6⟩,⟨29,-1,760⟩],
 [⟨0,1,1⟩,⟨16,-1,1023⟩,⟨16,0,0⟩,⟨16,1,0⟩,⟨20,0,6⟩,⟨22,0,774⟩,⟨29,-1,248⟩],
 [⟨17,-1,1023⟩,⟨17,0,0⟩,⟨17,1,0⟩,⟨31,-1,786⟩],
 [⟨0,1,1⟩,⟨14,0,771⟩,⟨18,-1,1023⟩,⟨18,0,0⟩,⟨18,1,0⟩],
 [⟨7,1,8⟩,⟨15,0,48⟩,⟨19,-1,1023⟩,⟨19,0,0⟩,⟨19,1,0⟩,⟨23,-1,199⟩,⟨25,0,816⟩],
 [⟨7,1,8⟩,⟨15,0,48⟩,⟨16,0,560⟩,⟨20,-1,1023⟩,⟨20,0,0⟩,⟨20,1,0⟩,⟨23,-1,455⟩],
 [⟨7,1,8⟩,⟨21,-1,1023⟩,⟨21,0,0⟩,⟨21,1,0⟩,⟨24,0,792⟩],
 [⟨16,0,32⟩,⟨22,-1,1023⟩,⟨22,0,0⟩,⟨22,1,0⟩],
 [⟨19,1,0⟩,⟨20,1,0⟩,⟨23,-1,1023⟩,⟨23,0,0⟩,⟨23,1,0⟩],
 [⟨21,0,132⟩,⟨24,-1,1023⟩,⟨24,0,0⟩,⟨24,1,0⟩,⟨26,0,72⟩],
 [⟨19,0,4⟩,⟨25,-1,1023⟩,⟨25,0,0⟩,⟨25,1,0⟩],
 [⟨7,1,4⟩,⟨24,0,774⟩,⟨26,-1,1023⟩,⟨26,0,0⟩,⟨26,1,0⟩],
 [⟨11,1,0⟩,⟨12,1,0⟩,⟨27,-1,1023⟩,⟨27,0,0⟩,⟨27,1,0⟩],
 [⟨28,-1,1023⟩,⟨28,0,0⟩,⟨28,1,0⟩,⟨31,-1,528⟩],
 [⟨15,1,0⟩,⟨16,1,0⟩,⟨29,-1,1023⟩,⟨29,0,0⟩,⟨29,1,0⟩],
 [⟨9,1,0⟩,⟨10,1,0⟩,⟨30,-1,1023⟩,⟨30,0,0⟩,⟨30,1,0⟩],
 [⟨17,1,0⟩,⟨28,1,0⟩,⟨31,-1,1023⟩,⟨31,0,0⟩,⟨31,1,0⟩]]

theorem move_table_complete : states.map moves = moveTable := by decide


def partition (a b c : Nat) : Bool :=
 (a &&& b) == 0 && (a &&& c) == 0 && (b &&& c) == 0 &&
 (a ||| b ||| c) == 1023

def birth (live : List Nat) (i : Nat) : Bool :=
 let opts := moveTable[i]!.filter (fun m => live.contains m.dest &&
  !(m.dest == i && m.shift == -1))
 opts.any (fun a => opts.any (fun b => opts.any (fun c => partition a.down b.down c.down)))

def prune (live : List Nat) := live.filter (fun i => gated i || birth live i)
def after1 : List Nat := [0,2,3,6,7,11,12,15,16,19,20,23,27,29,30,31]
def after2 : List Nat := [0,3,6,7,11,15,20,23,27,29,30,31]
def after3 : List Nat := [6,23,27,29,30,31]

theorem elimination_one : prune states = after1 := by decide
theorem elimination_two : prune after1 = after2 := by decide
theorem elimination_three : prune after2 = after3 := by decide
theorem survivors_gated : after3.all gated = true := by decide

#print axioms table_complete
#print axioms profile_data_complete
#print axioms move_table_complete
#print axioms boundary_weight_one
#print axioms elimination_one
#print axioms elimination_two
#print axioms elimination_three
#print axioms survivors_gated
end PentagonProfiles80
