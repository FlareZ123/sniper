import Std

set_option maxHeartbeats 0

/-- Five bits always contain a monochromatic triple. -/
theorem five_bools_have_three_equal (a b c d e : Bool) :
    (a = b ∧ a = c) ∨ (a = b ∧ a = d) ∨ (a = b ∧ a = e) ∨
    (a = c ∧ a = d) ∨ (a = c ∧ a = e) ∨ (a = d ∧ a = e) ∨
    (b = c ∧ b = d) ∨ (b = c ∧ b = e) ∨ (b = d ∧ b = e) ∨
    (c = d ∧ c = e) := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> decide

theorem no_three_distinct_bools (a b c : Bool)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) : False := by
  cases a <;> cases b <;> cases c <;> simp_all

def x0 : Bool × Bool × Bool := (false, false, false)
def x1 : Bool × Bool × Bool := (false, false, true)
def x2 : Bool × Bool × Bool := (false, true, false)
def x3 : Bool × Bool × Bool := (false, true, true)
def x4 : Bool × Bool × Bool := (true, false, false)

/-- There is no injection from a three-bit binary space into a two-bit one.
    This is the final cardinality obstruction in the two-Fano-line argument. -/
theorem no_injective_b3_b2 (f : Bool × Bool × Bool → Bool × Bool) :
    ¬ Function.Injective f := by
  intro hf
  let y0 := f x0
  let y1 := f x1
  let y2 := f x2
  let y3 := f x3
  let y4 := f x4
  have h01 : y0 ≠ y1 := by
    intro h
    have hx : x0 = x1 := hf (by simpa [y0, y1] using h)
    cases hx
  have h02 : y0 ≠ y2 := by
    intro h
    have hx : x0 = x2 := hf (by simpa [y0, y2] using h)
    cases hx
  have h03 : y0 ≠ y3 := by
    intro h
    have hx : x0 = x3 := hf (by simpa [y0, y3] using h)
    cases hx
  have h04 : y0 ≠ y4 := by
    intro h
    have hx : x0 = x4 := hf (by simpa [y0, y4] using h)
    cases hx
  have h12 : y1 ≠ y2 := by
    intro h
    have hx : x1 = x2 := hf (by simpa [y1, y2] using h)
    cases hx
  have h13 : y1 ≠ y3 := by
    intro h
    have hx : x1 = x3 := hf (by simpa [y1, y3] using h)
    cases hx
  have h14 : y1 ≠ y4 := by
    intro h
    have hx : x1 = x4 := hf (by simpa [y1, y4] using h)
    cases hx
  have h23 : y2 ≠ y3 := by
    intro h
    have hx : x2 = x3 := hf (by simpa [y2, y3] using h)
    cases hx
  have h24 : y2 ≠ y4 := by
    intro h
    have hx : x2 = x4 := hf (by simpa [y2, y4] using h)
    cases hx
  have h34 : y3 ≠ y4 := by
    intro h
    have hx : x3 = x4 := hf (by simpa [y3, y4] using h)
    cases hx
  have hbits := five_bools_have_three_equal y0.1 y1.1 y2.1 y3.1 y4.1
  rcases hbits with h | h | h | h | h | h | h | h | h | h
  · exact no_three_distinct_bools y0.2 y1.2 y2.2
      (by intro e; exact h01 (Prod.ext h.1 e))
      (by intro e; exact h02 (Prod.ext h.2 e))
      (by intro e; exact h12 (Prod.ext (h.1.symm.trans h.2) e))
  · exact no_three_distinct_bools y0.2 y1.2 y3.2
      (by intro e; exact h01 (Prod.ext h.1 e))
      (by intro e; exact h03 (Prod.ext h.2 e))
      (by intro e; exact h13 (Prod.ext (h.1.symm.trans h.2) e))
  · exact no_three_distinct_bools y0.2 y1.2 y4.2
      (by intro e; exact h01 (Prod.ext h.1 e))
      (by intro e; exact h04 (Prod.ext h.2 e))
      (by intro e; exact h14 (Prod.ext (h.1.symm.trans h.2) e))
  · exact no_three_distinct_bools y0.2 y2.2 y3.2
      (by intro e; exact h02 (Prod.ext h.1 e))
      (by intro e; exact h03 (Prod.ext h.2 e))
      (by intro e; exact h23 (Prod.ext (h.1.symm.trans h.2) e))
  · exact no_three_distinct_bools y0.2 y2.2 y4.2
      (by intro e; exact h02 (Prod.ext h.1 e))
      (by intro e; exact h04 (Prod.ext h.2 e))
      (by intro e; exact h24 (Prod.ext (h.1.symm.trans h.2) e))
  · exact no_three_distinct_bools y0.2 y3.2 y4.2
      (by intro e; exact h03 (Prod.ext h.1 e))
      (by intro e; exact h04 (Prod.ext h.2 e))
      (by intro e; exact h34 (Prod.ext (h.1.symm.trans h.2) e))
  · exact no_three_distinct_bools y1.2 y2.2 y3.2
      (by intro e; exact h12 (Prod.ext h.1 e))
      (by intro e; exact h13 (Prod.ext h.2 e))
      (by intro e; exact h23 (Prod.ext (h.1.symm.trans h.2) e))
  · exact no_three_distinct_bools y1.2 y2.2 y4.2
      (by intro e; exact h12 (Prod.ext h.1 e))
      (by intro e; exact h14 (Prod.ext h.2 e))
      (by intro e; exact h24 (Prod.ext (h.1.symm.trans h.2) e))
  · exact no_three_distinct_bools y1.2 y3.2 y4.2
      (by intro e; exact h13 (Prod.ext h.1 e))
      (by intro e; exact h14 (Prod.ext h.2 e))
      (by intro e; exact h34 (Prod.ext (h.1.symm.trans h.2) e))
  · exact no_three_distinct_bools y2.2 y3.2 y4.2
      (by intro e; exact h23 (Prod.ext h.1 e))
      (by intro e; exact h24 (Prod.ext h.2 e))
      (by intro e; exact h34 (Prod.ext (h.1.symm.trans h.2) e))

#print axioms five_bools_have_three_equal
#print axioms no_injective_b3_b2
