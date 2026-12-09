import Lean

namespace Q6ResidueTwo9

-- Pairwise sums arise from antipodal triangle/ordinary alignment.
def compat (h a b : Nat) : Prop := h <= a+b+1 ∧ a+b <= h

theorem compatible_diff (h a b c : Nat)
    (ha : compat h a c) (hb : compat h b c) : a <= b+1 ∧ b <= a+1 := by
  unfold compat at *
  omega

-- Recenter at the nearest internal pre-defect triangle.  The two
-- inherited defect positions become 0 and a+b.
theorem recenter_before (h a b c : Nat)
    (hab : compat h a b) (h0 : compat h 0 c)
    (h1 : compat h (a+b) c) : h <= 2 := by
  unfold compat at *
  omega

-- Recenter at the nearest internal post-defect triangle.  The other
-- inherited defect position d satisfies d+a+b+1=2h.
theorem recenter_after (h a b c d : Nat)
    (hab : compat h a b) (hd : d+a+b+1=2*h)
    (h0 : compat h 0 c) (h1 : compat h d c) : h <= 2 := by
  unfold compat at *
  omega

theorem h2_before (a b c : Nat) (hab : compat 2 a b)
    (h0 : compat 2 0 c) (h1 : compat 2 (a+b) c) : a+b=1 := by
  unfold compat at *
  omega

theorem h2_after (a b c d : Nat) (hab : compat 2 a b)
    (hd : d+a+b+1=4) (h0 : compat 2 0 c) (h1 : compat 2 d c) : a+b=2 := by
  unfold compat at *
  omega

theorem h2_no_middle (a b : Nat) (hpre : a+b=1)
    (hpost : a+b=2) : False := by omega

theorem h2_no_extreme_triple (a b c : Nat)
    (ha : a=0 ∨ a=2) (hb : b=0 ∨ b=2) (hc : c=0 ∨ c=2)
    (hab : compat 2 a b) (hac : compat 2 a c) (hbc : compat 2 b c) : False := by
  unfold compat at *
  omega

theorem h1_at_most_one_late (a b c : Nat)
    (hab : compat 1 a b) (hac : compat 1 a c) (hbc : compat 1 b c) :
    (a=0 ∧ b=0 ∧ c=0) ∨ (a=1 ∧ b=0 ∧ c=0) ∨
    (a=0 ∧ b=1 ∧ c=0) ∨ (a=0 ∧ b=0 ∧ c=1) := by
  unfold compat at *
  omega

-- An O target at weight <9 from a T must be reached by one TO edge
-- followed by at most two OO edges; isolated first defect rules out two.
theorem short_TO (m k : Nat) (hm : m%2=1) (h : 3*m+2*k<9) :
    m=1 ∧ k<=2 := by omega

theorem defect_budget (old extra distinctOutside : Nat)
    (hOld : old=3) (hExtra : extra=1) (hBudget : old+extra+distinctOutside<=6) :
    distinctOutside<=2 := by omega

#print axioms compatible_diff
#print axioms recenter_before
#print axioms recenter_after
#print axioms h2_before
#print axioms h2_after
#print axioms h2_no_middle
#print axioms h2_no_extreme_triple
#print axioms h1_at_most_one_late
#print axioms short_TO
#print axioms defect_budget
end Q6ResidueTwo9
