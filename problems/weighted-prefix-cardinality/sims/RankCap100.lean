import Std

namespace RankCap100

-- Pascal coefficients, with the usual zero convention.
def ch : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _ + 1 => 0
  | _ + 1, 0 => 1
  | n + 1, j + 1 => ch n j + ch n (j + 1)

theorem ch_mono (n j : Nat) : ch n j ≤ ch (n + 1) j := by
  cases j with
  | zero => cases n <;> simp [ch]
  | succ j => simp only [ch]; omega

theorem ch_convex (n j : Nat) :
    2 * ch (n + 1) j ≤ ch (n + 2) j + ch n j := by
  cases j with
  | zero => cases n <;> simp [ch]
  | succ j =>
    have h := ch_mono n j
    simp only [ch]
    omega

-- Coefficient at position j is the count of free prefixes
-- which require j further b letters to attain the selected rank.
def lane : List Nat → Nat → Nat → Nat
  | [], _, _ => 0
  | c :: cs, n, j => c * ch n j + lane cs n (j + 1)

theorem lane_convex (cs : List Nat) (n j : Nat) :
    2 * lane cs (n + 1) j ≤ lane cs (n + 2) j + lane cs n j := by
  induction cs generalizing j with
  | nil => simp [lane]
  | cons c cs ih =>
    have h := Nat.mul_le_mul_left c (ch_convex n j)
    have hh := ih (j + 1)
    simp only [lane, Nat.mul_add] at *
    rw [← Nat.mul_assoc, Nat.mul_comm c 2, Nat.mul_assoc] at h
    omega

-- Convex integer capacities have nondecreasing first differences.
-- Multiplication by four merely clears the 11/4 cumulative bound.
theorem freeze_step (f : Nat → Nat) (g t : Nat)
    (conv : ∀ n, 2 * f (n + 1) ≤ f (n + 2) + f n)
    (step : 4 * f t + g ≤ 4 * f (t + 1)) :
    ∀ l, 4 * f (t + l) + g ≤ 4 * f (t + l + 1) := by
  intro l
  induction l with
  | zero => simpa using step
  | succ l ih =>
    have h := conv (t + l)
    change 4 * f (t + l + 1) + g ≤ 4 * f (t + l + 2)
    omega

theorem freeze_all (f : Nat → Nat) (g h z t : Nat)
    (conv : ∀ n, 2 * f (n + 1) ≤ f (n + 2) + f n)
    (initial : g * h ≤ 4 * f t + z)
    (step : 4 * f t + g ≤ 4 * f (t + 1)) :
    ∀ l, g * (h + l) ≤ 4 * f (t + l) + z := by
  intro l
  induction l with
  | zero => simpa using initial
  | succ l ih =>
    have hh := freeze_step f g t conv step l
    rw [Nat.add_succ, Nat.mul_succ]
    change g * (h + l) + g ≤ 4 * f (t + l + 1) + z
    omega

-- The actual rank-s lane polynomial, for arbitrary free stock counts.
theorem lane_freeze (cs : List Nat) (u k m t : Nat)
    (initial : 11 * u * (k + t) ≤ 4 * lane cs t 0 + 4 * u * m)
    (step : 4 * lane cs t 0 + 11 * u ≤ 4 * lane cs (t + 1) 0) :
    ∀ l, 11 * u * (k + t + l) ≤
      4 * lane cs (t + l) 0 + 4 * u * m := by
  exact freeze_all (fun n => lane cs n 0) (11*u) (k+t) (4*u*m) t
    (fun n => lane_convex cs n 0) initial step

#print axioms ch_convex
#print axioms lane_convex
#print axioms freeze_step
#print axioms freeze_all
#print axioms lane_freeze

end RankCap100
