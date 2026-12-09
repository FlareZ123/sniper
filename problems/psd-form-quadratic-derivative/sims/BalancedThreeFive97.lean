import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace BalancedThreeFive97

abbrev Ray := List Int

def choose : Nat → List Int → List (List Int)
  | 0, _ => [[]]
  | _+1, [] => []
  | k+1, a::as => (choose k as).map (a::·) ++ choose (k+1) as

def e (k : Nat) (x : List Int) : Int := ((choose k x).map List.prod).sum

def vec (z : Ray) : List Int :=
  let x := z.take 3
  let y := z.drop 3
  let s := x.sum
  let a := e 2 x
  let b := e 2 y
  let c := e 3 x
  let d := e 4 y
  let f := e 5 y
  [c*c,b*d,b^3,a*d,a*b*b,a*a*b,a^3,s*f,s*b*c,s*a*c,
   s*s*d,s*s*b*b,s*s*a*b,s*s*a*a,s^3*c,s^4*b,s^4*a,s^6]

def good (z : Ray) : Bool := z.length == 8 && z.sum == 0 && (z.map (·^3)).sum == 0

def cert : List (Ray × Int) := [
  ([-1,1,1,-1,-1,0,0,1],16),
  ([0,0,1,-1,-1,0,0,1],128),
  ([-1,0,1,-1,-1,0,1,1],32),
  ([0,0,0,-1,-1,0,1,1],40),
  ([-1,1,1,-1,0,0,0,0],40),
  ([0,0,1,-1,0,0,0,0],32),
  ([-1,0,1,-1,0,0,0,1],128),
  ([0,0,0,-1,0,0,0,1],16)]

def W : List Ray := (choose 2 [0,1,2]).flatMap (fun x =>
  (choose 2 [3,4,5,6,7]).map (fun y => (List.range 8).map (fun k =>
    if (x++y).contains (Int.ofNat k) then 1 else -1)))

def v : Ray := [1,1,-1,1,1,-1,-1,-1]

def add (x y : List Int) := List.zipWith (·+·) x y
def scale (a : Int) (x : List Int) := x.map (a*·)
def sumV (xs : List (List Int)) := xs.foldl add (List.replicate 18 0)
def ev (u : Ray) (t : Int) : List Int :=
  add (add (vec (add v (scale t u))) (vec (add v (scale (-t) u)))) (scale (-2) (vec v))
-- Clear coefficient denominators by 360: 3/4, -3/40, 1/180.
def mix360 (u : Ray) : List Int :=
  add (add (scale 270 (ev u 1)) (scale (-27) (ev u 2))) (scale 2 (ev u 3))

def target15 : List Int := [65,-162,-936,-41,-308,-226,-225,-9,34,65,9,180,34,65,-65,-162,-65,225]

theorem raysValid : W.length = 30 ∧ W.all good = true ∧ cert.all (fun zw => good zw.1 && zw.2>0) = true := by decide

theorem targetCheck : sumV (W.map mix360) = scale 720 target15 := by decide

theorem reserveCheck : sumV (cert.map (fun zw => scale zw.2 (vec zw.1))) = add target15 (scale (-9) (vec v)) := by decide

theorem cost : 16*5=10*(5+3) ∧ 5+10+1=16 := by decide

end BalancedThreeFive97

#print axioms BalancedThreeFive97.raysValid
#print axioms BalancedThreeFive97.targetCheck
#print axioms BalancedThreeFive97.reserveCheck
#print axioms BalancedThreeFive97.cost
