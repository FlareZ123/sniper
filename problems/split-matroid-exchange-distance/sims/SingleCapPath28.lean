import Std

namespace SingleCapPath28

-- At a positive-to-negative residual path, at least one endpoint has
-- a strictly larger red load at its donor than at its recipient.
theorem endpoint_choice (xi xj yi yj : Nat)
    (hi : xi > yi) (hj : yj > xj) : xi > xj ∨ yj > yi := by
  omega

-- A strict transfer respects both caps and leaves a positive source unless
-- it is the one-to-zero move into an actual hole.
theorem strict_transfer (a b u : Nat) (hab : a > b) (hu : a ≤ u) :
    a - 1 ≤ u ∧ b + 1 ≤ u ∧ (a - 1 = 0 → a = 1 ∧ b = 0) := by
  omega

-- At the stalled reserved row, all remaining donors have a positive final
-- load. Here t counts that donor's as-yet unprocessed incident paths.
theorem stalled_donor (m low t : Nat) (hl : m ≤ low)
    (ht : 0 < t) :
    low + t ≥ m + 1 ∧ low + t - 1 ≥ m := by
  omega

theorem inward_safe (m low t p u : Nat)
    (hm : 0 < m) (hl : m ≤ low) (ht : 0 < t) (hp : p < m)
    (hc : low + t ≤ u) :
    low + t > p ∧ 1 ≤ low + t - 1 ∧ low + t - 1 ≤ u ∧ p + 1 ≤ u := by
  omega

-- Internal mover membership in a star schedule. A label toggles at its
-- unique introducing edge and its unique removing edge. The two edges are
-- ordered removal-before-introduction iff the label was initially present.
def bit (initial introduced removed : Bool) : Bool :=
  Bool.xor initial (Bool.xor introduced removed)

theorem removal_ready (initial introduced : Bool)
    (precedence : introduced = !initial) : bit initial introduced false = true := by
  cases initial <;> cases introduced <;> simp_all [bit]

theorem introduction_ready (initial removed : Bool)
    (precedence : removed = initial) : bit initial false removed = false := by
  cases initial <;> cases removed <;> simp_all [bit]

theorem mover_restored (initial : Bool) : bit initial true true = initial := by
  cases initial <;> decide

-- A combined red/outside closed walk has just one status-changing pivot
-- edge, which lowers the pivot red load. All intermediate pivot states
-- satisfy the quota when its final load is positive.
theorem pivot_positive (h u : Nat) (crossed : Bool)
    (hh : 2 ≤ h) (hu : h ≤ u) :
    1 ≤ h - (if crossed then 1 else 0) ∧ h - (if crossed then 1 else 0) ≤ u := by
  cases crossed <;> simp <;> omega

-- For the ordinary strict one-to-zero path, all internal red movers are
-- initially absent at the pivot, so each precedence edge points forward.
-- This is the scalar boundary condition used by the analytic path proof.
theorem zero_case (a b : Nat) (hab : a > b) (hz : a - 1 = 0) :
    a = 1 ∧ b = 0 := by omega

-- The exact final credit, over integers so that no truncated subtraction
-- hides a hypothesis: a coupled path of outside length t costs t-1 extra
-- and produces t outside agreements away from the reserved pivot.
theorem coupled_credit (N U r F C T m : Int) :
    (N - F - C + T - m) + (U - r + m - T) = N + U - r - F - C := by
  omega

theorem full_budget (N U r k F C T m used finish : Int)
    (total : N + U = r*k)
    (a : used ≤ N-F-C+T-m) (b : finish ≤ U-r+m-T) :
    used + finish ≤ r*(k-1)-F-C := by
  rw [Int.mul_sub, Int.mul_one]
  omega

theorem common_hole_budget (N U r k F C used finish : Int)
    (total : N+U=r*k) (a : used ≤ N-F-C) (b : finish ≤ U-r) :
    used+finish ≤ r*(k-1)-F-C := by
  rw [Int.mul_sub, Int.mul_one]
  omega

-- A finite nonreachable cut has no incoming arc. If it contains only
-- nonpositive divergence and at least one negative divergence, the sum is
-- strictly negative; this contradicts its nonnegative outgoing cut count.
theorem sum_nonpos (xs : List Int) (h : ∀ x ∈ xs, x ≤ 0) : xs.sum ≤ 0 := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have hs := ih (fun y hy => h y (by simp [hy]))
    simp only [List.sum_cons]
    omega

theorem sum_neg_of_mem (xs : List Int) (h : ∀ x ∈ xs, x ≤ 0)
    (z : Int) (hz : z ∈ xs) (hn : z < 0) : xs.sum < 0 := by
  induction xs with
  | nil => simp at hz
  | cons x xs ih =>
    have hx := h x (by simp)
    have htail : ∀ y ∈ xs, y ≤ 0 := fun y hy => h y (by simp [hy])
    rw [List.sum_cons]
    simp only [List.mem_cons] at hz
    rcases hz with hzx | hzxs
    · have hs := sum_nonpos xs htail
      omega
    · have hs := ih htail hzxs
      omega

theorem no_nonreachable_deficit (xs : List Int)
    (h : ∀ x ∈ xs, x ≤ 0) (cut : 0 ≤ xs.sum)
    (z : Int) (hz : z ∈ xs) : z = 0 := by
  have hz0 := h z hz
  by_cases hn : z < 0
  · have := sum_neg_of_mem xs h z hz hn
    omega
  · omega

#print axioms endpoint_choice
#print axioms strict_transfer
#print axioms stalled_donor
#print axioms inward_safe
#print axioms removal_ready
#print axioms introduction_ready
#print axioms mover_restored
#print axioms pivot_positive
#print axioms zero_case
#print axioms coupled_credit
#print axioms full_budget
#print axioms common_hole_budget
#print axioms no_nonreachable_deficit

end SingleCapPath28
