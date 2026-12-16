import Std

namespace AdaptiveGaussianAgent35

/-- Integer masses are listed in increasing score order. -/
def bottomTrim (m : Nat) : List Nat → List Nat
  | [] => []
  | a :: as => (a - m) :: bottomTrim (m - a) as

theorem bottomTrim_sum (xs : List Nat) (m : Nat) :
    (bottomTrim m xs).sum = xs.sum - m := by
  induction xs generalizing m with
  | nil => simp [bottomTrim]
  | cons a xs ih =>
    simp only [bottomTrim, List.sum_cons, ih]
    omega

theorem drop_sum_le (xs : List Nat) (k : Nat) : (xs.drop k).sum ≤ xs.sum := by
  induction xs generalizing k with
  | nil => simp
  | cons a xs ih =>
    cases k with
    | zero => simp
    | succ k => simp only [List.drop_succ_cons, List.sum_cons]; have h := ih k; omega

/-- Every tail after increasing-score removal is exactly the minimum of the
original tail and the new total residual. Thus this same removal optimizes
all upper tails simultaneously. -/
theorem bottomTrim_tail (xs : List Nat) (m k : Nat) :
    ((bottomTrim m xs).drop k).sum = min (xs.drop k).sum (xs.sum - m) := by
  induction xs generalizing m k with
  | nil => simp [bottomTrim]
  | cons a xs ih =>
    cases k with
    | zero =>
      simp only [List.drop_zero, bottomTrim_sum]
      omega
    | succ k =>
      simp only [bottomTrim, List.drop_succ_cons, List.sum_cons, ih]
      have h := drop_sum_le xs k
      omega

/-- A removal cannot increase the old upper tail and its new upper tail is at
most its total residual. The bottom-trim envelope dominates any such removal. -/
theorem envelope_dominates (actual old residual : Nat)
    (h₁ : actual ≤ old) (h₂ : actual ≤ residual) : actual ≤ min old residual := by
  omega

/-- A shifted upper-tail comparison survives trimming, with the maximum of
pre-trim tail error and total-mass error (integer-scaled form). -/
theorem robust_min (a b c d e f : Int)
    (h₁ : a ≤ b + e) (h₂ : c ≤ d + f) :
    min a c ≤ min b d + max e f := by
  omega

/-- Recursive error budget: each layer contributes its one-step coupling
error and the cumulative demand-mass error. -/
def tri : Nat → Nat
  | 0 => 0
  | n+1 => tri n + (n+1)

theorem tri_succ (r : Nat) : tri (r+1) = tri r + r + 1 := by
  simp [tri, Nat.add_assoc]

theorem robust_budget_step (r η prior next massErr : Nat)
    (hp : prior ≤ tri r * η) (hm : massErr ≤ tri (r+1) * η)
    (hn : next ≤ max (prior + η) massErr) : next ≤ tri (r+1) * η := by
  rw [tri_succ, Nat.add_mul, Nat.add_mul, Nat.one_mul]
  rw [tri_succ, Nat.add_mul, Nat.add_mul, Nat.one_mul] at hm
  omega

/-- Strict comparison of the two rationally bounded tails; multiply by a
common positive denominator to use the integer form. -/
theorem certified_gap (P V Ph Vh ep ev : Int)
    (hp : Ph - ep ≤ P) (hv : V ≤ Vh + ev)
    (h : Ph - Vh > ep + ev) : P > V := by
  omega

#print axioms bottomTrim_sum
#print axioms drop_sum_le
#print axioms bottomTrim_tail
#print axioms envelope_dominates
#print axioms robust_min
#print axioms robust_budget_step
#print axioms certified_gap
end AdaptiveGaussianAgent35
