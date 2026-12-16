import Std

namespace A62Agent71

def p : Nat := 139

def matrix : List (List Nat) := [
  [109,44,41,100,72,71],
  [25,106,44,12,100,84],
  [55,39,127,95,33,114],
  [68,67,39,98,95,30]]

def cols : List (List Nat) := (List.range 6).flatMap fun a =>
  ((List.range 6).filter (a < ·)).flatMap fun b =>
  ((List.range 6).filter (b < ·)).flatMap fun c =>
  ((List.range 6).filter (c < ·)).map fun d => [a,b,c,d]

def perms : List (List Nat) := (List.range 4).flatMap fun a =>
  ((List.range 4).filter (· != a)).flatMap fun b =>
  ((List.range 4).filter fun c => c != a && c != b).flatMap fun c =>
  ((List.range 4).filter fun d => d != a && d != b && d != c).map fun d => [a,b,c,d]

def term (cs perm : List Nat) : Nat :=
  (List.range 4).foldl (fun s i => (s * matrix[i]![cs[perm[i]!]!]!) % p) 1

def inversions (perm : List Nat) : Nat :=
  ((List.range 4).flatMap fun i => (List.range 4).filter fun j =>
    i < j && perm[j]! < perm[i]!).length

def permanent (cs : List Nat) : Nat :=
  perms.foldl (fun s perm => (s + term cs perm) % p) 0

def determinant (cs : List Nat) : Nat :=
  perms.foldl (fun s perm => (s + if inversions perm % 2 == 0 then term cs perm else p - term cs perm) % p) 0

theorem counts : cols.length = 15 ∧ perms.length = 24 := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem all_permanents_zero : cols.map permanent = List.replicate 15 0 := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem all_determinants_nonzero : (cols.map determinant).all (· != 0) = true := by decide

#eval cols.map determinant
#print axioms counts
#print axioms all_permanents_zero
#print axioms all_determinants_nonzero
end A62Agent71
