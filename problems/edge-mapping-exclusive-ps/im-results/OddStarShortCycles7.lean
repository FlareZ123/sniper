import Std.Tactic
namespace OddStarShortCycles7
theorem residual_remainder (r j l : Nat)
    (hrj : r + j <= 2) (he : l + 5 = 8 - r + j)
    (hcy : l = 0 ∨ 5 <= l) : l = 5 ∧ j = 2 ∧ r = 0 := by omega
theorem cross_capacity (cross : Nat) (hl : 9 <= cross) (hu : cross <= 8) : False := by omega
theorem effective_bad_count (d m r : Nat) (hm : 2*m <= d)
    (he : d <= m+2) (hr : r+m <= d) : r <= 2 ∧ m <= 2 ∧ d <= 4 := by omega
theorem two_slot_exhaustion (u c d : Nat) (hu : 2 <= u) (hc : u <= c)
    (hd : c <= d) (h : d = 2) : u = 2 ∧ c = 2 := by omega
theorem seven_chords (z : Nat) (h : 7 <= 2*z) : 4 <= z := by omega
theorem eight_chords (a b : Nat) (ha : a <= 2) (hb : b <= 2)
    (hn : 1 <= a+b) : 7 <= 4 + 3*(a+b) - 2*a*b := by
  have ha' : a = 0 ∨ a = 1 ∨ a = 2 := by omega
  have hb' : b = 0 ∨ b = 1 ∨ b = 2 := by omega
  rcases ha' with rfl | rfl | rfl <;> rcases hb' with rfl | rfl | rfl <;> omega
theorem eight_witnesses (z u : Nat) (hz : 7 <= z) (hu : z <= 2*u) : 4 <= u := by omega
theorem bad_leaf_triple (p w a b c : Nat) (h : a+b+c = 3)
    (hp : a+b <= p) (hw : c <= w) : 3 <= p+w := by omega
end OddStarShortCycles7
#print axioms OddStarShortCycles7.residual_remainder
#print axioms OddStarShortCycles7.cross_capacity
#print axioms OddStarShortCycles7.effective_bad_count
#print axioms OddStarShortCycles7.two_slot_exhaustion
#print axioms OddStarShortCycles7.seven_chords
#print axioms OddStarShortCycles7.eight_chords
#print axioms OddStarShortCycles7.eight_witnesses
#print axioms OddStarShortCycles7.bad_leaf_triple
