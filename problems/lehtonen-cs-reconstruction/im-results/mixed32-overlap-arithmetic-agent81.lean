import Lean

/-- The weak mixed-(3,2) threshold. -/
def weakThreshold (k : Nat) : Nat := max (2 * k + 1) (k + 5)

/-- At the weak threshold, a content with at most k-1 singleton letters
    leaves at least six repeated occurrences. -/
theorem repeatedMass_ge_six
    (k n l : Nat)
    (hn : weakThreshold k <= n)
    (hl : l <= k - 1) :
    6 <= n - l := by
  unfold weakThreshold at hn
  omega

/-- A six-coordinate overlap leaves room for all singleton positions
    whenever there are at most k-2 singleton letters. -/
theorem commonFree_ge_singletons_plus_one
    (k n l : Nat)
    (hn : weakThreshold k <= n)
    (hl : l <= k - 2) :
    l + 1 <= n - 6 := by
  unfold weakThreshold at hn
  omega

/-- A five-coordinate overlap leaves one extra common free position
    for every possible singleton count. -/
theorem fiveOverlap_commonFree_ge_singletons_plus_one
    (k n l : Nat)
    (hn : weakThreshold k <= n)
    (hk : 2 <= k)
    (hl : l <= k - 1) :
    l + 1 <= n - 5 := by
  unfold weakThreshold at hn
  omega

/-- If the repeated support has at most k-l letters, the total repeated
    mass exceeds the all-2 baseline by at least l+1. -/
theorem repeatedExcess_ge_singleton_count_plus_one
    (k n l r : Nat)
    (hn : 2 * k + 1 <= n)
    (hr : r <= k - l) :
    2 * r + l + 1 <= n - l := by
  omega
