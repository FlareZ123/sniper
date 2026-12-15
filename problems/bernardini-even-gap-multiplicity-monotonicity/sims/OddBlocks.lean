import Std

/-! Coefficientwise reservoir for consecutive odd high gaps.
    The manuscript gives the ideal-to-polynomial model and forced gaps.
    This file proves the full unbounded binomial domination, with no
    finite search or native evaluation. -/
namespace OddBlocks

def choose : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | s+1, n+1 => choose s n + choose s (n+1)

@[simp] theorem choose_zero (s : Nat) : choose s 0 = 1 := by
  cases s <;> rfl

-- Coefficient of x^d (1+x)^s.
def shifted (s d n : Nat) : Nat := if d ≤ n then choose s (n-d) else 0

def sumN (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | u+1 => sumN f u + f u

theorem sumN_head (f : Nat → Nat) (u : Nat) :
    sumN f (u+1) = f 0 + sumN (fun d => f (d+1)) u := by
  induction u with
  | zero => simp [sumN]
  | succ u ih =>
    change sumN f (u+1) + f (u+1) = f 0 + (sumN (fun d => f (d+1)) u + f (u+1))
    rw [ih, Nat.add_assoc]

theorem sumN_congr (f g : Nat → Nat) (u : Nat) (h : ∀ d, d < u → f d = g d) :
    sumN f u = sumN g u := by
  induction u with
  | zero => rfl
  | succ u ih =>
    change sumN f u + f u = sumN g u + g u
    rw [ih (fun d hd => h d (by omega)), h u (by omega)]

-- Coefficient of the positive unsigned pre-block upper sum
-- sum_{d=0}^{u-1} x^d (1+x)^(s-min(d+1,L)).
def reserve (s L u n : Nat) : Nat :=
  sumN (fun d => shifted (s-min (d+1) L) d n) u

theorem min_succ (a b : Nat) : min (a+1) (b+1) = min a b + 1 := by omega

theorem shifted_zero (s : Nat) : shifted s 0 0 = 1 := by simp [shifted]

theorem sumN_zero (u : Nat) : sumN (fun _ => 0) u = 0 := by
  induction u with
  | zero => rfl
  | succ u ih => simp [sumN, ih]

theorem reserve_zero_degree (s L u : Nat) : reserve s L (u+1) 0 = 1 := by
  unfold reserve
  rw [sumN_head]
  have hz : sumN (fun d => shifted (s-min (d+1+1) L) (d+1) 0) u = 0 := by
    have he := sumN_congr (fun d => shifted (s-min (d+1+1) L) (d+1) 0) (fun _ => 0) u (by intro d _; simp [shifted])
    rw [he, sumN_zero]
  rw [hz, Nat.add_zero, shifted_zero]

theorem reserve_step (s L u n : Nat) :
    reserve (s+1) (L+1) (u+1) (n+1) =
    choose s (n+1) + reserve s L u n := by
  unfold reserve
  rw [sumN_head]
  have h1 : shifted (s+1-min (0+1) (L+1)) 0 (n+1) = choose s (n+1) := by
    simp [shifted]
  rw [h1]
  congr 1
  apply sumN_congr
  intro d _
  simp [shifted]

-- Exact binomial-reserve domination for all s,L,u,n, with u ≤ L+1.
theorem reserve_dom (s L u n : Nat) (hs : L ≤ s) (hu : u ≤ L+1) :
    reserve s L u n ≤ choose s n := by
  induction u generalizing s L n with
  | zero => exact Nat.zero_le _
  | succ u ih =>
    cases L with
    | zero =>
      have he : u = 0 := by omega
      subst u
      simp [reserve, sumN, shifted]
    | succ L =>
      cases s with
      | zero => omega
      | succ s =>
        cases n with
        | zero => simp [reserve_zero_degree]
        | succ n =>
          rw [reserve_step]
          change choose s (n+1) + reserve s L u n ≤ choose s n + choose s (n+1)
          have h := ih s L n (by omega) (by omega)
          omega

-- The intersection of the singleton-forbidden doubled positions
-- and the self-pair-forbidden interval is injectively indexed by
-- D+k in [D,L-1]. This is the numerical obligation of that map.
theorem collision_index (D L k : Nat) (hD : 1 ≤ D)
    (h : 2*(D+k) ≤ D+L-1) : D+k < L ∧ D ≤ D+k := by omega

end OddBlocks
#print axioms OddBlocks.reserve_dom
#print axioms OddBlocks.collision_index
