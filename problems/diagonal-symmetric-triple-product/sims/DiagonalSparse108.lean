import Lean
namespace DiagonalSparse108

-- A compressed zero gap has the same parity and length at most nine.
def capGap (g : Nat) : Nat := if g < 8 then g else 8 + g % 2

theorem cap_bound (g : Nat) : capGap g ≤ 9 := by
  unfold capGap
  split <;> omega

theorem cap_le (g : Nat) : capGap g ≤ g := by
  unfold capGap
  split <;> omega

theorem cap_parity (g : Nat) : capGap g % 2 = g % 2 := by
  unfold capGap
  split <;> omega

theorem cap_changed (g : Nat) (h : capGap g < g) : 8 ≤ capGap g := by
  by_cases hg : g < 8
  · simp [capGap,hg] at h
  · simp [capGap,hg]

-- The six straight edges have at least four occupied antipodal pairs;
-- three occupied pairs would all be double ones, impossible at odd count 3.
theorem occupied_at_least_four (singles doubles : Nat)
    (h : singles + 2*doubles = 6) (hs : 1 ≤ singles) :
    4 ≤ singles + doubles := by omega

theorem parity_forces_single (evenSingles evenDoubles : Nat)
    (h : evenSingles + 2*evenDoubles = 3) : 1 ≤ evenSingles := by omega

theorem compressed_bounds (p g : Nat) (hp : 4 ≤ p) (hp' : p ≤ 6)
    (hg : 8 ≤ g) (hg' : g ≤ 9*p) : 12 ≤ p+g ∧ p+g ≤ 60 := by omega

-- A long red arc of m-1 positions contains at most one edge in each
-- antipodal pair. A singleton either fills the unique missing pair,
-- or creates one double-red and leaves one double-blue pair.
theorem same_color_pairs (m redPairs doubleRed doubleBlue : Nat)
    (h : redPairs + doubleRed + doubleBlue = m)
    (h' : redPairs + 2*doubleRed = m)
    (h'' : doubleRed ≤ 1) : doubleRed + doubleBlue ≤ 2 := by omega

theorem mixed_pair_exists (gap bad : Nat) (hg : 8 ≤ gap) (hb : bad ≤ 2) :
    0 < gap-bad := by omega

-- Stretch one crossing arrow by two new points in each large cycle.
theorem stretch_lengths (r b fR fB : Nat) (hr : fR ≤ r) (hb : fB ≤ b)
    (he : r-fR = b-fB) : (r+2)-fR = (b+2)-fB := by omega

theorem stretch_parity (n : Nat) : (n+2)%2 = n%2 := by omega

-- The color group remains nontrivial after deleting at most three fixed bases.
theorem remaining_full_bases (k d : Nat) (hk : 6 ≤ k) (hd : d ≤ 3) :
    2 ≤ k-1-d := by omega

#print axioms cap_bound
#print axioms cap_le
#print axioms cap_parity
#print axioms cap_changed
#print axioms occupied_at_least_four
#print axioms parity_forces_single
#print axioms compressed_bounds
#print axioms same_color_pairs
#print axioms mixed_pair_exists
#print axioms stretch_lengths
#print axioms stretch_parity
#print axioms remaining_full_bases
end DiagonalSparse108
