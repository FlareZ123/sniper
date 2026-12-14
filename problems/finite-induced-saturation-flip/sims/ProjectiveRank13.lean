import Lean

def layer13 (i : Nat) : Nat :=
  if i < 1 then 0 else if i < 4 then 1 else if i < 5 then 2 else
  if i < 8 then 3 else if i < 9 then 4 else if i < 12 then 5 else 6

def entry13 (mode i j : Nat) : Nat :=
  if mode == 1 && i == 4 && j == 4 then 0 else
  if mode == 2 && i == 4 && j == 0 then 2 else
  if i == j then 1 else if layer13 i < layer13 j then 2 else 0

def support13 (mode i : Nat) : List Bool :=
  if i < 13 then
    (List.range 26).map (fun j => j >= 13 && entry13 mode i (j-13) != 0)
  else
    (List.range 26).map (fun j => j < 13 && entry13 mode j (i-13) != 0)

def goodSupport13 (mode : Nat) : Bool :=
  (List.range 26).all (fun i => (support13 mode i).any id &&
    (List.range 26).all (fun j => i == j || support13 mode i != support13 mode j))

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem deletion_support13 : goodSupport13 1 = true := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem addition_support13 : goodSupport13 2 = true := by decide

def v13 (i : Nat) : Nat := if i <= 4 then 1 else 0

def matvec13 (mode i : Nat) : Nat :=
  ((List.range 13).map (fun j => entry13 mode i j * v13 j)).foldl (· + ·) 0 % 3

theorem original_inverse_column13 :
  (List.range 13).all (fun i => matvec13 0 i == (if i == 4 then 1 else 0)) = true := by decide

theorem deletion_kernel13 :
  (List.range 13).all (fun i => matvec13 1 i == 0) = true := by decide

theorem addition_kernel13 :
  (List.range 13).all (fun i => matvec13 2 i == 0) = true := by decide

def minor13 (mode : Nat) : Bool :=
  (List.range 13).all (fun i => i == 4 || ((List.range 13).all (fun j =>
    j == 4 || ((i == j && entry13 mode i j == 1) ||
    (i != j && (i < j || entry13 mode i j == 0))))))

theorem deletion_minor13 : minor13 1 = true := by decide
theorem addition_minor13 : minor13 2 = true := by decide

#print axioms deletion_support13
#print axioms addition_support13
#print axioms original_inverse_column13
#print axioms deletion_kernel13
#print axioms addition_kernel13
#print axioms deletion_minor13
#print axioms addition_minor13
