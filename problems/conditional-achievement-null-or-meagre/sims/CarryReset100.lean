import Std
namespace CarryReset100

-- A nonextreme digit decreases a nonzero clamped carry by at least one.
theorem clamp_strict (r x d : Int)
    (hd : 0 ≤ d) (hr : 2*d ≤ r-1) (hx : 0 ≤ x) (hxr : x ≤ r-1) :
    ∃ n : Int, d ≤ n ∧ n ≤ r-1-d ∧ -d ≤ n-x ∧ n-x ≤ d ∧
      (0 < d → 1 ≤ x → x ≤ r-2 → 1-d ≤ n-x ∧ n-x ≤ d-1) := by
  by_cases h : x < d
  · exact ⟨d, by omega, by omega, by omega, by omega, by omega⟩
  · by_cases h' : x > r-1-d
    · exact ⟨r-1-d, by omega, by omega, by omega, by omega, by omega⟩
    · exact ⟨x, by omega, by omega, by omega, by omega, by omega⟩

-- A unit carry can be inserted or removed at margin-one digits,
-- provided the two nonzero carries never occur at the same transition.
theorem isolated_unit_transition (r x a b : Int)
    (hx : 0 ≤ x) (hxr : x ≤ r-1)
    (ha : -1 ≤ a) (ha' : a ≤ 1) (hb : -1 ≤ b) (hb' : b ≤ 1)
    (hz : a = 0 ∨ b = 0)
    (hg : a ≠ 0 ∨ b ≠ 0 → 1 ≤ x ∧ x ≤ r-2) :
    let n := x+b; let m := -a
    0 ≤ n ∧ n ≤ r-1 ∧ m ≤ n ∧ -m ≤ n ∧
      m ≤ r-1-n ∧ -m ≤ r-1-n ∧ b = r*(a+m)+n-x := by
  dsimp
  simp
  by_cases h : a = 0 ∧ b = 0
  · omega
  · have hh := hg (by omega)
    omega

-- The strict-decrease implication gives a finite reset if enough
-- nonextreme digits occur. This is a finite integer induction, not
-- an assumption about real limits.
theorem reset_after_good (D : Nat) (u : Nat → Nat) (g : Nat → Nat)
    (hbase : u 0 ≤ D) (hg0 : g 0 = 0)
    (hstep : ∀ k, u (k+1) ≤ u k ∧
      (g (k+1) = g k ∨ g (k+1) = g k + 1) ∧
      (g (k+1) = g k + 1 → 0 < u k → u (k+1) + 1 ≤ u k)) :
    ∀ k, u k ≤ D - g k := by
  intro k
  induction k with
  | zero => simpa [hg0] using hbase
  | succ k ih =>
    obtain ⟨hm, hg, hs⟩ := hstep k
    rcases hg with h | h
    · omega
    · by_cases h0 : 0 < u k
      · have hh := hs h h0
        omega
      · omega

#print axioms clamp_strict
#print axioms isolated_unit_transition
#print axioms reset_after_good
end CarryReset100
