import Std
namespace ElevenGrid
set_option maxHeartbeats 0
set_option maxRecDepth 10000

def G : List Nat := [4,5,6,8,9,10,12,16,17,18,19]
def syndrome (m : Nat) : Nat := ((List.range 11).filter (fun i => m.testBit i)).foldl (fun s i => s ^^^ G[i]!) 0
def am (i : Nat) : Nat := [0,3,5,6][i]!
def dm (i : Nat) : Nat := if i=0 then 0 else 1 ||| (1 <<< i)
def halfMasks : List Nat := (List.range 4).flatMap fun i => (List.range 4).flatMap fun j =>
  let t := dm (i ^^^ j)
  [am i ||| (am j <<< 3) ||| (t <<< 7), am i ||| (am j <<< 3) ||| ((15 ^^^ t) <<< 7)]
def allMasks : List Nat := halfMasks ++ halfMasks.map (fun m => 2047 ^^^ m)
theorem masks_exact : ((List.range 2048).all fun m => (syndrome m == 0) == allMasks.contains m) = true := by decide
theorem masks_distinct : allMasks.length = 64 ∧ allMasks.Nodup := by decide

def virtMask (m : Nat) : Nat := (List.range 4).foldl (fun s j => if m.testBit j then s ||| [9,18,36,64][j]! else s) 0
def coreMasks : List Nat := ((List.range 16).filter (fun m => ((List.range 4).filter (fun i => m.testBit i)).length % 2 == 0)).map virtMask
theorem core_exact : ((List.range 128).all fun m => (syndrome m == 0) == coreMasks.contains m) = true := by decide

def lin (b : List Nat) (x : Nat) : Nat := (List.range 5).foldl (fun s i => if x.testBit i then s ^^^ b[i]! else s) 0
def basisPerm (p : List Nat) : List Nat :=
  let a := [4,5,6][p[0]!]!
  [a ^^^ [4,5,6][p[1]!]!, a ^^^ [4,5,6][p[2]!]!, a, a ^^^ 12, 16]
def perms : List (List Nat) := [[0,1,2],[0,2,1],[1,0,2],[1,2,0],[2,0,1],[2,1,0]]
def bases : List (List Nat) := perms.map basisPerm ++ [[1,2,8,4,16]] ++ (List.range 4).map (fun t => [1,2,4,8,16 ^^^ t])
def valid (b : List Nat) : Bool :=
  (List.range 32).all (fun x => ((List.range 32).filter (fun y => lin b y == lin b x)).length == 1) &&
  (List.range 32).all (fun x => (G.contains x == G.contains (lin b x)) && ((x<4) == (lin b x<4)))
theorem symmetries_valid : bases.all valid = true := by decide

theorem virtual_inverse (z a b c : Fin 3) :
  z = (z+a+b+c) - ((z+a)+(z+b)+(z+c)) := by revert z a b c; decide

theorem core_inverse (a b c : Fin 3) :
  a = -((a+b)+(a+c)-(b+c)) ∧ b = -((a+b)+(b+c)-(a+c)) ∧ c = -((a+c)+(b+c)-(a+b)) := by revert a b c; decide

theorem exterior_inverse (a b c d : Fin 3) :
  a = -((a+b)+(a+c)+(a+d)-(a+b+c+d)) := by revert a b c d; decide

theorem exterior_box (x y w : Fin 3) :
  w = -((x+w)+(y+w)-(x+y)) := by revert x y w; decide

theorem exterior_translate (x w0 w1 : Fin 3) :
  x+w1 = (x+w0)+(w0+w1)+w0 := by revert x w0 w1; decide

#print axioms masks_exact
#print axioms masks_distinct
#print axioms core_exact
#print axioms symmetries_valid
#print axioms virtual_inverse
#print axioms core_inverse
#print axioms exterior_inverse
#print axioms exterior_box
#print axioms exterior_translate
end ElevenGrid
