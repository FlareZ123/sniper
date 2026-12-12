import Std.Tactic.Omega

def choose2 : Nat -> Nat
  | 0 => 0
  | n + 1 => choose2 n + n

theorem choose2_add (n m : Nat) :
    choose2 (n + m) = choose2 n + choose2 m + n * m := by
  induction m with
  | zero => simp [choose2]
  | succ m ih =>
      calc
        choose2 (n + (m + 1)) = choose2 (n + m) + (n + m) := by
          rw [Nat.add_succ]
          rfl
        _ = (choose2 n + choose2 m + n * m) + (n + m) := by rw [ih]
        _ = choose2 n + choose2 (m + 1) + n * (m + 1) := by
          simp [choose2, Nat.mul_succ, Nat.add_assoc, Nat.add_left_comm, Nat.add_comm]

def crossPairs : List Nat -> Nat
  | [] => 0
  | n :: ns => n * ns.sum + crossPairs ns

theorem choose2_sum_eq (xs : List Nat) :
    choose2 xs.sum = (xs.map choose2).sum + crossPairs xs := by
  induction xs with
  | nil => simp [choose2, crossPairs]
  | cons n ns ih =>
      simp only [List.sum_cons, List.map_cons, List.sum_cons, crossPairs]
      rw [choose2_add]
      rw [ih]
      omega
