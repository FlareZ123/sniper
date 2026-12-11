import Std

namespace Agent77
set_option maxRecDepth 10000
set_option maxHeartbeats 0

-- All natural-valued overlaps satisfy the superadditivity used after deleting rows.
theorem min_add_bound (a b x y : Nat) :
    min a b + min x y ≤ min (a+x) (b+y) := by
  omega

def choose2 : Nat → Nat
  | 0 => 0
  | n+1 => choose2 n + n

@[simp] theorem choose2_succ (n : Nat) : choose2 (n+1) = choose2 n + n := rfl

-- Pair loss in one mixed column with q remaining occurrences and d removals.
theorem loss_one (q : Nat) : choose2 (q+1) = choose2 q + q := rfl

theorem loss_two (q : Nat) : choose2 (q+2) = choose2 q + q + (q+1) := by
  simp [choose2_succ]

theorem loss_three (q : Nat) : choose2 (q+3) = choose2 q + q + (q+1) + (q+2) := by
  simp [choose2_succ]

-- If t surviving neighbours belong to both deleted rows' colour classes,
-- x and y belong only to one, then the overlap penalty is the number of
-- unordered pairs in the union, plus the number in the intersection.
theorem choose2_add (a b : Nat) :
    choose2 (a+b) = choose2 a + choose2 b + a*b := by
  induction b with
  | zero => simp [choose2]
  | succ b ih => simp only [Nat.add_succ, choose2_succ, ih, Nat.mul_succ]; omega

theorem pair_penalty (x y t : Nat) :
    choose2 (x+y+t) + choose2 t =
      choose2 (x+t) + choose2 (y+t) + x*y := by
  simp only [choose2_add, Nat.add_mul]
  omega

-- Counted rank slots: one diagonal slot of cost r per rank and colour;
-- one unordered off-diagonal slot of cost r+s per colour and r<s.
def slotsDiag (n : Nat) : List Nat :=
  (List.range 7).flatMap (fun _ => List.range n)

def slotsEdge (n : Nat) : List Nat :=
  (List.range 7).flatMap (fun _ =>
    (List.range n).flatMap (fun r =>
      ((List.range n).filter (fun s => r < s)).map (fun s => r+s)))

def shortage (tau : Nat) (xs : List Nat) : Nat :=
  (xs.map (fun x => tau-x)).sum

theorem threshold_bound (tau : Nat) (xs : List Nat) :
    tau * xs.length ≤ xs.sum + shortage tau xs := by
  induction xs with
  | nil => simp [shortage]
  | cons x xs ih =>
    simp only [List.length_cons, Nat.mul_succ, List.sum_cons, shortage, List.map_cons] at *
    omega

theorem shortage_sublist (tau : Nat) {xs ys : List Nat} (h : xs.Sublist ys) :
    shortage tau xs ≤ shortage tau ys := by
  induction h with
  | slnil => simp [shortage]
  | cons a h ih =>
    simp only [shortage, List.map_cons, List.sum_cons] at *
    omega
  | cons_cons a h ih =>
    simp only [shortage, List.map_cons, List.sum_cons] at *
    omega

theorem floor_bound (tau : Nat) {xs ys : List Nat} (h : xs.Sublist ys) :
    tau * xs.length ≤ xs.sum + shortage tau ys :=
  Nat.le_trans (threshold_bound tau xs) (Nat.add_le_add_left (shortage_sublist tau h) _)

def floorCost (n tau : Nat) : Nat :=
  (n - shortage 1 (slotsDiag n)) +
  (tau * choose2 n - shortage tau (slotsEdge n))

-- Threshold 1 for diagonal costs; 6,5,5,4 for edge costs.
example : floorCost 12 6 = 247 := by decide
example : floorCost 11 5 = 188 := by decide
example : floorCost 10 5 = 137 := by decide
example : floorCost 9 4 = 97 := by decide
example : 9 * choose2 12 - floorCost 12 6 = 347 := by decide
example : 9 * choose2 11 - floorCost 11 5 = 307 := by decide
example : 9 * choose2 10 - floorCost 10 5 = 268 := by decide
example : 9 * choose2 9 - floorCost 9 4 = 227 := by decide

end Agent77
