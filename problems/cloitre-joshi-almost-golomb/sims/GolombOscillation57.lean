import Std
import Lean
set_option maxRecDepth 10000
set_option maxHeartbeats 0
namespace GolombOscillation57

/- Each list stores positive run lengths, indexed starting with value 1.
   The tests below check the actual self-description/run-length rules,
   not a precomputed floating-point approximation to a limiting slope. -/
def runAt (n m : Nat) (cs : List Nat) : Nat :=
  match cs with
  | [] => 0
  | c :: tail => if n = 0 then 0 else if n ≤ c then m else runAt (n-c) (m+1) tail

def runSum (n m : Nat) (cs : List Nat) : Nat :=
  match cs with
  | [] => 0
  | c :: tail => m * min n c + runSum (n-c) (m+1) tail

def positive (cs : List Nat) : Bool := cs.all (fun c => decide (c > 0))
def gRuns : List Nat := [1, 2, 2, 3, 3, 4, 4, 4, 5, 5, 5, 6, 6, 6, 6, 7, 7, 7, 7, 8, 8, 8, 8, 9, 9, 9, 9, 9, 10, 10, 10, 10, 10, 11, 11, 11, 11, 11, 12, 12, 12, 12, 12, 12, 13, 13, 13, 13, 13, 13, 14, 14, 14, 14, 14, 14, 15, 15, 15, 15, 15, 15, 16, 16, 16, 16, 16, 16, 16, 17, 17, 17, 17, 17, 17, 17, 18, 18, 18, 18, 18, 18, 18, 19, 19, 19, 19]
def blocks : List (Nat × Nat) := [(27, 27), (28, 28), (29, 29), (30, 30), (31, 31), (32, 32), (33, 34), (35, 36), (37, 38), (39, 40), (41, 43), (44, 46), (47, 50), (51, 55), (56, 61), (62, 68), (69, 77), (78, 88), (89, 101), (102, 118), (119, 140), (141, 168), (169, 205), (206, 254), (255, 321), (322, 413), (414, 543), (544, 730), (731, 1005), (1006, 1023)]
def aRuns3 : List Nat := [1, 3, 1, 1, 2, 3, 2, 2, 1, 1, 1, 1, 2, 1, 2, 2, 3, 3, 3, 2, 2, 2, 2, 2, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2]
def aRuns4 : List Nat := [1, 3, 2, 2, 1, 2, 2, 2, 3, 2, 3, 2, 2, 2, 2, 2, 1, 2, 1, 2, 2, 1, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 2, 3, 3, 2, 3, 2, 2, 3, 2, 3, 3, 2, 3, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 1, 2, 2, 1, 2, 1, 1, 2, 1, 2, 2, 1, 2, 1, 2, 2, 2, 2, 1, 2, 1, 2]
def aRuns5 : List Nat := [1, 3, 2, 3, 2, 2, 2, 2, 2, 2, 2, 2, 3, 2, 3, 2, 3, 2, 3, 2, 3, 2, 3, 2, 3, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2]
def aRuns6 : List Nat := [1, 3, 2, 3, 3, 3, 2, 2, 3, 2, 2, 2, 2, 2, 2, 2, 3, 2, 3, 3, 2, 3, 2, 3, 2, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 2, 3, 2, 3, 2, 2, 3, 2, 2, 2, 2, 3, 2, 2, 3, 2, 3, 2, 2, 3, 2, 3, 2, 2, 3, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2]
def aRuns7 : List Nat := [1, 3, 2, 3, 3, 4, 3, 2, 3, 3, 2, 3, 2, 2, 2, 2, 2, 2, 2, 2, 3]
def aRuns8 : List Nat := [1, 3, 2, 3, 3, 4, 4, 3, 3, 3, 3, 3, 3, 2, 2, 3, 2, 2, 2, 2, 2, 2, 3]
def aRuns9 : List Nat := [1, 3, 2, 3, 3, 4, 4, 4, 4, 3, 3, 4, 3, 3, 2, 3, 3, 2, 2, 3, 2, 2, 2, 3, 2, 2, 2]
def aRuns10 : List Nat := [1, 3, 2, 3, 3, 4, 4, 4, 5, 4, 3, 4, 4, 3, 3, 3, 3, 3, 2, 3, 3, 2, 2, 3, 3, 2, 2, 2, 3, 2, 2]
def aRuns11 : List Nat := [1, 3, 2, 3, 3, 4, 4, 4, 5, 5, 4, 4, 4, 4, 3, 4, 3, 3, 3, 3, 3, 3, 2, 3, 3, 3, 2, 2, 3, 3, 2, 2, 2, 3, 2]
def aRuns12 : List Nat := [1, 3, 2, 3, 3, 4, 4, 4, 5, 5, 5, 5, 4, 4, 4, 4, 4, 3, 3, 4, 3, 3, 3, 3, 3, 3, 3, 2, 3, 3, 3, 2, 2, 3, 3, 2, 2, 2]
def aRuns13 : List Nat := [1, 3, 2, 3, 3, 4, 4, 4, 5, 5, 5, 6, 5, 4, 4, 5, 4, 4, 3, 4, 4, 3, 3, 4, 3, 3, 3, 3, 3, 3, 3, 3, 2, 3, 3, 3, 2, 2, 3, 3, 3, 2]
def aRuns14 : List Nat := [1, 3, 2, 3, 3, 4, 4, 4, 5, 5, 5, 6, 6, 5, 4, 5, 5, 4, 4, 4, 4, 4, 3, 4, 4, 3, 3, 3, 4, 3, 3, 3, 3, 3, 3, 3, 3, 2, 3, 3, 3, 3, 2, 2, 3, 3]
def aRuns15 : List Nat := [1, 3, 2, 3, 3, 4, 4, 4, 5, 5, 5, 6, 6, 6, 5, 5, 5, 5, 4, 5, 4, 4, 4, 4, 4, 4, 3, 3, 4, 4, 3, 3, 3, 4, 3, 3, 3, 3, 3, 3, 3, 3, 3, 2, 3, 3, 3, 3, 2, 2, 3]
def aRuns16 : List Nat := [1, 3, 2, 3, 3, 4, 4, 4]
def aRuns17 : List Nat := [1, 3, 2, 3, 3, 4, 4, 4]
def aRuns18 : List Nat := [1, 3, 2, 3, 3, 4, 4, 4]
def aRuns19 : List Nat := [1, 3, 2, 3, 3, 4, 4, 4]
def aRuns20 : List Nat := [1, 3, 2, 3, 3, 4, 4, 4]
def aRuns21 : List Nat := [1, 3, 2, 3, 3, 4, 4, 4]
def aRuns22 : List Nat := [1, 3, 2, 3, 3, 4, 4, 4, 5]
def aRuns23 : List Nat := [1, 3, 2, 3, 3, 4, 4, 4, 5]
def aRuns24 : List Nat := [1, 3, 2, 3, 3, 4, 4, 4, 5]
def aRuns25 : List Nat := [1, 3, 2, 3, 3, 4, 4, 4, 5]
def aRuns26 : List Nat := [1, 3, 2, 3, 3, 4, 4, 4, 5]
def smallCases : List (Nat × Nat × List Nat) := [(3, 60, aRuns3), (4, 170, aRuns4), (5, 107, aRuns5), (6, 183, aRuns6), (7, 49, aRuns7), (8, 60, aRuns8), (9, 74, aRuns9), (10, 89, aRuns10), (11, 106, aRuns11), (12, 122, aRuns12), (13, 142, aRuns13), (14, 162, aRuns14), (15, 183, aRuns15), (16, 22, aRuns16), (17, 23, aRuns17), (18, 23, aRuns18), (19, 23, aRuns19), (20, 23, aRuns20), (21, 24, aRuns21), (22, 25, aRuns22), (23, 25, aRuns23), (24, 25, aRuns24), (25, 26, aRuns25), (26, 27, aRuns26)]

def gValid : Bool :=
  gRuns.take 2 == [1,2] && positive gRuns && decide (gRuns.sum ≥ 1023) &&
  ((List.range gRuns.length).zip gRuns).all (fun (i,c) => runAt (i+1) 1 gRuns == c)

def aValid (r : Nat) (cs : List Nat) : Bool :=
  cs.take 2 == [1,3] && positive cs &&
  ((List.range cs.length).zip cs).all (fun (i,c) =>
    if i < 2 then true else c == runAt (i+2) 1 cs - runAt (i+2-r) 1 cs)

def mBound (r : Nat) : Nat := if r < 5 then r else runAt (r-1) 1 gRuns

def smallCheck (r n : Nat) (cs : List Nat) : Bool :=
  let sn := runSum n 1 cs - runSum (n-r) 1 cs
  let b := sn*(r-1)
  let e := (r+1)*mBound r
  aValid r cs && decide (0 < n ∧ n ≤ cs.sum ∧ e < b ∧ (b-e)^2 > r*n^2*(r-1)^2)

def blockCheck (lo hi : Nat) : Bool :=
  let b := (2+runSum (lo-1) 1 gRuns)*(lo-1)
  let e := (lo+1)*mBound hi
  decide (lo ≤ hi ∧ 27 ≤ lo ∧ hi ≤ 1023 ∧ e < b ∧ (b-e)^2 > hi^3*(lo-1)^2)

def consecutive (lo : Nat) (cs : List (Nat × Nat)) : Bool :=
  match cs with
  | [] => lo == 1024
  | (a,b) :: tail => lo == a && consecutive (b+1) tail

theorem exactGolombRuns : gValid = true := by decide +kernel
-- Individual small cases keep the kernel's evaluation size small.
theorem small3 : smallCheck 3 60 aRuns3 = true := by decide +kernel
theorem small4 : smallCheck 4 170 aRuns4 = true := by decide +kernel
theorem small5 : smallCheck 5 107 aRuns5 = true := by decide +kernel
theorem small6 : smallCheck 6 183 aRuns6 = true := by decide +kernel
theorem small7 : smallCheck 7 49 aRuns7 = true := by decide +kernel
theorem small8 : smallCheck 8 60 aRuns8 = true := by decide +kernel
theorem small9 : smallCheck 9 74 aRuns9 = true := by decide +kernel
theorem small10 : smallCheck 10 89 aRuns10 = true := by decide +kernel
theorem small11 : smallCheck 11 106 aRuns11 = true := by decide +kernel
theorem small12 : smallCheck 12 122 aRuns12 = true := by decide +kernel
theorem small13 : smallCheck 13 142 aRuns13 = true := by decide +kernel
theorem small14 : smallCheck 14 162 aRuns14 = true := by decide +kernel
theorem small15 : smallCheck 15 183 aRuns15 = true := by decide +kernel
theorem small16 : smallCheck 16 22 aRuns16 = true := by decide +kernel
theorem small17 : smallCheck 17 23 aRuns17 = true := by decide +kernel
theorem small18 : smallCheck 18 23 aRuns18 = true := by decide +kernel
theorem small19 : smallCheck 19 23 aRuns19 = true := by decide +kernel
theorem small20 : smallCheck 20 23 aRuns20 = true := by decide +kernel
theorem small21 : smallCheck 21 24 aRuns21 = true := by decide +kernel
theorem small22 : smallCheck 22 25 aRuns22 = true := by decide +kernel
theorem small23 : smallCheck 23 25 aRuns23 = true := by decide +kernel
theorem small24 : smallCheck 24 25 aRuns24 = true := by decide +kernel
theorem small25 : smallCheck 25 26 aRuns25 = true := by decide +kernel
theorem small26 : smallCheck 26 27 aRuns26 = true := by decide +kernel
theorem allSmallCases : smallCases.all (fun (r,n,cs) => smallCheck r n cs) = true := by
  simp [smallCases, small3, small4, small5, small6, small7, small8, small9, small10, small11, small12, small13, small14, small15, small16, small17, small18, small19, small20, small21, small22, small23, small24, small25, small26]
theorem smallOrderCoverage : smallCases.map (fun x => x.1) = (List.range 24).map (fun i => i+3) := by decide +kernel
theorem blockCoverage : consecutive 27 blocks = true := by decide +kernel
-- Thirty blocks cover every intermediate integer order.
theorem allBlocks : blocks.all (fun (a,b) => blockCheck a b) = true := by decide +kernel

-- Exact rational constants in the unbounded estimate.
theorem analyticConstants :
  (3 : Rat)^2 / 2^2 < (4 : Rat)^3 / 3^3 ∧
  (1 : Rat)/2^2 < (2 : Rat)^3/3^3 ∧
  (5 : Rat)^3 / 6^3 > (8 : Rat)^5 / 9^5 ∧
  (1 : Rat) / 9 - 20 / (9*1024) > 3 / 32 := by decide +kernel

#print axioms exactGolombRuns
#print axioms allSmallCases
#print axioms smallOrderCoverage
#print axioms blockCoverage
#print axioms allBlocks
#print axioms analyticConstants
end GolombOscillation57
