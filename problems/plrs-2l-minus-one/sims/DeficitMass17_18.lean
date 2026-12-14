import Std
namespace DeficitMass17
def mergeFuel : Nat → List Nat → List Nat → List Nat
  | 0, xs, ys => xs ++ ys
  | _+1, [], ys => ys
  | _+1, xs, [] => xs
  | n+1, x::xs, y::ys => if x <= y then x :: mergeFuel n xs (y::ys) else y :: mergeFuel n (x::xs) ys
def mergePairs : List (List Nat) → List (List Nat)
  | [] => []
  | [xs] => [xs]
  | xs::ys::zs => mergeFuel (xs.length + ys.length) xs ys :: mergePairs zs
def mergeRounds : Nat → List (List Nat) → List Nat
  | 0, xs => xs.flatten
  | _+1, [] => []
  | _+1, [xs] => xs
  | n+1, xs => mergeRounds n (mergePairs xs)
def sortSmall (xs : List Nat) : List Nat := mergeRounds xs.length (xs.map (fun x => [x]))
def cert (L p : Nat) (v w : List Nat) : Bool :=
  let vw := v.flatMap (fun i => w.map (i + ·))
  v.all (· < L) && w.all (· < p) &&
  (sortSmall (w ++ vw ++ v.map (p + ·)) == sortSmall (w.map (L + ·) ++ vw.map (1 + ·) ++ v))
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem mass17_19 : cert 19 144
 [2,3,4,5,6,7,8,8,9,10,10,11,12,13,14,15,16]
 [2,3,6,7,8,11,12,15,19,20,23,24,24,28,29,33,35,38,39,40,42,44,47,51,51,55,56,56,60,60,65,67,69,71,72,74,76,78,83,83,87,87,88,92,92,96,99,101,103,104,105,108,110,114,115,119,119,120,123,124,128,131,132,135,136,137,140,141] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem mass17_51 : cert 51 48
 [6,7,12,13,16,18,19,22,25,28,31,32,34,37,38,43,44]
 [6,7,14,15,16,23,24,31,32,33,40,41] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem mass17_289 : cert 289 288
 [16,32,48,64,80,96,112,128,144,160,176,192,208,224,240,256,272]
 [16,33,50,67,84,101,118,135,152,169,186,203,220,237,254,271] = true := by decide
def coeff19 : List Nat := [1,0,2,2,2,2,2,1,4,1,4,2,2,2,2,2,3,1,2]
def coeff51 : List Nat := [1,1,1,1,1,0,2,3,1,1,1,0,2,3,1,0,3,0,2,3,1,0,3,1,0,3,1,0,3,1,0,2,3,0,3,1,0,2,3,1,1,1,0,2,3,1,1,1,1,1,2]
def coeff289 : List Nat := (List.range 289).map (fun i => if i == 288 then 2 else if i % 16 == 15 && i < 272 then 0 else if i % 16 == 0 && i > 0 then 3 else 1)
def rootEval (cs : List Nat) : Nat := ((cs.zipIdx).map (fun (c,i) => c * 2^(cs.length-1-i))).sum
set_option maxRecDepth 100000 in
theorem coeff19_shape : coeff19.length = 19 ∧ coeff19.head! = 1 ∧ coeff19.getLast! = 2 ∧ rootEval coeff19 = 2^19 ∧ coeff19.all (fun c => decide (0 <= c)) = true := by decide
set_option maxRecDepth 100000 in
theorem coeff51_shape : coeff51.length = 51 ∧ coeff51.head! = 1 ∧ coeff51.getLast! = 2 ∧ rootEval coeff51 = 2^51 ∧ coeff51.all (fun c => decide (0 <= c)) = true := by decide
set_option exponentiation.threshold 512 in
set_option maxRecDepth 100000 in
theorem coeff289_shape : coeff289.length = 289 ∧ coeff289.head! = 1 ∧ coeff289.getLast! = 2 ∧ rootEval coeff289 = 2^289 ∧ coeff289.all (fun c => decide (0 <= c)) = true := by decide
def v19 : List Nat := [2,3,4,5,6,7,8,8,9,10,10,11,12,13,14,15,16]
def v51 : List Nat := [6,7,12,13,16,18,19,22,25,28,31,32,34,37,38,43,44]
def v289 : List Nat := (List.range 17).map (fun i => 16 * (i+1))
def rSeq : Nat → List Nat → List Nat
  | prev, [] => [prev]
  | prev, c::cs => prev :: rSeq (2*prev-c) cs
def expectedR (L : Nat) (v : List Nat) : List Nat :=
  (List.range L).map (fun i => 1 + (v.filter (fun a => a == i)).length)
set_option maxRecDepth 100000 in
theorem profile19_matches_coefficients : rSeq 1 (coeff19.take 18) = expectedR 19 v19 := by decide
set_option maxRecDepth 100000 in
theorem profile51_matches_coefficients : rSeq 1 (coeff51.take 50) = expectedR 51 v51 := by decide
set_option maxRecDepth 100000 in
theorem profile289_matches_coefficients : rSeq 1 (coeff289.take 288) = expectedR 289 v289 := by decide
theorem terminal19 : coeff19.getLast! = 2 * (rSeq 1 (coeff19.take 18)).getLast! := by decide
theorem terminal51 : coeff51.getLast! = 2 * (rSeq 1 (coeff51.take 50)).getLast! := by decide
set_option maxRecDepth 100000 in
theorem terminal289 : coeff289.getLast! = 2 * (rSeq 1 (coeff289.take 288)).getLast! := by decide
end DeficitMass17
#print axioms DeficitMass17.mass17_19
#print axioms DeficitMass17.mass17_51
#print axioms DeficitMass17.mass17_289
#print axioms DeficitMass17.coeff19_shape
#print axioms DeficitMass17.coeff51_shape
#print axioms DeficitMass17.coeff289_shape
#print axioms DeficitMass17.profile19_matches_coefficients
#print axioms DeficitMass17.profile51_matches_coefficients
#print axioms DeficitMass17.profile289_matches_coefficients
#print axioms DeficitMass17.terminal19
#print axioms DeficitMass17.terminal51
#print axioms DeficitMass17.terminal289
