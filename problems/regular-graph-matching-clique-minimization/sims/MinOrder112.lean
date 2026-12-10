import Std
namespace MinOrder112

abbrev Poly := List Int

def add : Poly → Poly → Poly
  | [], b => b
  | a, [] => a
  | x::xs, y::ys => (x+y)::add xs ys

def mul : Poly → Poly → Poly
  | _, [] => []
  | [], _ => []
  | x::xs, b => add (b.map (x * ·)) (0::mul xs b)

def pow (a : Poly) : Nat → Poly
  | 0 => [1]
  | n+1 => mul a (pow a n)

def K : Poly := [1,15,45,15]
def q : Poly := [1,3,9,-9]

-- Maintain s*p=r+q*t. Clear denominators by multiplying all by 9
-- whenever a negative high coefficient is eliminated.
def certStep (srt : Int × Poly × Poly) (j : Nat) : Int × Poly × Poly :=
  let (s,r,t) := srt
  let a := r[j]!
  if j < 3 || a ≥ 0 then srt else
    let b := -a
    let r := (r.map (9 * ·)).set j 0
    let t := t.map (9 * ·)
    let r := r.set (j-3) (r[j-3]! - b)
    let r := r.set (j-2) (r[j-2]! - 3*b)
    let r := r.set (j-1) (r[j-1]! - 9*b)
    (9*s,r,t.set (j-3) b)

def cert (p : Poly) : Int × Poly × Poly :=
  ((List.range p.length).reverse).foldl certStep (1,p,List.replicate (p.length-3) 0)

def verify (p : Poly) (a b : Nat) (strict : Bool) : Bool :=
  let delta := add (pow p a) ((pow K b).map (- ·))
  let tail := delta.drop 3
  let (s,r,t) := cert tail
  decide (delta.take 3 = [0,0,0]) &&
  decide (s > 0) &&
  decide (add r (mul q t) = tail.map (s * ·)) &&
  (r++t).all (fun x => decide (x ≥ 0)) &&
  (!strict || decide (r[0]! > 0))

def minima6 : List Poly := [[1,15,45,15]]
def minima8 : List Poly := [[1,20,110,164,31],[1,20,110,165,30]]
def minima10 : List Poly := [[1,25,200,580,515,63],[1,25,200,580,520,56],
  [1,25,200,582,518,62],[1,25,200,582,519,61]]
def minima12 : List Poly := [[1,30,315,1380,2475,1350,225],
  [1,30,315,1388,2499,1422,153],[1,30,315,1392,2511,1458,117],
  [1,30,315,1396,2531,1494,105],[1,30,315,1398,2536,1492,116],
  [1,30,315,1399,2542,1491,116]]
def minima14 : List Poly := [[1,35,455,2729,7741,9495,3855,465],
  [1,35,455,2730,7755,9525,3825,450],[1,35,455,2734,7781,9603,3987,276],
  [1,35,455,2735,7785,9605,3951,309],[1,35,455,2735,7787,9633,4005,189],
  [1,35,455,2736,7799,9643,3957,306],[1,35,455,2737,7796,9616,4012,260],
  [1,35,455,2737,7797,9651,3999,249],[1,35,455,2737,7799,9673,3993,243],
  [1,35,455,2737,7807,9673,4065,183],[1,35,455,2738,7809,9667,3993,234]]

-- All certificates are exact integer-scaled coefficient identities and sign checks.
-- The graph enumeration and the elementary real-variable implication are
-- proved separately in the manuscript, not asserted as Lean theorems.
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem cert6 : minima6.all (fun p => verify p 1 1 false) = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem cert8 : minima8.all (fun p => verify p 3 4 false) = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem cert10 : minima10.all (fun p => verify p 3 5 false) = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem cert12 : minima12.all (fun p => verify p 1 2 false) = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem cert14 : minima14.all (fun p => verify p 3 7 true) = true := by decide
#print axioms cert6
#print axioms cert8
#print axioms cert10
#print axioms cert12
#print axioms cert14
end MinOrder112
