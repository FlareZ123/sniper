import Std
namespace NaplesFixedSupport101

def fib : Nat → Nat
  | 0 => 0
  | 1 => 1
  | n+2 => fib (n+1) + fib n

theorem fib_one : fib 1 = 1 := rfl
theorem fib_two : fib 2 = 1 := rfl

/-- If one updated state is bounded by the sum of the two old largest
values, and the second largest is bounded by the old largest, the
Fibonacci top-two envelope advances by one step. -/
theorem pair_step {j a b a' b' : Nat}
    (ha : a ≤ fib (j+2))
    (hb : b ≤ fib (j+1))
    (hnew : a' ≤ a+b)
    (hold : b' ≤ a) :
    a' ≤ fib (j+3) ∧ b' ≤ fib (j+2) := by
  constructor
  · calc
      a' ≤ a+b := hnew
      _ ≤ fib (j+2) + fib (j+1) := Nat.add_le_add ha hb
      _ = fib (j+3) := by simp [fib, Nat.add_comm]
  · exact Nat.le_trans hold ha

/-- The sum of the two largest entries is bounded by the next Fibonacci
number. -/
theorem pair_sum_step {j a b a' b' : Nat}
    (ha : a ≤ fib (j+2))
    (hb : b ≤ fib (j+1))
    (hnew : a' ≤ a+b)
    (hold : b' ≤ a) :
    a'+b' ≤ fib (j+4) := by
  obtain ⟨ha',hb'⟩ := pair_step ha hb hnew hold
  calc
    a'+b' ≤ fib (j+3)+fib (j+2) := Nat.add_le_add ha' hb'
    _ = fib (j+4) := by simp [fib, Nat.add_comm]

theorem initial_pair :
    1 ≤ fib (0+2) ∧ 1 ≤ fib (0+1) := by
  simp [fib]

end NaplesFixedSupport101
