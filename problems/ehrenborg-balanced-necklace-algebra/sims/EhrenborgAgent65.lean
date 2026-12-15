import Std

-- Exact finite regressions for the normal-coordinate word count.
-- The general identity is proved combinatorially in the review manuscript;
-- these kernel-checked instances are deliberately not presented as its proof.
set_option maxRecDepth 100000
set_option maxHeartbeats 10000000

def choose : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _ + 1 => 0
  | _ + 1, 0 => 1
  | n + 1, k + 1 => choose n k + choose n (k + 1)

def digitCounts : Nat → Nat → Nat × Nat
  | 0, _ => (0, 0)
  | n + 1, x =>
      let c := digitCounts n (x / 4)
      (c.1 + if x % 4 == 0 then 1 else 0,
       c.2 + if x % 4 == 1 then 1 else 0)

def balanced : Nat → Nat → Bool
  | n, x =>
      let c := digitCounts n x
      decide (c.1 = c.2)

def countBalanced (n : Nat) : Nat :=
  ((List.range (4 ^ n)).filter (balanced n)).length

theorem balanced_words_1 : countBalanced 1 = choose 2 1 := by decide
theorem balanced_words_2 : countBalanced 2 = choose 4 2 := by decide
theorem balanced_words_3 : countBalanced 3 = choose 6 3 := by decide
theorem balanced_words_4 : countBalanced 4 = choose 8 4 := by decide
theorem balanced_words_5 : countBalanced 5 = choose 10 5 := by decide
theorem balanced_words_6 : countBalanced 6 = choose 12 6 := by decide
