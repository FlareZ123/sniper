import Std

namespace PairPortState10

-- The literal width-three state family from the exact closure certificate.
-- Shape order: 111, 112, 121, 122, 123.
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

-- Type A: two exact-pair shapes with zero bound, all-distinct with its
-- mandatory row as a line. The missing exact-pair shape selects the
-- required inequality between the equal coordinates in that shape.
def typeA (s : List (List Nat)) : Bool :=
  !zeroPromise s 0 &&
  ([1,2,3].filter fun i => zeroPromise s i).length == 2 &&
  (s[4]!).contains 513

-- Type B/C: all-equal and one exact-pair shape have zero bound;
-- every other exact-pair shape has a full-support line option.
-- The zero exact-pair shape selects the preferred equality.
def typeBC (s : List (List Nat)) : Bool :=
  zeroPromise s 0 &&
  ([1,2,3].filter fun i => zeroPromise s i).length == 1 &&
  [1,2,3].all fun i => zeroPromise s i || linePromise s i

theorem state_dichotomy : states.all (fun s => typeA s || typeBC s) = true := by decide

theorem type_counts : (states.filter typeA).length = 3 ∧ (states.filter typeBC).length = 15 := by decide

-- Two distinct endpoint colors can always be joined by a length-two
-- inequality path with an intermediate nonzero label (also for equal endpoints).
theorem two_step : ∀ a b : Fin 3, ∃ c : Fin 3, a ≠ c ∧ c ≠ b := by decide

-- Rank propagation on a path, independent of the graph size. A local
-- cancellation condition forces the nonzero-status flags to agree along
-- each child-child edge; hence a zero endpoint forces every flag on a
-- connected path to be zero.
def along : List Bool → Bool
  | [] => true
  | [_] => true
  | x :: y :: xs => (x == y) && along (y :: xs)

theorem along_constant : ∀ (xs : List Bool) (x : Bool),
    along (x :: xs) = true → xs.all (fun y => y == x) = true := by
  intro xs
  induction xs with
  | nil => simp
  | cons y ys ih =>
    intro x h
    simp only [along, Bool.and_eq_true] at h
    have e : x = y := by simpa using h.1
    subst y
    simp [ih x h.2]

end PairPortState10

#print axioms PairPortState10.exact_line_masks
#print axioms PairPortState10.state_dichotomy
#print axioms PairPortState10.type_counts
#print axioms PairPortState10.two_step
#print axioms PairPortState10.along_constant
