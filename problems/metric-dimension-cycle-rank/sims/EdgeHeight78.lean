import Std

namespace EdgeHeight78

-- The finite sign-change count on an arbitrary ordered sequence.
def switches (s : Nat → Bool) : Nat → Nat
  | 0 => 0
  | n+1 => switches s n + if s n = s (n+1) then 0 else 1

theorem switches_mono (s : Nat → Bool) {i j : Nat} (h : i ≤ j) :
    switches s i ≤ switches s j := by
  induction j with
  | zero =>
    have he : i = 0 := by omega
    subst i
    exact Nat.le_refl _
  | succ j ih =>
    by_cases he : i = j+1
    · subst i; exact Nat.le_refl _
    · have h' : i ≤ j := by omega
      have hm := ih h'
      simp only [switches]
      split <;> omega

theorem no_switch_same (s : Nat → Bool) {i j : Nat} (h : i ≤ j)
    (hc : switches s i = switches s j) : s i = s j := by
  induction j with
  | zero =>
    have he : i = 0 := by omega
    subst i
    rfl
  | succ j ih =>
    by_cases he : i = j+1
    · subst i; rfl
    · have h' : i ≤ j := by omega
      have hm := switches_mono s h'
      have hn : s j = s (j+1) := by
        by_cases hn : s j = s (j+1)
        · exact hn
        · simp [switches, hn] at hc
          omega
      have heq : switches s i = switches s j := by
        simpa [switches, hn] using hc
      exact (ih h' heq).trans hn

theorem one_switch (s : Nat → Bool) {i j : Nat} (h : i ≤ j)
    (hd : s i ≠ s j) : switches s i + 1 ≤ switches s j := by
  have hm := switches_mono s h
  by_cases hyes : switches s i + 1 ≤ switches s j
  · exact hyes
  · have hc : switches s i = switches s j := by omega
    exact False.elim (hd (no_switch_same s h hc))

theorem two_switches (s : Nat → Bool) {i j k : Nat}
    (hij : i ≤ j) (hjk : j ≤ k) (h1 : s i ≠ s j) (h2 : s j ≠ s k) :
    switches s i + 2 ≤ switches s k := by
  have a := one_switch s hij h1
  have b := one_switch s hjk h2
  omega

theorem three_switches (s : Nat → Bool) {i j k l : Nat}
    (hij : i ≤ j) (hjk : j ≤ k) (hkl : k ≤ l)
    (h1 : s i ≠ s j) (h2 : s j ≠ s k) (h3 : s k ≠ s l) :
    switches s i + 3 ≤ switches s l := by
  have a := two_switches s hij hjk h1 h2
  have b := one_switch s hkl h3
  omega

-- The two equal-height objects cannot force opposite rising traversals
-- of one positive-length forest edge.
theorem opposite_rise_impossible (a b ell : Int) (hp : ell > 0)
    (h1 : b = a + ell) (h2 : a = b + ell) : False := by omega

-- General accounting: a bad unsaturated block of r cut edges needs at
-- least r+1 sign changes. The spare survives any one-per-edge charge.
theorem spare_switch (r used total : Nat) (hu : used ≤ r)
    (ht : total ≥ r+1) : used < total := by omega

#print axioms switches_mono
#print axioms no_switch_same
#print axioms one_switch
#print axioms two_switches
#print axioms three_switches
#print axioms opposite_rise_impossible
#print axioms spare_switch

end EdgeHeight78
