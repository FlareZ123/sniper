import Std

/-! Independent finite orbit coverage check for the degree-five hyperplane
    reduction over F_3. The polynomial and field enumerations are in C++.
    Integers encode coefficients little-endian in base 3. -/
namespace P5Hyperplane48

set_option maxRecDepth 100000
set_option maxHeartbeats 0

def digit (x i : Nat) : Nat := x / 3^i % 3
def scale (s x : Nat) : Nat :=
  (List.range 6).foldl (fun r i => r + (s * digit x i % 3) * 3^i) 0
def isMonic (x : Nat) : Bool :=
  x != 0 && ((List.range 6).reverse.find? (fun i => digit x i != 0)).any
    (fun i => digit x i == 1)
def norm (x : Nat) : Nat := if isMonic x then x else scale 2 x

def mul (x y : Nat) : Nat :=
  (List.range 6).foldl (fun r i =>
    r + ((List.range (i+1)).foldl
      (fun z j => z + digit x j * digit y (i-j)) 0 % 3) * 3^i) 0

def pow (x : Nat) : Nat → Nat
  | 0 => 1
  | n+1 => mul x (pow x n)

def group : List Nat := (List.range 81).filter fun m =>
  let a := digit m 0; let b := digit m 1
  let c := digit m 2; let d := digit m 3
  (a*d)%3 != (b*c)%3 &&
    (([a,b,c,d].find? (· != 0)).getD 0 == 1)

def trans (m : Nat) : List Nat :=
  let a := digit m 0; let b := digit m 1
  let c := digit m 2; let d := digit m 3
  (List.range 6).map fun i => mul (pow (b+3*a) i) (pow (d+3*c) (5-i))

def dot (x y : Nat) : Nat :=
  (List.range 6).foldl (fun r i => r + digit x i * digit y i) 0 % 3

def act (l : Nat) (cols : List Nat) : Nat :=
  norm ((cols.zipIdx).foldl (fun r (v,i) => r + dot l v * 3^i) 0)

def unique (xs : List Nat) : List Nat :=
  xs.foldl (fun acc x => if acc.contains x then acc else x :: acc) []

def orbit (l : Nat) : List Nat := unique (group.map fun m => act l (trans m))

def reps : List Nat := [1,3,9,10,11,30,31,33,36,37,38,82,83,85,86,91,92,95,100,104,247,254,277]
def allNormals : List Nat := (List.range 729).filter isMonic

theorem group_card : group.length = 24 := by decide

theorem normal_card : allNormals.length = 364 := by decide

theorem orbit_sizes : (reps.map fun r => (orbit r).length) =
    [4,12,12,12,12,4,8,12,12,24,24,12,12,24,24,12,12,24,12,24,24,24,24] := by decide

theorem complete_partition :
    allNormals.all (fun l => (reps.flatMap orbit).contains l) = true := by decide

-- The exact equality above implies coverage of every normal (no trust in a
-- manually chosen list of orbits).
theorem coverage (l : Nat) (h : l ∈ allNormals) : ∃ r ∈ reps, l ∈ orbit r := by
  exact List.mem_flatMap.mp (List.contains_iff_mem.mp ((List.all_eq_true.mp complete_partition) l h))

#print axioms group_card
#print axioms normal_card
#print axioms orbit_sizes
#print axioms complete_partition
#print axioms coverage
end P5Hyperplane48
