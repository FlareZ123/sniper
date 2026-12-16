import Std

namespace DeficitMass16

def mergeFuel : Nat → List Nat → List Nat → List Nat
  | 0, xs, ys => xs ++ ys
  | _+1, [], ys => ys
  | _+1, xs, [] => xs
  | n+1, x::xs, y::ys =>
      if x <= y then x :: mergeFuel n xs (y::ys)
      else y :: mergeFuel n (x::xs) ys

def mergePairs : List (List Nat) → List (List Nat)
  | [] => []
  | [xs] => [xs]
  | xs::ys::zs => mergeFuel (xs.length + ys.length) xs ys :: mergePairs zs

def mergeRounds : Nat → List (List Nat) → List Nat
  | 0, xs => xs.flatten
  | _+1, [] => []
  | _+1, [xs] => xs
  | n+1, xs => mergeRounds n (mergePairs xs)

def sortSmall (xs : List Nat) : List Nat :=
  mergeRounds xs.length (xs.map (fun x => [x]))

def cert (L p : Nat) (v w : List Nat) : Bool :=
  let vw := v.flatMap (fun i => w.map (i + ·))
  v.all (· < L) && w.all (· < p) &&
  (sortSmall (w ++ vw ++ v.map (p + ·)) ==
    sortSmall (w.map (L + ·) ++ vw.map (1 + ·) ++ v))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem mass16_1 : cert 64 60
  [12, 13, 14, 15, 24, 25, 26, 27, 36, 37, 38, 39, 48, 49, 50, 51]
  [12, 13, 14, 15, 28, 29, 30, 31, 44, 45, 46, 47] = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem mass16_2 : cert 128 126
  [14, 15, 28, 29, 42, 43, 56, 57, 70, 71, 84, 85, 98, 99, 112, 113]
  [14, 15, 30, 31, 46, 47, 62, 63, 78, 79, 94, 95, 110, 111] = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem mass16_3 : cert 256 255
  [15, 30, 45, 60, 75, 90, 105, 120, 135, 150, 165, 180, 195, 210, 225, 240]
  [15, 31, 47, 63, 79, 95, 111, 127, 143, 159, 175, 191, 207, 223, 239] = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem mass16_4 : cert 14 30
  [2, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 8, 9, 9, 10, 11]
  [2, 3, 4, 5, 8, 9, 14, 14, 15, 15, 20, 21, 24, 25, 26, 27] = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem mass16_5 : cert 20 18
  [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17]
  [2, 3, 6, 7, 10, 11, 14, 15] = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem mass16_6 : cert 24 10
  [2, 3, 4, 5, 6, 7, 8, 9, 14, 15, 16, 17, 18, 19, 20, 21]
  [2, 3, 6, 7] = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem mass16_7 : cert 32 6
  [2, 3, 4, 5, 10, 11, 12, 13, 18, 19, 20, 21, 26, 27, 28, 29]
  [2, 3] = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem mass16_8 : cert 12 7
  [2, 3, 3, 4, 4, 5, 5, 5, 6, 6, 6, 7, 7, 8, 8, 9]
  [2, 3, 3, 4] = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem mass16_9 : cert 32 30
  [2, 4, 6, 8, 10, 12, 14, 15, 16, 17, 19, 21, 23, 25, 27, 29]
  [2, 5, 8, 11, 14, 15, 18, 21, 24, 27] = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem mass16_10 : cert 24 20
  [3, 4, 6, 7, 9, 10, 10, 11, 12, 13, 13, 14, 16, 17, 19, 20]
  [3, 4, 8, 9, 10, 11, 15, 16] = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem mass16_11 : cert 52 51
  [3, 6, 9, 12, 15, 18, 21, 24, 27, 30, 33, 36, 39, 42, 45, 48]
  [3, 7, 11, 15, 19, 23, 27, 31, 35, 39, 43, 47] = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem mass16_12 : cert 56 27
  [3, 6, 9, 12, 15, 18, 21, 24, 31, 34, 37, 40, 43, 46, 49, 52]
  [3, 7, 11, 15, 19, 23] = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem mass16_13 : cert 64 15
  [3, 6, 9, 12, 19, 22, 25, 28, 35, 38, 41, 44, 51, 54, 57, 60]
  [3, 7, 11] = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem mass16_14 : cert 24 20
  [4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19]
  [4, 5, 6, 7, 12, 13, 14, 15] = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem mass16_15 : cert 32 12
  [4, 5, 6, 7, 8, 9, 10, 11, 20, 21, 22, 23, 24, 25, 26, 27]
  [4, 5, 6, 7] = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem mass16_16 : cert 64 30
  [4, 8, 12, 15, 16, 19, 23, 27, 36, 40, 44, 47, 48, 51, 55, 59]
  [4, 9, 14, 15, 20, 25] = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem mass16_17 : cert 56 54
  [6, 7, 12, 13, 18, 19, 24, 25, 30, 31, 36, 37, 42, 43, 48, 49]
  [6, 7, 14, 15, 22, 23, 30, 31, 38, 39, 46, 47] = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem mass16_18 : cert 64 30
  [6, 7, 12, 13, 18, 19, 24, 25, 38, 39, 44, 45, 50, 51, 56, 57]
  [6, 7, 14, 15, 22, 23] = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem mass16_19 : cert 120 119
  [7, 14, 21, 28, 35, 42, 49, 56, 63, 70, 77, 84, 91, 98, 105, 112]
  [7, 15, 23, 31, 39, 47, 55, 63, 71, 79, 87, 95, 103, 111] = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem mass16_20 : cert 128 63
  [7, 14, 21, 28, 35, 42, 49, 56, 71, 78, 85, 92, 99, 106, 113, 120]
  [7, 15, 23, 31, 39, 47, 55] = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem mass16_21 : cert 32 24
  [8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23]
  [8, 9, 10, 11, 12, 13, 14, 15] = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem mass16_22 : cert 64 60
  [8, 9, 16, 17, 24, 25, 30, 31, 32, 33, 38, 39, 46, 47, 54, 55]
  [8, 9, 18, 19, 28, 29, 30, 31, 40, 41, 50, 51] = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem mass16_23 : cert 128 126
  [8, 16, 24, 32, 40, 48, 56, 63, 64, 71, 79, 87, 95, 103, 111, 119]
  [8, 17, 26, 35, 44, 53, 62, 63, 72, 81, 90, 99, 108, 117] = true := by decide

-- A zero-based literal PLRS: H[0]=1; add one during startup n<L.
def coefficients : List Nat := [1,0,2,2,2,3,1,1,1,0,2,1,3,3,3,4,2,3,1,2]

def nextTerm (rev : List Nat) : Nat :=
  ((coefficients.zip rev).map (fun (c, h) => c*h)).sum +
  (if rev.length < coefficients.length then 1 else 0)

def revTerms : Nat → List Nat
  | 0 => [1]
  | n+1 => let rev := revTerms n; nextTerm rev :: rev

def gap (n : Nat) : Int :=
  let rev := revTerms n
  1 + (rev.drop 1).sum - rev.head!

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem literal_first_40 : (List.range 40).all (fun n => decide (0 ≤ gap n)) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem literal_failure : gap 40 = -2 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem literal_term40 : (revTerms 40).head! = 889877164620 := by decide

theorem literal_length : coefficients.length = 20 := by decide

theorem literal_endpoints : coefficients.head! = 1 ∧ coefficients.getLast! = 2 := by decide

def rootEval : Nat := ((coefficients.zipIdx).map (fun (c,i) => c*2^(coefficients.length-1-i))).sum

theorem literal_root2 : rootEval = 2^20 := by decide

end DeficitMass16
#print axioms DeficitMass16.mass16_1
#print axioms DeficitMass16.mass16_2
#print axioms DeficitMass16.mass16_3
#print axioms DeficitMass16.mass16_4
#print axioms DeficitMass16.mass16_5
#print axioms DeficitMass16.mass16_6
#print axioms DeficitMass16.mass16_7
#print axioms DeficitMass16.mass16_8
#print axioms DeficitMass16.mass16_9
#print axioms DeficitMass16.mass16_10
#print axioms DeficitMass16.mass16_11
#print axioms DeficitMass16.mass16_12
#print axioms DeficitMass16.mass16_13
#print axioms DeficitMass16.mass16_14
#print axioms DeficitMass16.mass16_15
#print axioms DeficitMass16.mass16_16
#print axioms DeficitMass16.mass16_17
#print axioms DeficitMass16.mass16_18
#print axioms DeficitMass16.mass16_19
#print axioms DeficitMass16.mass16_20
#print axioms DeficitMass16.mass16_21
#print axioms DeficitMass16.mass16_22
#print axioms DeficitMass16.mass16_23
#print axioms DeficitMass16.literal_first_40
#print axioms DeficitMass16.literal_failure
#print axioms DeficitMass16.literal_term40
#print axioms DeficitMass16.literal_length
#print axioms DeficitMass16.literal_endpoints
#print axioms DeficitMass16.literal_root2
