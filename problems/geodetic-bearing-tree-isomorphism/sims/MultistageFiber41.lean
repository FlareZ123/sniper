import Std

namespace MultistageFiber41

/-- The arithmetic implementation of the colored multiset coefficient. -/
def chooseSmall (n k : Nat) : Nat :=
  ((List.range k).foldl (fun c j => c * (n-j) / (j+1)) 1)

def blockTypes (b d : Nat) : Nat := chooseSmall (b+d-1) (b-1)

def divisorSum (b i : Nat) : Nat :=
  (List.range i).foldl (fun a j =>
    let d := j+1
    if i % d == 0 then a + d * blockTypes b d else a) 0

def coeffs (b T : Nat) : List Nat :=
  let a := (List.range T).map (fun i => divisorSum b (i+1))
  ((List.range T).foldl (fun f j =>
    let z := (a.zip f).foldl (fun v (x,y) => v+x*y) 0
    (z/(j+1)) :: f) [1]).reverse

def passState (b N T : Nat) : Bool :=
  let f := coeffs b T
  (List.range T).all (fun j =>
    let t := j+1
    let c := b * f.getD t 0
    c < 10 || (b == 1 && N == 1 && t == 6) ||
      c^3 < (c-1) * 2^(N*(t+1)))

-- All declarations below check arithmetic only, not the analytic graph theorem.
theorem thresholdImprovement : (1452 : Nat)^2 > 2^21 := by exact of_decide_eq_true rfl

theorem colorCountSix : (coeffs 1 8).getD 6 0 = 11 := by exact of_decide_eq_true rfl

theorem colorCountEight : (coeffs 1 8).getD 8 0 = 22 := by exact of_decide_eq_true rfl

theorem twoStageCount : 11 * (coeffs 11 2).getD 2 0 = 1452 := by exact of_decide_eq_true rfl

theorem inductionConstant : (1031381059609 : Nat) < 4 * 282429536481 := by exact of_decide_eq_true rfl

theorem thirdNormalized : 5 * 300 + 3 * 90 + 2 * 6 < (6 : Nat) * 300 := by exact of_decide_eq_true rfl

theorem smallStates : [(1,1),(2,3),(3,4),(4,6),(5,5),(7,6),(9,8)].all
    (fun (b,N) => b*b < 2^N) = true := by exact of_decide_eq_true rfl

-- Six small states use a geometric coefficient induction, not the longer Python census.
def geometricSmall (b N : Nat) : Bool :=
  let q := 2*b+1
  let f := coeffs b 7
  q^2 < 4*2^N && 40*b < 19*q &&
  2*b*q^(b+1) < 7*(2*b-1)^(b+2) &&
  (List.range 8).all (fun t => f.getD t 0 * 2^t <= q^t)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem geometricSmallStates : [(2,3),(3,4),(4,6),(5,5),(7,6),(9,8)].all
    (fun (b,N) => geometricSmall b N) = true := by exact of_decide_eq_true rfl

-- b=1 is the only longer finite prefix. Beyond t=71 the analytic partition bound applies.
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem initialTransitions : passState 1 1 71 = true := by exact of_decide_eq_true rfl

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem oneStageOptimum :
  let f := coeffs 1 71
  (List.range 71).all (fun j =>
    let t := j+1
    t == 8 || (f.getD t 0)^9 < 22^(t+1)) = true := by exact of_decide_eq_true rfl

#print axioms thresholdImprovement
#print axioms colorCountSix
#print axioms colorCountEight
#print axioms twoStageCount
#print axioms inductionConstant
#print axioms thirdNormalized
#print axioms smallStates
#print axioms geometricSmallStates
#print axioms initialTransitions
#print axioms oneStageOptimum
end MultistageFiber41
