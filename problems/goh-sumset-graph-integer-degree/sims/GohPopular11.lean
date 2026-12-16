import Std
namespace GohPopular11
set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- All numbers are exact, with x=c/q and z=s/q in the closed box
-- [a/1024,b/1024] x [c/1024,d/1024]. Each successful inequality
-- is one of the four rational upper bounds in the manuscript.
def M : Nat := 1024

def boxSafe (a b c d : Nat) : Bool :=
  let D := d-a
  let L := max (22*a) (min (44*a-2*M) (11*M))
  let P := min (22*(2*a+c)-24*M) (22*c-11*M)
  d ≤ a || 10*b ≤ M ||
  2000*D*b < 294*d*M ||
  2000*D*(M-c) < 294*d*M ||
  (0 < L && 2000*D*((M-c)*L+22*b*b) < 588*d*M*L) ||
  2000*D*(330*b*b-P*M) < 97020*d*M*b

def cover : Nat → Nat → Nat → Nat → Nat → Bool
| 0, a,b,c,d => boxSafe a b c d
| n+1, a,b,c,d =>
  if boxSafe a b c d then true else
    let x := (a+b)/2
    let y := (c+d)/2
    cover n a x c y && cover n x b c y &&
    cover n a x y d && cover n x b y d

theorem dyadic_certificate : cover 10 0 M 0 M = true := by decide

-- Pollard's prime-cyclic truncated-representation lower bound on pairs
-- lying outside a set of u residues. No claim that every bound is sharp.
def loss (p a b u : Nat) : Nat :=
  (List.range' 1 (min a b)).foldl
    (fun best k => max best (k*(min p (a+b-k)-u))) 0

def parityCandidates : List (Nat × Nat) :=
  (List.range 13).flatMap fun a =>
    (List.range 18).filterMap fun u =>
      let b := 12-a
      let v := 17-u
      let ab := loss 23 a b v
      if loss 23 a a u + ab ≤ a && loss 23 b b u + ab ≤ b
        then some (a,u) else none

theorem parity_candidates : parityCandidates = [(0,17),(6,8),(6,9),(12,17)] := by decide

-- After Cauchy-Davenport for the four parity slices, only the balanced
-- C and 5/4 split B with even complement 8 survive. Translation lets
-- us take B_even=5.
def cd (a b : Nat) : Nat := if a=0 || b=0 then 0 else min 23 (a+b-1)
def sliceCandidates : List (Nat × Nat × Nat) :=
  parityCandidates.flatMap fun (a,u) =>
    (List.range 10).filterMap fun d =>
      let b := 12-a
      let e := 9-d
      if max (cd (a+d) d) (cd (b+e) e) ≤ 23-u &&
         max (cd (a+d) e) (cd (b+e) d) ≤ 23-(17-u)
        then some (a,u,d) else none

theorem parity_slices : sliceCandidates = [(6,8,4),(6,8,5)] := by decide

-- Exact Z2 x Z23 arithmetic; index parity*23+residue.
def add46 (a b : Nat) : Nat := ((a/23+b/23)%2)*23 + (a%23+b%23)%23

def interval (parity start len : Nat) : List Nat :=
  (List.range len).map fun i => parity*23+(start+i)%23

def sumset46 (A B : List Nat) : List Nat :=
  ((A.flatMap fun a => B.map fun b => add46 a b).eraseDups)

def maxAPDegree : Nat :=
  (List.range 7).foldl (fun best j =>
    (List.range 3).foldl (fun best r =>
      let a := (12*r)%23
      let A := interval 0 0 11 ++ interval 1 a 10
      let B := interval 0 j 5 ++ interval 1 (a+j) 4
      let C := A.filter fun x => !B.contains x
      let S := sumset46 A B
      max best (C.foldl (fun m x => min m ((C.filter fun y => !(S.contains (add46 x y))).length)) C.length)) best) 0

theorem q46_no_full_profile : maxAPDegree = 2 := by decide

#print axioms dyadic_certificate
#print axioms parity_candidates
#print axioms parity_slices
#print axioms q46_no_full_profile
end GohPopular11
