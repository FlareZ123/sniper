import Std

namespace MeteredSparseFive15

-- All parking sites are one-based; arrival indices are zero-based.
def words (n : Nat) : Nat → List (List Nat)
  | 0 => [[]]
  | k+1 => (words n k).flatMap fun w => (List.range n).map fun a => w ++ [a+1]

def starts : Nat → List (List Nat)
  | 0 => [[]]
  | q+1 => (starts q).flatMap fun p =>
      (List.range (q+1)).filterMap fun j =>
        if p.getLastD 0 <= j then some (p ++ [j]) else none

def contents : Nat → List (List Nat)
  | 0 => [[]]
  | q+1 => (contents q).flatMap fun p =>
      (List.range (q+1)).filterMap fun j =>
        if p.getLastD 1 <= j+1 then some (p ++ [j+1]) else none

def firstFree (occupied : List Nat) (a : Nat) : Nat → Nat
  | 0 => a
  | k+1 => if occupied.contains a then firstFree occupied (a+1) k else a

def trace (p w : List Nat) : List Nat := Id.run do
  let mut parked : List Nat := []
  for (l,a) in p.zip w do
    let occupied := parked.drop l
    parked := parked ++ [firstFree occupied a occupied.length]
  return parked

def succeeds (p w : List Nat) (n : Nat) : Bool :=
  (trace p w).all (· <= n)

def isContent (w c : List Nat) : Bool :=
  w.length == c.length && c.all (fun a => (w.filter (· == a)).length == (c.filter (· == a)).length)

def contentCount (p c : List Nat) (n : Nat) : Nat :=
  ((words n c.length).filter fun w => isContent w c && succeeds p w n).length

def weight (weights w : List Nat) : Nat :=
  (w.map fun a => weights[a-1]!).foldl (· * ·) 1

def weightedCount (p weights : List Nat) : Nat :=
  (((words weights.length p.length).filter fun w => succeeds p w weights.length).map
    (weight weights)).foldl (· + ·) 0

def A : List Nat := [0,1,1,1,2]
def AA : List Nat := [0,0,1,1,2]
def B : List Nat := [0,1,1,2,2]
def BB : List Nat := [0,0,1,2,2]

def startsAt (times : List Nat) (meter : Nat) : List Nat := Id.run do
  let mut ans := []
  for j in List.range times.length do
    let l := ((List.range (j+1)).find? (fun i => times[j]! - times[i]! <= meter)).getD j
    ans := ans ++ [l]
  return ans

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
 theorem exact_examples :
  startsAt [0,4,6,7,9] 3 = A ∧ startsAt [0,4,6,7,9] 4 = AA ∧
  startsAt [0,4,7,9,10] 3 = B ∧ startsAt [0,4,7,9,10] 4 = BB ∧
  contentCount A [1,1,1,1,2] 3 = 4 ∧ contentCount AA [1,1,1,1,2] 3 = 5 ∧
  contentCount A [1,1,1,2,2] 3 = 7 ∧ contentCount AA [1,1,1,2,2] 3 = 8 ∧
  contentCount B [1,1,1,2,2] 3 = 9 ∧ contentCount BB [1,1,1,2,2] 3 = 10 ∧
  weightedCount A [100,1,1] = 10824321600 ∧ weightedCount AA [100,1,1] = 10924271200 ∧
  weightedCount A [3,1,1] = 1875 ∧ weightedCount AA [3,1,1] = 1899 := by decide

-- Necessary parameter range of the two bad FIFO pattern pairs.
theorem parameterNecessaryA (t s b c d : Nat)
    (hc : 1 ≤ c) (h1 : b+c ≤ t) (h2 : c+d ≤ t) (h3 : s < b+c+d) :
    s+2 ≤ 2*t := by omega

theorem parameterNecessaryB (t s b c d : Nat)
    (hd : 1 ≤ d) (h1 : b ≤ t) (h2 : c+d ≤ t) (h3 : s < b+c) :
    s+2 ≤ 2*t := by omega

-- Compare a length-four meter-two continuation from empty with the
-- reachable two-car initial queue (2,1). The preferences have content 2^3,3.
-- The initial queue is incorporated by prescribing the first two arrivals.
def countWithPrefix (p : List Nat) (pref c : List Nat) (n : Nat) : Nat :=
  ((words n c.length).filter fun w => isContent w c && succeeds p (pref ++ w) n).length

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem initialQueueExample :
    contentCount [0,0,0,1] [2,2,2,3] 4 = 3 ∧
    countWithPrefix [0,0,0,1,2,3] [2,1] [2,2,2,3] 4 = 4 := by decide

#print axioms exact_examples
#print axioms parameterNecessaryA
#print axioms parameterNecessaryB
#print axioms initialQueueExample
end MeteredSparseFive15
