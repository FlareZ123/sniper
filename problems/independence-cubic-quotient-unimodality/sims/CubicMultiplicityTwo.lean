import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace CubicMultiplicityTwo

def coeff : List Nat → Nat → Nat
  | _, 0 => 1
  | [], _+1 => 0
  | x::xs, k+1 => coeff xs (k+1) + x * coeff xs k

def turan (r n k : Nat) : Nat :=
  coeff ((List.range r).map (fun i => (n+i)/r)) k

-- All nontrivial inputs m<=1200, k>=2 have T_r(128,k)>m.
-- Seven bisections find the largest n<128 with T_r(n,k)<=m.
def maxPrefix (r k m : Nat) : Nat :=
  ((List.range 7).foldl (fun (lo,hi) _ =>
    let mid := (lo+hi)/2
    if turan r mid k ≤ m then (mid,hi) else (lo,mid)) (0,128)).1

-- Colored lower shadow; external FFK/Frohmader gives the graph inequality.
def shadow : Nat → Nat → Nat → Nat → Nat
  | 0, _, m, s => if m=0 then 0 else if s=0 then 1 else 0
  | r+1, k, m, s =>
    if m=0 then 0 else if s=0 then 1 else if s=k then m else
      let n := maxPrefix (r+1) k m
      turan (r+1) n s + shadow r (k-1) (m-turan (r+1) n k) (s-1)

-- At any feasible point p in [a,b], D in [c,d], q is at least q0.
-- Monotonicity of colored shadows makes each exclusion sound.
def excluded (N a b c d : Nat) : Bool :=
  let q0 := max (max (2*a-d) 1) (shadow 5 5 a 4)
  decide (q0>2*b-c) ||
  decide (max (shadow 5 5 a 2) (shadow 5 4 q0 2)+c+3>2*N) ||
  decide (max (shadow 5 5 a 3) (shadow 5 4 q0 3)+2*c+2>N+b)

def rectangleSearch : Nat → Nat → Nat → Nat → Nat → Nat → List (Nat × Nat)
  | 0, _, a, _, c, _ => [(a,c)] -- fuel exhaustion not used; see exact depth bound
  | fuel+1, N, a, b, c, d =>
    if excluded N a b c d then [] else
    if a=b ∧ c=d then [(a,c)] else
    if b-a≥d-c then
      let m := (a+b)/2
      rectangleSearch fuel N a m c d ++ rectangleSearch fuel N (m+1) b c d
    else
      let m := (c+d)/2
      rectangleSearch fuel N a b c m ++ rectangleSearch fuel N a b (m+1) d

theorem topCap : shadow 5 5 600 2 = 138 := by decide
-- With 20 fuel, at most ceil(log2 599)+ceil(log2 130)=18 splits
-- are needed; hence the zero-fuel case cannot occur.
-- Each invocation below covers a disjoint interval of p, all indicated D.
theorem low1 : rectangleSearch 20 64 1 100 0 129 = [] := by decide
theorem low2 : rectangleSearch 20 64 101 200 0 129 = [] := by decide
theorem low3 : rectangleSearch 20 64 201 300 0 129 = [] := by decide
theorem low4 : rectangleSearch 20 64 301 400 0 129 = [] := by decide
theorem low5 : rectangleSearch 20 64 401 500 0 129 = [] := by decide
theorem low6 : rectangleSearch 20 64 501 599 0 129 = [] := by decide

theorem strict1 : rectangleSearch 20 66 1 100 1 129 = [] := by decide
theorem strict2 : rectangleSearch 20 66 101 200 1 129 = [] := by decide
theorem strict3 : rectangleSearch 20 66 201 300 1 129 = [] := by decide
theorem strict4 : rectangleSearch 20 66 301 400 1 129 = [(386,1),(387,1),(388,1),(389,1),(390,1),(391,1),(392,1)] := by decide
theorem strict5 : rectangleSearch 20 66 401 500 1 129 = [] := by decide
theorem strict6 : rectangleSearch 20 66 501 599 1 129 = [] := by decide

theorem strictEdgeLower : shadow 5 4 771 2 = 128 := by decide

-- q (four-clique) upper bound given edges, from lower shadows of q.
def qUpper128 : List Nat := [756,729,708,692,680,668,660,655,652,649,648,648,648,621]
-- entries qUpper128[d-1] = max Q for E=128-d, d=1..14.
theorem upperTable : (List.range 14).all (fun i =>
  let e:=127-i
  let q:=qUpper128[i]!
  decide (shadow 5 4 q 2≤e ∧ e<shadow 5 4 (q+1) 2)) = true := by decide

theorem degreeCut : (List.range 12).all (fun i =>
  decide (qUpper128[i]! + turan 4 (i+1) 3 < 771)) = true := by decide

theorem residualBound : shadow 5 4 514 2 > 104 ∧ turan 4 12 3 = 108 ∧
  turan 4 13 3 = 135 := by decide

def denseParts : List (List Nat) := (List.range 4).flatMap fun a =>
  (List.range 5).flatMap fun b => (List.range 6).flatMap fun c =>
  (List.range 9).flatMap fun d =>
    let e := 18-a-b-c-d
    if 0<a ∧ a≤b ∧ b≤c ∧ c≤d ∧ d≤e ∧ a+b+c+d+e=18 ∧ 128≤coeff [a,b,c,d,e] 2 then
      [[a,b,c,d,e]] else []

theorem densePartitions : denseParts = [[2,4,4,4,4],[3,3,3,4,5],[3,3,4,4,4]] := by decide

theorem denseCounts : denseParts.map (fun p => [coeff p 2, coeff p 5]) =
  [[128,512],[128,540],[129,576]] := by decide

-- Graph counts for two witnesses. For the strict witness, delete edge
-- between parts of sizes 3 and 4: loss of each k-clique count = e_(k-2)(2,2,3).
def polyEval (p : List Int) (x : Int) : Int := p.foldr (fun a b => a+x*b) 0
def mulLinear (p : List Int) : List Int := (p++[0]).zipWith (·+·) (0::p)

theorem core65 : (List.range 5).map (fun k => coeff [2,2,3,3,3] (k+1)) = [13,67,171,216,108] := by decide

theorem core79 : (List.range 4).map (fun k => coeff [2,2,3,3,4] (k+2)-coeff [2,2,3] k) = [76,201,260,132] := by decide

theorem factor65 : mulLinear (mulLinear [1,63,0,108]) = [1,65,127,171,216,108] ∧
  polyEval [1,63,0,108] (-1) ≠ 0 := by decide

theorem factor79 : mulLinear (mulLinear [1,77,-4,132]) = [1,79,151,201,260,132] ∧
  polyEval [1,77,-4,132] (-1) ≠ 0 := by decide

theorem rootBridge (n e t q p a b c : Int)
  (h1 : n = a+2) (h2 : e = 1+2*a+b) (h3 : t = a+2*b+c)
  (h4 : q = b+2*c) (h5 : p = c) :
  e = 2*n-3+b ∧ t=n-2+2*b+p ∧ q=2*p+b := by omega

-- Nonunimodality frontier. Each interval pruning step uses shadow monotonicity.
def steepCut : Nat → Nat → Nat → Bool
  | 0, _, _ => false
  | fuel+1, a, b =>
    if shadow 5 5 a 2 + shadow 5 5 a 3 > b+1 then true
    else if a=b then false
    else let m := (a+b)/2
         steepCut fuel a m && steepCut fuel (m+1) b

def tailCut : Nat → Nat → Nat → Bool
  | 0, _, _ => false
  | fuel+1, a, b =>
    if shadow 5 5 a 4 ≥ b then true
    else if a=b then false
    else let m := (a+b)/2
         tailCut fuel a m && tailCut fuel (m+1) b

def valleyCandidates : Nat → Nat → Nat → List Nat
  | 0, a, _ => [a]
  | fuel+1, a, b =>
    let q := shadow 5 5 a 4
    if q ≥ 2*b || q > b+128 then []
    else if a=b then [a]
    else let m := (a+b)/2
         valleyCandidates fuel a m ++ valleyCandidates fuel (m+1) b

theorem steepCap : shadow 5 5 577 2 = 133 := by decide
theorem steepExcluded : steepCut 12 1 576 = true := by decide
theorem tailExcluded : tailCut 10 1 127 = true := by decide
theorem uniqueValley : valleyCandidates 10 1 255 = [132] := by decide
theorem valleyShadow : shadow 5 5 132 4 = 260 := by decide

theorem factor130 : mulLinear (mulLinear [1,128,-4,132]) = [1,130,253,252,260,132] ∧
  polyEval [1,128,-4,132] (-1) ≠ 0 := by decide

theorem witness130Counts : coeff [2,2,3,3,4] 2 - 1 + coeff [1,3,17] 2 + 106 = 253 ∧
  coeff [2,2,3,3,4] 3 - coeff [2,2,3] 1 + coeff [1,3,17] 3 = 252 ∧
  14+21+21+74=130 := by decide

#print axioms topCap
#print axioms low1
#print axioms low2
#print axioms low3
#print axioms low4
#print axioms low5
#print axioms low6
#print axioms strict1
#print axioms strict2
#print axioms strict3
#print axioms strict4
#print axioms strict5
#print axioms strict6
#print axioms strictEdgeLower
#print axioms upperTable
#print axioms degreeCut
#print axioms residualBound
#print axioms densePartitions
#print axioms denseCounts
#print axioms core65
#print axioms core79
#print axioms factor65
#print axioms factor79
#print axioms rootBridge
#print axioms steepCap
#print axioms steepExcluded
#print axioms tailExcluded
#print axioms uniqueValley
#print axioms valleyShadow
#print axioms factor130
#print axioms witness130Counts
end CubicMultiplicityTwo
