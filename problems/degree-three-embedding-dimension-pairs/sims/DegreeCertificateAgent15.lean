import Lean

namespace DegreeCertificate

-- A codeword is a bitmask. Bits are numbered 0,...,n-1.
def relation (code : List Nat) (s t : Nat) : Bool :=
  code.all fun w => !(((w &&& s) == s) && ((w &&& t) == 0))

def deletions (n s : Nat) : List Nat :=
  ((List.range n).filter fun i => s.testBit i).map fun i => s - 2^i

def minimal (n : Nat) (code : List Nat) (s t : Nat) : Bool :=
  relation code s t &&
  (deletions n s).all (fun u => !(relation code u t)) &&
  (deletions n t).all (fun u => !(relation code s u))

def weight (n s : Nat) : Nat := ((List.range n).filter fun i => s.testBit i).length

-- Recursion enumerates exactly the three choices per label: neither, S, T.
def disjointPairs : Nat → List (Nat × Nat)
  | 0 => [(0, 0)]
  | n+1 => (disjointPairs n).flatMap fun (s,t) =>
      [(s,t),(s+2^n,t),(s,t+2^n)]

def check (n : Nat) (code : List Nat) : Bool :=
  (disjointPairs n).all fun (s,t) =>
    !(minimal n code s t) || weight n s + weight n t <= 3

def witness (n : Nat) (code : List Nat) : Bool :=
  (disjointPairs n).any fun (s,t) =>
    minimal n code s t && weight n s + weight n t == 3

def L : List Nat := [0,4,5,6,7,8,9,12,13,24,25,30]
def R : List Nat := [0,3,6,7,12,14,24,28,33,35,48,49,56]
def F : List Nat := [0,3,6,7,24,48,56,64,67,128,131,134,135,140,142,152,156,176,184,256,304,448]
def D2 : List Nat := [0,3,6,7,12,14,80,83,160,172,192,240]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem L_degree_three : check 5 L = true ∧ witness 5 L = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem R_degree_three : check 6 R = true ∧ witness 6 R = true := by decide


-- Recursively traverse the ternary cube without constructing a large list.
def checkFrom (n : Nat) (code : List Nat) (s t : Nat) : Nat → Bool
  | 0 => !(minimal n code s t) || weight n s + weight n t <= 3
  | k+1 => checkFrom n code s t k && checkFrom n code (s+2^k) t k && checkFrom n code s (t+2^k) k

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem F_prefix_0 : checkFrom 9 F 0 0 6 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem F_prefix_1 : checkFrom 9 F 256 0 6 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem F_prefix_2 : checkFrom 9 F 0 256 6 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem F_prefix_3 : checkFrom 9 F 128 0 6 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem F_prefix_4 : checkFrom 9 F 384 0 6 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem F_prefix_5 : checkFrom 9 F 128 256 6 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem F_prefix_6 : checkFrom 9 F 0 128 6 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem F_prefix_7 : checkFrom 9 F 256 128 6 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem F_prefix_8 : checkFrom 9 F 0 384 6 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem F_prefix_9 : checkFrom 9 F 64 0 6 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem F_prefix_10 : checkFrom 9 F 320 0 6 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem F_prefix_11 : checkFrom 9 F 64 256 6 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem F_prefix_12 : checkFrom 9 F 192 0 6 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem F_prefix_13 : checkFrom 9 F 448 0 6 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem F_prefix_14 : checkFrom 9 F 192 256 6 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem F_prefix_15 : checkFrom 9 F 64 128 6 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem F_prefix_16 : checkFrom 9 F 320 128 6 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem F_prefix_17 : checkFrom 9 F 64 384 6 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem F_prefix_18 : checkFrom 9 F 0 64 6 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem F_prefix_19 : checkFrom 9 F 256 64 6 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem F_prefix_20 : checkFrom 9 F 0 320 6 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem F_prefix_21 : checkFrom 9 F 128 64 6 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem F_prefix_22 : checkFrom 9 F 384 64 6 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem F_prefix_23 : checkFrom 9 F 128 320 6 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem F_prefix_24 : checkFrom 9 F 0 192 6 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem F_prefix_25 : checkFrom 9 F 256 192 6 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem F_prefix_26 : checkFrom 9 F 0 448 6 = true := by decide

def Fcheck : Bool := (disjointPairs 3).all fun (s,t) => checkFrom 9 F (64*s) (64*t) 6
theorem F_degree_bound : Fcheck = true := by
  change ((checkFrom 9 F 0 0 6 && (checkFrom 9 F 256 0 6 && (checkFrom 9 F 0 256 6 && (checkFrom 9 F 128 0 6 && (checkFrom 9 F 384 0 6 && (checkFrom 9 F 128 256 6 && (checkFrom 9 F 0 128 6 && (checkFrom 9 F 256 128 6 && (checkFrom 9 F 0 384 6 && (checkFrom 9 F 64 0 6 && (checkFrom 9 F 320 0 6 && (checkFrom 9 F 64 256 6 && (checkFrom 9 F 192 0 6 && (checkFrom 9 F 448 0 6 && (checkFrom 9 F 192 256 6 && (checkFrom 9 F 64 128 6 && (checkFrom 9 F 320 128 6 && (checkFrom 9 F 64 384 6 && (checkFrom 9 F 0 64 6 && (checkFrom 9 F 256 64 6 && (checkFrom 9 F 0 320 6 && (checkFrom 9 F 128 64 6 && (checkFrom 9 F 384 64 6 && (checkFrom 9 F 128 320 6 && (checkFrom 9 F 0 192 6 && (checkFrom 9 F 256 192 6 && (checkFrom 9 F 0 448 6 && true)))))))))))))))))))))))))))) = true
  simp only [F_prefix_0, F_prefix_1, F_prefix_2, F_prefix_3, F_prefix_4, F_prefix_5, F_prefix_6, F_prefix_7, F_prefix_8, F_prefix_9, F_prefix_10, F_prefix_11, F_prefix_12, F_prefix_13, F_prefix_14, F_prefix_15, F_prefix_16, F_prefix_17, F_prefix_18, F_prefix_19, F_prefix_20, F_prefix_21, F_prefix_22, F_prefix_23, F_prefix_24, F_prefix_25, F_prefix_26, Bool.and_self]
theorem F_degree_witness : minimal 9 F 2 5 = true ∧ weight 9 2 + weight 9 5 = 3 := by decide
#print axioms L_degree_three
#print axioms R_degree_three
#print axioms F_degree_bound
#print axioms F_degree_witness
end DegreeCertificate
