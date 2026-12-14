import Std
import Lean

namespace EvenShiftULC21

set_option exponentiation.threshold 4096

def choose (n k : Nat) : Nat :=
  if k > n then 0 else
    let j := min k (n-k)
    (List.range j).foldl (fun a i => a * (n - i) / (i + 1)) 1

def prePass (t c k : Nat) : Bool :=
  t*(t+1)*choose (k+t-1) t >= c*(k+t)*(k+1)*(t+2)^2

def centerPass (t c : Nat) : Bool :=
  let a := t*(c-1)/2
  let b := t*c/2
  t*(t+1)*choose (a+t) t >= c*(b+t)*(b+1)*(t+2)^2

def nearPass (t c k : Nat) : Bool :=
  let a := t*(c-1)/2
  t*(t+1)*choose (a+t) t >= c*(k+t)*(k+1)*(t+2)^2

def boundaryPass (t c k : Nat) : Bool :=
  let d := c+1
  let E := t*c
  let N := t*d
  let q1 := (k+1+t)^d
  let p1 := (N+1)*(k+1)^d
  if p1 > q1 then false else
  let q := (k+t)^d
  let p := (N+1)*k^d
  let v := k*(k+t+1)
  let w := k*(E-k)
  (q-p)^2*(v+d*t)*w >= q^2*v*(w+E+1)

def highCheck (c : Nat) : Bool :=
  match (List.range' 3 6).find? (prePass 20 c) with
  | none => false
  | some K =>
      K-1 <= 10*(c-1) &&
      centerPass 20 c &&
      (List.range' 2 (K-2)).all (boundaryPass 20 c)

def residual (t c : Nat) : List Nat :=
  let a := t*(c-1)/2
  let b := t*c/2
  let pre := (List.range' 2 (min 223 (min (a+1) b)-1)).takeWhile
    (fun k => !prePass t c k)
  let near := if centerPass t c then [] else
    (List.range' (a+2) (b-(a+1))).filter (fun k => !nearPass t c k)
  (pre++near).filter (fun k => choose (k-1+t) t >= c+1 && !boundaryPass t c k)

def coeffFrom (p : List Nat) (bin : List Nat) (k : Nat) : Int :=
  (List.range (k+1)).foldl (fun s i =>
    let v := Int.ofNat (bin[i]! * p[k-i]!)
    if i % 2 = 0 then s+v else s-v) 0

def checkResidual (t c : Nat) : Bool :=
  let ks := residual t c
  if ks.isEmpty then true else
    let K := ks.foldl max 0 + 1
    let d := c+1
    let E := t*c
    let p := (List.range (K+1)).map (fun j => choose (choose (j+t) t) d)
    let bin := (List.range (K+1)).map (fun j => choose (t*d+1) j)
    let h := (List.range (K+1)).map (coeffFrom p bin)
    ks.all (fun k =>
      h[k]!^2 * Int.ofNat (k*(E-k)) >= h[k-1]! * h[k+1]! * Int.ofNat ((k+1)*(E-k+1)))

-- Simple exact constants used in the analytic coverage.
theorem exp_constant : 5^17 > 4101000 * 2^17 := by decide
theorem large_boundary_margin : 999^2 * 51 > 1000^2 * 50 := by decide
theorem pair_gap_margin : 5 * 72 > 2 * 3 * 49 := by decide
theorem central_bound_margin : 5 * 49 > 216 := by decide
theorem finite_pre_cutoff : 5 * 224^2 >= 216*1023 := by decide


-- A six-row certificate for the unbounded t>=20 region with c<1024.
def highRows : List (Nat × Nat × Nat) :=
  [(2,2,3),(3,12,4),(13,61,5),(62,253,6),(254,924,7),(925,1023,8)]

def checkHighRows : Bool :=
  highRows.all (fun (lo,hi,K) =>
    prePass 20 hi K && K-1 <= 10*(lo-1) &&
    (List.range' 2 (K-2)).all (boundaryPass 20 lo)) &&
  (List.range' 2 11).all (centerPass 20)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem high_rows_pass : checkHighRows = true := by decide

-- Independent finite arithmetic spot checks of the residual evaluator.
-- The complete residual certificate and recurrence cross-check are Python.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem residual_small : (List.range' 2 5).all (checkResidual 4) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem residual_other_examples :
    checkResidual 6 2 && checkResidual 8 2 && checkResidual 10 2 &&
    checkResidual 12 2 && checkResidual 14 2 &&
    checkResidual 16 2 && checkResidual 18 2 = true := by decide

theorem first_factor_gap (i t : Int) :
    (i+t)*(i+1) - i*(i+t+1) = t := by grind

theorem binomial_pair_gap (r l t : Int) :
    (l+1)*(t-r+1) - r*(t-l) = (t+1)*(l-r+1) := by grind

theorem perturbation_margin_identity (e g q : Int) :
    q*(q-e)^2 - (q+e)^2*(q-g) =
      g*(q+e)^2 - 4*e*q^2 := by grind

theorem pre_monotone_t (t k : Int) :
    (t+k)^2 - (t+1)*(t+k+1) =
      t*(k-2)+k^2-k-1 := by grind

theorem pre_monotone_k (t k : Int) :
    (k+t)^2*(k+1) - k*(k+t+1)*(k+2) =
      (t-2)*k^2+(t^2-2)*k+t^2 := by grind

theorem pre_t4_gap (k : Int) :
    (k+2)*(k+3) - k*(k+4) = k+6 := by grind

theorem center_t4_gap (c : Int) :
    (2*c-1)*(2*c+2) - (2*c-3)*(2*c+4) = 10 := by grind

theorem normalized_binomial_gap (E k : Int) :
    (k+1)*(E-k+1) - k*(E-k) = E+1 := by grind

theorem boundary_ratio_margin : 12*50 > 561 := by decide

#print axioms high_rows_pass
#print axioms residual_small
#print axioms residual_other_examples
#print axioms exp_constant
#print axioms large_boundary_margin
#print axioms pair_gap_margin
#print axioms central_bound_margin
#print axioms finite_pre_cutoff
#print axioms first_factor_gap
#print axioms binomial_pair_gap
#print axioms perturbation_margin_identity
#print axioms pre_monotone_t
#print axioms pre_monotone_k
#print axioms pre_t4_gap
#print axioms center_t4_gap
#print axioms normalized_binomial_gap
#print axioms boundary_ratio_margin
end EvenShiftULC21
