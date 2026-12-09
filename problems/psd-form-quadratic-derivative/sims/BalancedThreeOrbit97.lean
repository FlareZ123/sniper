import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace BalancedThreeOrbit97

abbrev Block := List Int
abbrev Ray := Block × Block

def e2 : Block → Int
  | [a,b,c,d] => a*b+a*c+a*d+b*c+b*d+c*d
  | _ => 0

def e3 : Block → Int
  | [a,b,c,d] => a*b*c+a*b*d+a*c*d+b*c*d
  | _ => 0

def e4 : Block → Int
  | [a,b,c,d] => a*b*c*d
  | _ => 0

def ok (z : Ray) : Bool := z.1.sum == z.2.sum && e3 z.1 == e3 z.2

def vec (z : Ray) : List Int :=
  let x := z.1
  let y := z.2
  let s := x.sum
  let a := e2 x
  let b := e2 y
  let c := e3 x
  let d := e4 x
  let f := e4 y
  [c*c,a*f+b*d,a*d+b*f,a*a*b+b*b*a,a^3+b^3,
   s*(a+b)*c,s*s*(d+f),s*s*a*b,s*s*(a*a+b*b),s^3*c,s^4*(a+b),s^6]

def cert : List (Ray × Int) := [
  (([-1,0,0,1],[-1,0,0,1]),2182382618),
  (([-2,0,0,3],[-2,0,0,3]),5391588),
  (([-1,-1,1,3],[-1,-1,1,3]),6078150),
  (([-1,-1,1,3],[-1,0,1,2]),12870000),
  (([-1,-1,1,3],[-1,1,1,1]),46296900),
  (([-1,-1,3,3],[-1,-1,3,3]),487500),
  (([-1,0,0,3],[0,0,1,1]),33277725),
  (([0,0,0,2],[0,0,1,1]),1180717200),
  (([0,0,1,1],[0,0,1,1]),1250066883),
  (([-1,0,1,3],[-1,0,1,3]),8273200),
  (([0,0,2,3],[0,0,2,3]),6270648),
  (([2,2,2,3],[2,2,2,3]),11700)]

def scale (a : Int) (xs : List Int) : List Int := xs.map (a * ·)
def add (xs ys : List Int) : List Int := List.zipWith (· + ·) xs ys
def sumV (xs : List (List Int)) : List Int := xs.foldl add (List.replicate 12 0)

def targetB : List Int := [1,0,-2,-4,-12,4,2,28,80,-4,240,640]

theorem raysValid : cert.all (fun zw => ok zw.1 && zw.2 > 0) = true := by decide

theorem bernsteinControl :
  sumV (cert.map (fun zw => scale zw.2 (vec zw.1))) = scale 428290200 targetB := by decide

def blockGrid : List Block := [[2,0,0,0],[0,2,0,0],[0,0,2,0],[0,0,0,2]]
def blockZero : List Block := [[1,1,-1,-1],[1,-1,1,-1],[1,-1,-1,1],[-1,1,1,-1],[-1,1,-1,1],[-1,-1,1,1]]
def grid : List Ray := blockGrid.flatMap (fun x => blockGrid.map (fun y => (x,y)))
def zero : List Ray := (blockZero.take 3).flatMap (fun x => blockZero.map (fun y => (x,y)))
def g : Ray := ([2,0,0,0],[2,0,0,0])
def z : Ray := ([1,1,-1,-1],[1,1,-1,-1])

def shift (v u : Ray) (t : Int) : Ray := (add v.1 (scale t u.1),add v.2 (scale t u.2))
def ev (v u : Ray) (t : Int) : List Int :=
  add (add (vec (shift v u t)) (vec (shift v u (-t)))) (scale (-2) (vec v))

def mix360 (v u : Ray) : List Int :=
  add (add (scale 270 (ev v u 1)) (scale (-27) (ev v u 2))) (scale 2 (ev v u 3))

def mixsum (v : Ray) (U : List Ray) : List Int := sumV (U.map (mix360 v))

theorem fourTargets :
  mixsum g grid = scale (360*16) [0,0,0,0,0,0,0,36,96,0,384,960] ∧
  mixsum g zero = scale (360*18) [0,0,0,0,0,0,0,0,32,-16,-64,0] ∧
  mixsum z grid = scale (360*16) [4,0,-8,-16,-48,16,8,16,32,0,0,0] ∧
  mixsum z zero = scale (120*18) [0,-20,-52,-208,-336,0,0,0,0,0,0,0] := by decide

abbrev Edge := Nat × Nat

def edges : List Edge := (List.range 3).flatMap (fun i => [3,4,5].map (fun j => (i,j)))
def pairs : List (Edge × Edge) := edges.zipIdx |>.flatMap (fun (e,i) => (edges.drop (i+1)).map (fun f => (e,f)))
def amp (e : Edge) (i : Nat) : Int := if i == e.1 || i == e.2 then 1 else 0
def crossing (i j : Nat) : Int := if (i<3) != (j<3) then 1 else 0

def energy (i j k : Nat) : Int :=
  (pairs.map (fun (e,f) => (amp e i+amp f i)*(amp e j+amp f j)*(amp e k+amp f k))).sum +
  if i==j && j==k then 72 else 0

def expected (i j k : Nat) : Int :=
  if i==k then 114
  else if i==j then if crossing i k == 1 then 20 else 9
  else if j==k then if crossing i j == 1 then 20 else 9
  else 3*(crossing i j+crossing i k+crossing j k)

def triples : List (Nat × Nat × Nat) := (List.range 6).flatMap (fun i =>
  (List.range 6).flatMap (fun j => (List.range 6).filterMap (fun k =>
    if i≤j ∧ j≤k then some (i,j,k) else none)))

theorem energyMoments : triples.length = 56 ∧
  triples.all (fun (i,j,k) => energy i j k == expected i j k) = true := by decide

theorem cost : 16 * 9 = (9+7)*9 ∧ 7+9=16 ∧ 1+9<16 := by decide

end BalancedThreeOrbit97

#print axioms BalancedThreeOrbit97.raysValid
#print axioms BalancedThreeOrbit97.bernsteinControl
#print axioms BalancedThreeOrbit97.fourTargets
#print axioms BalancedThreeOrbit97.energyMoments
#print axioms BalancedThreeOrbit97.cost
