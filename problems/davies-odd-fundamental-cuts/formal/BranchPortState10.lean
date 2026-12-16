import Std

namespace BranchPortState10

def states : List (List (List Nat)) := [
 [[],[1],[1],[],[513]], [[],[1],[],[1],[513]], [[],[],[1],[1],[513]],
 [[1],[1],[65,129],[65,16385],[513]], [[1],[2049,16385],[1],[65,16385],[513]],
 [[1],[2049,16385],[65,129],[1],[513]],
 [[1],[129,513,2049],[129,2049,8193],[1],[8721,17025]],
 [[1],[65,8193,16385],[1],[2049,8193,16385],[2565,17025]],
 [[1],[1],[65,513,16385],[65,129,513],[17025,33345]],
 [[1],[1],[65,513,2049],[65,513,8193],[2565,8721]],
 [[1],[129,8193,16385],[1],[513,8193,16385],[8721,33345]],
 [[1],[129,2049,8193],[129,513,2049],[1],[2565,33345]],
 [[1],[129,2049,16385],[65,129,2049],[1],[8721,17025]],
 [[1],[65,129,2049],[129,2049,16385],[1],[2565,8721,33345]],
 [[1],[2049,8193,16385],[1],[65,8193,16385],[2565,17025]],
 [[1],[513,8193,16385],[1],[129,8193,16385],[2565,8721,33345]],
 [[1],[1],[65,129,513],[65,513,16385],[17025,33345]],
 [[1],[1],[65,513,8193],[65,513,2049],[2565,8721,33345]]]

-- A line represented by {0,r}, where r has three nonzero distinct
-- group coordinates summing to zero. The first two 2-bit coordinates
-- determine the third by xor.
def lineMasks : List Nat := [65,129,513,2049,8193,16385]

def computedLines : List Nat :=
  ((List.range 16).filter fun r =>
    let x := r % 4
    let y := r / 4
    let z := x ^^^ y
    x != 0 && y != 0 && z != 0).map fun r => 1 + 2^r

theorem exact_line_masks : computedLines = lineMasks := by decide

def zeroPromise (s : List (List Nat)) (i : Nat) : Bool :=
  (s[i]!).contains 1

def linePromise (s : List (List Nat)) (i : Nat) : Bool :=
  (s[i]!).any fun x => lineMasks.contains x

def typeA (s : List (List Nat)) : Bool :=
  !zeroPromise s 0 &&
  ([1,2,3].filter fun i => zeroPromise s i).length == 2 &&
  (s[4]!).contains 513

def typeBC (s : List (List Nat)) : Bool :=
  zeroPromise s 0 &&
  ([1,2,3].filter fun i => zeroPromise s i).length == 1 &&
  [1,2,3].all fun i => zeroPromise s i || linePromise s i

theorem state_dichotomy : states.all (fun s => typeA s || typeBC s) = true := by decide

theorem type_counts : (states.filter typeA).length = 3 ∧ (states.filter typeBC).length = 15 := by decide

def repeated : Nat → List Nat
  | 1 => [0,1]
  | 2 => [0,2]
  | 3 => [1,2]
  | _ => []

def rowOfLine (m : Nat) : Nat :=
  ((List.range 16).find? fun r => m == 1 + 2^r).getD 0

def rowCoord (m i : Nat) : Nat :=
  let r := rowOfLine m
  let x := r % 4
  let y := r / 4
  if i == 0 then x else if i == 1 then y else x ^^^ y

def varies (s : List (List Nat)) (shape coord : Nat) : Bool :=
  let ls := (s[shape]!).filter fun m => lineMasks.contains m
  ls.any fun a => ls.any fun b => rowCoord a coord != rowCoord b coord

def bcVariation (s : List (List Nat)) : Bool :=
  [1,2,3].all fun shape => zeroPromise s shape ||
    (repeated shape).all fun coord => varies s shape coord

theorem repeated_coordinate_variation :
  (states.filter typeBC).all bcVariation = true := by decide

theorem two_nonzero_sum : ∀ t : Fin 4, ∃ a b : Fin 4,
    a.val ≠ 0 ∧ b.val ≠ 0 ∧ (a.val ^^^ b.val) = t.val := by decide

theorem three_forbids : ∀ a b c : Fin 3,
    ¬ (a = b ∧ b = c) → ∃ x y z : Fin 3,
    x ≠ a ∧ y ≠ b ∧ z ≠ c ∧ x ≠ y ∧ y ≠ z ∧ x ≠ z := by decide

theorem fixed_triple_two_forbids : ∀ h a b : Fin 3,
    ¬ (a = b ∧ a ≠ h) → ∃ x y : Fin 3,
    x ≠ h ∧ y ≠ h ∧ x ≠ y ∧ x ≠ a ∧ y ≠ b := by decide

theorem three_forbids_obstruction : ∀ a : Fin 3, ¬ ∃ x y z : Fin 3,
    x ≠ a ∧ y ≠ a ∧ z ≠ a ∧ x ≠ y ∧ y ≠ z ∧ x ≠ z := by decide

theorem fixed_triple_obstruction : ∀ h a : Fin 3, h ≠ a → ¬ ∃ x y : Fin 3,
    x ≠ h ∧ y ≠ h ∧ x ≠ y ∧ x ≠ a ∧ y ≠ a := by decide

end BranchPortState10

#print axioms BranchPortState10.repeated_coordinate_variation
#print axioms BranchPortState10.two_nonzero_sum
#print axioms BranchPortState10.three_forbids
#print axioms BranchPortState10.fixed_triple_two_forbids
#print axioms BranchPortState10.three_forbids_obstruction
#print axioms BranchPortState10.fixed_triple_obstruction
