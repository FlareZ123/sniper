import Std
set_option maxHeartbeats 0
namespace CubeMixture44

def nodes : List (List Nat) := (List.range 3).flatMap fun a => (List.range 3).flatMap fun b => (List.range 3).map fun c => [a,b,c]
def ix : List Nat := [0,1,2]
def pairIx : List (Nat × Nat) := [(0,1),(0,2),(1,2)]
def inCube (m v : List Nat) : Bool := ix.all fun i => m[i]! != v[i]!
def hamming (v u : List Nat) : Nat := (ix.filter fun i => v[i]! != u[i]!).length
def sign (n : Nat) : Int := if n % 2 == 0 then 1 else -1
def h (m v : List Nat) : Int :=
  if inCube m v then sign ((ix.filter fun i => v[i]! == (if m[i]! == 2 then 1 else 2)).length) else 0
def features (v : List Nat) : List Int :=
  [(1:Int)] ++ (ix.flatMap fun i => [1,2].map fun x => if v[i]! == x then (1:Int) else 0) ++
  (pairIx.flatMap fun (i,j) => [1,2].flatMap fun x => [1,2].map fun y => if v[i]! == x && v[j]! == y then (1:Int) else 0)
def total (xs : List Int) : Int := xs.foldl (· + ·) 0

theorem cubeCounts : nodes.length = 27 ∧ nodes.all (fun m => (nodes.filter (inCube m)).length == 8) = true := by decide +kernel

theorem degreeTwoAnnihilation : nodes.all (fun m => (List.range 19).all fun j => total (nodes.map fun v => h m v * (features v)[j]!) == 0) = true := by decide +kernel

theorem parityProducts : nodes.all (fun m => nodes.all fun v => nodes.all fun u => if inCube m v && inCube m u then h m v * h m u == sign (hamming v u) else h m v * h m u == 0) = true := by decide +kernel

def invNum (m v : List Nat) : Int := sign (3-hamming m v)
theorem cubeInverse : nodes.all (fun m => nodes.all fun n => total (nodes.map fun v => if inCube n v then invNum m v else 0) == (if m==n then 8 else 0)) = true := by decide +kernel

-- Cauchy's exact square completion for d+(b+c)/2, with a,b,c here square roots.
theorem pairBoundIdentity (d b c : Rat) :
  6*(d*d+b*b+c*c)-(2*d+b+c)*(2*d+b+c) = (d-2*b)*(d-2*b)+(d-2*c)*(d-2*c)+(b-c)*(b-c) := by grind

theorem strictBudget : (3:Rat)/2 < (5/4)*(5/4) ∧ 1+3*(5/4:Rat) = 19/4 ∧ 32-(27:Rat)-19/4 = 1/4 ∧ 64*27 < 109*16 := by decide +kernel

theorem uniformThirdBudget : 3*9=27 ∧ 32-27=5 ∧ (27:Rat)/2+2 < 16 := by decide +kernel

-- Coupled diagonal-dominance estimate: average over the eight local cubes.
theorem ddRatios : ((4:Rat)/9)/((1:Rat)/4) = (16:Rat)/9 ∧ ((1:Rat)/9)/((1:Rat)/16) = (16:Rat)/9 ∧ (7:Rat)/3-16/9 = 5/9 := by decide +kernel

#print axioms cubeCounts
#print axioms degreeTwoAnnihilation
#print axioms parityProducts
#print axioms cubeInverse
#print axioms pairBoundIdentity
#print axioms strictBudget
#print axioms uniformThirdBudget
#print axioms ddRatios
end CubeMixture44
