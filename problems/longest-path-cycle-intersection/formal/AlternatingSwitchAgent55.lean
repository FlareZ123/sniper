/-- The six singles in the seven-site pattern form one alternating 6-cycle.
A switchable subset must have equal red and blue incidence at each site. -/
def bit (n : Nat) (i : Nat) : Bool := n.testBit i

def balanced (n : Nat) : Bool :=
  (bit n 0 == bit n 5) &&
  (bit n 0 == bit n 1) &&
  (bit n 1 == bit n 2) &&
  (bit n 2 == bit n 3) &&
  (bit n 3 == bit n 4) &&
  (bit n 4 == bit n 5)

def good (n : Nat) : Bool :=
  if balanced n then decide (n = 0 ∨ n = 63) else true

def allGood : Bool := (List.range 64).all good

/-- Among all 64 subsets of the six alternating edges, the only subsets
with balanced red/blue incidence at every site are the empty and full sets. -/
theorem balanced_switch_subset_is_empty_or_full (n : Nat) (hn : n < 64)
    (h : balanced n = true) : n = 0 ∨ n = 63 := by
  have ha : allGood = true := by decide
  have hg := (List.all_eq_true.mp ha) n (by simp [List.mem_range, hn])
  simp [good, h] at hg
  exact hg

#print axioms balanced_switch_subset_is_empty_or_full
