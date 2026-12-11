import Std

namespace NormOptimizer109

/-- Integer-scaled form of the cycle slope comparison. In the analytic proof
    the two penalties and derivatives are real; monotonic multiplication has
    exactly the same order argument. -/
theorem positive_cycle_gain (lf lg b df dg : Int)
    (hl : lf ≤ lg) (hf : lf * b ≤ df) (hg : dg ≤ lg * b)
    (hd : df < dg) : 0 < b := by
  by_cases hb : 0 < b
  · exact hb
  · have hn : b ≤ 0 := by omega
    have hr : lg * b ≤ lf * b := Int.mul_le_mul_of_nonpos_right hl hn
    omega

theorem zero_cycle_impossible (df dg : Int)
    (hf : 0 ≤ df) (hg : dg ≤ 0) (hd : df < dg) : False := by omega

structure Cell where
  low : Int
  high : Int
  sign : Int

def slopeLow (x : Cell) := x.sign * x.low
def slopeHigh (x : Cell) := x.sign * x.high

theorem signed_derivative (a b : Int) (h : a ≠ b) :
    (if a < b then a else -a) < (if a < b then b else -b) := by
  split <;> omega

theorem strict_sum (xs : List Cell) (hn : xs ≠ [])
    (h : ∀ x ∈ xs, slopeLow x < slopeHigh x) :
    (xs.map slopeLow).sum < (xs.map slopeHigh).sum := by
  induction xs with
  | nil => contradiction
  | cons a t ih =>
    have ha := h a (by simp)
    by_cases ht : t = []
    · subst t
      simpa using ha
    · have htail := ih ht (fun x hx => h x (by simp [hx]))
      simp only [List.map_cons, List.sum_cons]
      omega

/-- Gate mass saturation: if finitely many nonnegative deficits sum to zero,
    each deficit is zero. Used on finite truncations of the analytic series. -/
theorem sum_zero_forces_zero (xs : List Nat) (hs : xs.sum = 0) :
    ∀ x ∈ xs, x = 0 := by
  induction xs with
  | nil => simp
  | cons a t ih =>
    simp only [List.sum_cons] at hs
    have ha : a = 0 := by omega
    have ht : t.sum = 0 := by omega
    intro x hx
    simp only [List.mem_cons] at hx
    rcases hx with rfl | hx
    · exact ha
    · exact ih ht x hx

/-- Squared-density energy of a uniform mass on a rectangle, in cleared
    integer denominators: if alpha=k*beta in scaled units, alpha/beta=k. -/
theorem gate_energy_cleared (a b k : Nat) (h : a = k*b) :
    a*a = k*(a*b) := by
  calc
    a*a = (k*b)*a := congrArg (fun z => z*a) h
    _ = k*(a*b) := by rw [Nat.mul_assoc, Nat.mul_comm b a]

#print axioms positive_cycle_gain
#print axioms zero_cycle_impossible
#print axioms signed_derivative
#print axioms strict_sum
#print axioms sum_zero_forces_zero
#print axioms gate_energy_cleared
end NormOptimizer109
