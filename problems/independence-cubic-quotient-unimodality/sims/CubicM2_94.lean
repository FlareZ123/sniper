import Std

/-! Independent finite shadow arithmetic, not a graph theorem. -/
namespace CubicM2_94
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def elementary : List Nat → Nat → Nat
  | _, 0 => 1
  | [], _+1 => 0
  | x::xs, k+1 => elementary xs (k+1) + x * elementary xs k

def turan (r n k : Nat) : Nat := elementary ((List.range r).map fun i => n/r + if i < n%r then 1 else 0) k

def largestPrefix (q k r : Nat) : Nat :=
  if k == 1 then q else (List.range 100).foldl (fun best n => if turan r n k <= q then n else best) 0

def lower (q : Nat) : (k : Nat) → Nat → Nat → Nat
  | 0, _, _ => if q==0 then 0 else 1
  | k+1, j, r =>
    if q==0 then 0 else if j==0 then 1 else if j==k+1 then q else
    let n := largestPrefix q (k+1) r
    turan r n j + lower (q-turan r n (k+1)) k (j-1) (r-1)

-- All nontrivial prefix searches stop before 100: T_r(100,k)>1080
-- for 2<=k<=r<=5, and the recursion only decreases the queried count.
theorem cutoff : (List.range 4).all (fun i => (List.range (i+1)).all (fun j => turan (i+2) 100 (j+2) > 1080)) = true := by decide

theorem rootCaps : lower 514 5 2 5 = 128 ∧ lower 541 5 2 5 = 129 := by decide

def tab (k j limit : Nat) : Array Nat := (List.range (limit+1)).toArray.map (fun q => lower q k j 5)

def feasible (A cap : Nat) (strict exactTriangles : Bool) : List (Nat × Nat) := Id.run do
  let l52 := tab 5 2 cap
  let l53 := tab 5 3 cap
  let l54 := tab 5 4 cap
  let l42 := tab 4 2 (2*cap)
  let l43 := tab 4 3 (2*cap)
  let l32 := tab 3 2 (A+cap)
  let mut out := []
  for d in List.range (2*A+2) do
    let E := 2*A+1-d
    for c in List.range cap |>.map (·+1) do
      if (!strict || d>0) && 2*d < A+c && d < 2*c then
        let t := A+c-2*d
        let u := 2*c-d
        if l52[c]! <= E && l53[c]! <= t && l54[c]! <= u && l42[u]! <= E && l43[u]! <= t && (!exactTriangles || l32[t]! <= E) then
          out := (d,c)::out
  return out.reverse

theorem no_small : feasible 62 513 false false = [] := by native_decide
theorem bound65 : feasible 63 513 false false = [(0,108),(0,324),(0,378)] := by native_decide
theorem strict66 : feasible 64 540 true true = [(1,386),(1,387),(1,388)] := by native_decide

-- A hypothetical strict n=66 graph has e=128 and at least 448 triangles.
theorem minDegree : (List.range 12).all (fun i => let d:=i+1; lower (448-turan 4 d 2) 3 2 5 > 128-d) = true := by decide
theorem residual : turan 4 13 2 = 63 ∧ lower (385-turan 4 12 2) 3 2 5 > 103 := by decide
theorem turanSizes : turan 5 17 2 = 115 ∧ turan 5 18 2 = 129 := by decide

def denseSizes : List (List Nat) := (List.range 19).flatMap fun a => (List.range 19).flatMap fun b => (List.range 19).flatMap fun c => (List.range 19).flatMap fun d =>
  let e := 18-a-b-c-d
  if 0<a && a<=b && b<=c && c<=d && d<=e && a+b+c+d+e==18 && elementary [a,b,c,d,e] 2>=128 then [[a,b,c,d,e]] else []

theorem densePartitions : denseSizes = [[2,4,4,4,4],[3,3,3,4,5],[3,3,4,4,4]] := by native_decide

-- Witness at n=65 is complement of K_{2,2,3,3,3} + K_{2,30} + 20K_1.
theorem witness : elementary [2,2,3,3,3] 2 + 60 = 127 ∧
  elementary [2,2,3,3,3] 3 = 171 ∧ elementary [2,2,3,3,3] 4 = 216 ∧
  elementary [2,2,3,3,3] 5 = 108 ∧ 13+32+20 = 65 := by decide

theorem quotient : [1,2+63,1+2*63,63+108,2*108,108] = ([1,65,127,171,216,108] : List Nat) ∧
  (1:Int)-63-108 ≠ 0 := by decide

-- Strict witness: add vertex to core with 4-part neighbor sizes [2,2,2,3],
-- then disjoint K_{3,25} and 37 isolates.
theorem strictWitness : elementary [2,2,3,3,3] 2 + 9 + 75 = 151 ∧
  elementary [2,2,3,3,3] 3 + elementary [2,2,2,3] 2 = 201 ∧
  elementary [2,2,3,3,3] 4 + elementary [2,2,2,3] 3 = 260 ∧
  elementary [2,2,3,3,3] 5 + elementary [2,2,2,3] 4 = 132 ∧
  14+28+37 = 79 ∧ (1:Int)-77-4-132 ≠ 0 := by decide

#print axioms cutoff
#print axioms rootCaps
#print axioms no_small
#print axioms bound65
#print axioms strict66
#print axioms minDegree
#print axioms residual
#print axioms turanSizes
#print axioms densePartitions
#print axioms witness
#print axioms quotient
#print axioms strictWitness
end CubicM2_94
