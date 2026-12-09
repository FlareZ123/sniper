import Lean

/- Exact bounded coefficient obstruction for the cancellation decoder. -/
set_option maxHeartbeats 0
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false

theorem ternaryPair (x y x1 y1 : Int)
    (hx : -1 <= x) (hx1 : x <= 1) (hy : -1 <= y) (hy1 : y <= 1)
    (hx2 : -1 <= x1) (hx3 : x1 <= 1) (hy2 : -1 <= y1) (hy3 : y1 <= 1)
    (h : 3*x-y=3*x1-y1) : x=x1 ∧ y=y1 := by omega

theorem positiveLeafImpossible (l : Int) (a b : Nat -> Int)
    (ha : ∀ i, -1 <= a i ∧ a i <= 1)
    (hb : ∀ i, -1 <= b i ∧ b i <= 1)
    (hl : 1 <= l ∧ l <= 4)
    (e1 : 3 * a 0 - b 0 - 1 * l = 0)
    (e2 : 3 * a 1 - b 1 + 2 * a 0 + 3 * l = 0)
    (e3 : 3 * a 2 - b 2 + 2 * a 1 - 2 * a 0 = 0)
    (e4 : 3 * a 3 - b 3 + 2 * a 2 - 2 * a 1 - 3 * a 0 - 2 * l = 0)
    (e5 : 3 * a 4 - b 4 + 2 * a 3 - 2 * a 2 - 3 * a 1 - 1 * a 0 - 1 * l = 0)
    (e6 : 3 * a 5 - b 5 + 2 * a 4 - 2 * a 3 - 3 * a 2 - 1 * a 1 = 0)
    (e7 : 3 * a 6 - b 6 + 2 * a 5 - 2 * a 4 - 3 * a 3 - 1 * a 2 = 0)
    (e8 : 3 * a 7 - b 7 + 2 * a 6 - 2 * a 5 - 3 * a 4 - 1 * a 3 = 0)
    (e9 : 3 * a 8 - b 8 + 2 * a 7 - 2 * a 6 - 3 * a 5 - 1 * a 4 = 0)
    (e10 : 3 * a 9 - b 9 + 2 * a 8 - 2 * a 7 - 3 * a 6 - 1 * a 5 = 0)
    (e11 : 3 * a 10 - b 10 + 2 * a 9 - 2 * a 8 - 3 * a 7 - 1 * a 6 = 0)
    (e12 : 3 * a 11 - b 11 + 2 * a 10 - 2 * a 9 - 3 * a 8 - 1 * a 7 + 1 * b 0 + 1 * l = 0)
    (e13 : 3 * a 12 - b 12 + 2 * a 11 - 2 * a 10 - 3 * a 9 - 1 * a 8 + 3 * b 0 + 1 * b 1 + 2 * l = 0)
    (e14 : 3 * a 13 - b 13 + 2 * a 12 - 2 * a 11 - 3 * a 10 - 1 * a 9 + 2 * b 0 + 3 * b 1 + 1 * b 2 = 0)
    (e15 : 3 * a 14 - b 14 + 2 * a 13 - 2 * a 12 - 3 * a 11 - 1 * a 10 - 2 * b 0 + 2 * b 1 + 3 * b 2 + 1 * b 3 - 2 * l = 0)
    (e16 : 3 * a 15 - b 15 + 2 * a 14 - 2 * a 13 - 3 * a 12 - 1 * a 11 + 1 * a 0 - 3 * b 0 - 2 * b 1 + 2 * b 2 + 3 * b 3 + 1 * b 4 = 0)
    (e17 : 3 * a 16 - b 16 + 2 * a 15 - 2 * a 14 - 3 * a 13 - 1 * a 12 + 1 * a 1 - 3 * b 1 - 2 * b 2 + 2 * b 3 + 3 * b 4 + 1 * b 5 = 0)
    (e18 : 3 * a 17 - b 17 + 2 * a 16 - 2 * a 15 - 3 * a 14 - 1 * a 13 + 1 * a 2 - 3 * b 2 - 2 * b 3 + 2 * b 4 + 3 * b 5 + 1 * b 6 = 0)
    : False := by
  have first : l = 1 ∧ a 0 = 0 ∧ b 0 = -1 := by
    have ha0 := ha 0
    have hb0 := hb 0
    have ha1 := ha 1
    have hb1 := hb 1
    clear ha hb e3 e4 e5 e6 e7 e8 e9 e10 e11 e12 e13 e14 e15 e16 e17 e18
    have casesA : a 0 = -1 ∨ a 0 = 0 ∨ a 0 = 1 := by omega
    rcases casesA with h | h | h <;> omega
  obtain ⟨h_l, h_a0, h_b0⟩ := first
  have next : a 1 = -1 ∧ b 1 = 0 := by
    have boundA := ha 1
    have boundB := hb 1
    simp only [h_l, h_a0, h_b0] at e2
    clear ha hb hl e1 e3 e4 e5 e6 e7 e8 e9 e10 e11 e12 e13 e14 e15 e16 e17 e18 h_l h_a0 h_b0
    omega
  obtain ⟨h_a1, h_b1⟩ := next
  have next : a 2 = 1 ∧ b 2 = 1 := by
    have boundA := ha 2
    have boundB := hb 2
    simp only [h_l, h_a0, h_a1, h_b0, h_b1] at e3
    clear ha hb hl e1 e2 e4 e5 e6 e7 e8 e9 e10 e11 e12 e13 e14 e15 e16 e17 e18 h_l h_a0 h_a1 h_b0 h_b1
    omega
  obtain ⟨h_a2, h_b2⟩ := next
  have next : a 3 = -1 ∧ b 3 = -1 := by
    have boundA := ha 3
    have boundB := hb 3
    simp only [h_l, h_a0, h_a1, h_a2, h_b0, h_b1, h_b2] at e4
    clear ha hb hl e1 e2 e3 e5 e6 e7 e8 e9 e10 e11 e12 e13 e14 e15 e16 e17 e18 h_l h_a0 h_a1 h_a2 h_b0 h_b1 h_b2
    omega
  obtain ⟨h_a3, h_b3⟩ := next
  have next : a 4 = 1 ∧ b 4 = 1 := by
    have boundA := ha 4
    have boundB := hb 4
    simp only [h_l, h_a0, h_a1, h_a2, h_a3, h_b0, h_b1, h_b2, h_b3] at e5
    clear ha hb hl e1 e2 e3 e4 e6 e7 e8 e9 e10 e11 e12 e13 e14 e15 e16 e17 e18 h_l h_a0 h_a1 h_a2 h_a3 h_b0 h_b1 h_b2 h_b3
    omega
  obtain ⟨h_a4, h_b4⟩ := next
  have next : a 5 = -1 ∧ b 5 = -1 := by
    have boundA := ha 5
    have boundB := hb 5
    simp only [h_l, h_a0, h_a1, h_a2, h_a3, h_a4, h_b0, h_b1, h_b2, h_b3, h_b4] at e6
    clear ha hb hl e1 e2 e3 e4 e5 e7 e8 e9 e10 e11 e12 e13 e14 e15 e16 e17 e18 h_l h_a0 h_a1 h_a2 h_a3 h_a4 h_b0 h_b1 h_b2 h_b3 h_b4
    omega
  obtain ⟨h_a5, h_b5⟩ := next
  have next : a 6 = 1 ∧ b 6 = 1 := by
    have boundA := ha 6
    have boundB := hb 6
    simp only [h_l, h_a0, h_a1, h_a2, h_a3, h_a4, h_a5, h_b0, h_b1, h_b2, h_b3, h_b4, h_b5] at e7
    clear ha hb hl e1 e2 e3 e4 e5 e6 e8 e9 e10 e11 e12 e13 e14 e15 e16 e17 e18 h_l h_a0 h_a1 h_a2 h_a3 h_a4 h_a5 h_b0 h_b1 h_b2 h_b3 h_b4 h_b5
    omega
  obtain ⟨h_a6, h_b6⟩ := next
  have next : a 7 = -1 ∧ b 7 = -1 := by
    have boundA := ha 7
    have boundB := hb 7
    simp only [h_l, h_a0, h_a1, h_a2, h_a3, h_a4, h_a5, h_a6, h_b0, h_b1, h_b2, h_b3, h_b4, h_b5, h_b6] at e8
    clear ha hb hl e1 e2 e3 e4 e5 e6 e7 e9 e10 e11 e12 e13 e14 e15 e16 e17 e18 h_l h_a0 h_a1 h_a2 h_a3 h_a4 h_a5 h_a6 h_b0 h_b1 h_b2 h_b3 h_b4 h_b5 h_b6
    omega
  obtain ⟨h_a7, h_b7⟩ := next
  have next : a 8 = 1 ∧ b 8 = 1 := by
    have boundA := ha 8
    have boundB := hb 8
    simp only [h_l, h_a0, h_a1, h_a2, h_a3, h_a4, h_a5, h_a6, h_a7, h_b0, h_b1, h_b2, h_b3, h_b4, h_b5, h_b6, h_b7] at e9
    clear ha hb hl e1 e2 e3 e4 e5 e6 e7 e8 e10 e11 e12 e13 e14 e15 e16 e17 e18 h_l h_a0 h_a1 h_a2 h_a3 h_a4 h_a5 h_a6 h_a7 h_b0 h_b1 h_b2 h_b3 h_b4 h_b5 h_b6 h_b7
    omega
  obtain ⟨h_a8, h_b8⟩ := next
  have next : a 9 = -1 ∧ b 9 = -1 := by
    have boundA := ha 9
    have boundB := hb 9
    simp only [h_l, h_a0, h_a1, h_a2, h_a3, h_a4, h_a5, h_a6, h_a7, h_a8, h_b0, h_b1, h_b2, h_b3, h_b4, h_b5, h_b6, h_b7, h_b8] at e10
    clear ha hb hl e1 e2 e3 e4 e5 e6 e7 e8 e9 e11 e12 e13 e14 e15 e16 e17 e18 h_l h_a0 h_a1 h_a2 h_a3 h_a4 h_a5 h_a6 h_a7 h_a8 h_b0 h_b1 h_b2 h_b3 h_b4 h_b5 h_b6 h_b7 h_b8
    omega
  obtain ⟨h_a9, h_b9⟩ := next
  have next : a 10 = 1 ∧ b 10 = 1 := by
    have boundA := ha 10
    have boundB := hb 10
    simp only [h_l, h_a0, h_a1, h_a2, h_a3, h_a4, h_a5, h_a6, h_a7, h_a8, h_a9, h_b0, h_b1, h_b2, h_b3, h_b4, h_b5, h_b6, h_b7, h_b8, h_b9] at e11
    clear ha hb hl e1 e2 e3 e4 e5 e6 e7 e8 e9 e10 e12 e13 e14 e15 e16 e17 e18 h_l h_a0 h_a1 h_a2 h_a3 h_a4 h_a5 h_a6 h_a7 h_a8 h_a9 h_b0 h_b1 h_b2 h_b3 h_b4 h_b5 h_b6 h_b7 h_b8 h_b9
    omega
  obtain ⟨h_a10, h_b10⟩ := next
  have next : a 11 = -1 ∧ b 11 = -1 := by
    have boundA := ha 11
    have boundB := hb 11
    simp only [h_l, h_a0, h_a1, h_a2, h_a3, h_a4, h_a5, h_a6, h_a7, h_a8, h_a9, h_a10, h_b0, h_b1, h_b2, h_b3, h_b4, h_b5, h_b6, h_b7, h_b8, h_b9, h_b10] at e12
    clear ha hb hl e1 e2 e3 e4 e5 e6 e7 e8 e9 e10 e11 e13 e14 e15 e16 e17 e18 h_l h_a0 h_a1 h_a2 h_a3 h_a4 h_a5 h_a6 h_a7 h_a8 h_a9 h_a10 h_b0 h_b1 h_b2 h_b3 h_b4 h_b5 h_b6 h_b7 h_b8 h_b9 h_b10
    omega
  obtain ⟨h_a11, h_b11⟩ := next
  have next : a 12 = 1 ∧ b 12 = 0 := by
    have boundA := ha 12
    have boundB := hb 12
    simp only [h_l, h_a0, h_a1, h_a2, h_a3, h_a4, h_a5, h_a6, h_a7, h_a8, h_a9, h_a10, h_a11, h_b0, h_b1, h_b2, h_b3, h_b4, h_b5, h_b6, h_b7, h_b8, h_b9, h_b10, h_b11] at e13
    clear ha hb hl e1 e2 e3 e4 e5 e6 e7 e8 e9 e10 e11 e12 e14 e15 e16 e17 e18 h_l h_a0 h_a1 h_a2 h_a3 h_a4 h_a5 h_a6 h_a7 h_a8 h_a9 h_a10 h_a11 h_b0 h_b1 h_b2 h_b3 h_b4 h_b5 h_b6 h_b7 h_b8 h_b9 h_b10 h_b11
    omega
  obtain ⟨h_a12, h_b12⟩ := next
  have next : a 13 = 0 ∧ b 13 = 1 := by
    have boundA := ha 13
    have boundB := hb 13
    simp only [h_l, h_a0, h_a1, h_a2, h_a3, h_a4, h_a5, h_a6, h_a7, h_a8, h_a9, h_a10, h_a11, h_a12, h_b0, h_b1, h_b2, h_b3, h_b4, h_b5, h_b6, h_b7, h_b8, h_b9, h_b10, h_b11, h_b12] at e14
    clear ha hb hl e1 e2 e3 e4 e5 e6 e7 e8 e9 e10 e11 e12 e13 e15 e16 e17 e18 h_l h_a0 h_a1 h_a2 h_a3 h_a4 h_a5 h_a6 h_a7 h_a8 h_a9 h_a10 h_a11 h_a12 h_b0 h_b1 h_b2 h_b3 h_b4 h_b5 h_b6 h_b7 h_b8 h_b9 h_b10 h_b11 h_b12
    omega
  obtain ⟨h_a13, h_b13⟩ := next
  have next : a 14 = -1 ∧ b 14 = -1 := by
    have boundA := ha 14
    have boundB := hb 14
    simp only [h_l, h_a0, h_a1, h_a2, h_a3, h_a4, h_a5, h_a6, h_a7, h_a8, h_a9, h_a10, h_a11, h_a12, h_a13, h_b0, h_b1, h_b2, h_b3, h_b4, h_b5, h_b6, h_b7, h_b8, h_b9, h_b10, h_b11, h_b12, h_b13] at e15
    clear ha hb hl e1 e2 e3 e4 e5 e6 e7 e8 e9 e10 e11 e12 e13 e14 e16 e17 e18 h_l h_a0 h_a1 h_a2 h_a3 h_a4 h_a5 h_a6 h_a7 h_a8 h_a9 h_a10 h_a11 h_a12 h_a13 h_b0 h_b1 h_b2 h_b3 h_b4 h_b5 h_b6 h_b7 h_b8 h_b9 h_b10 h_b11 h_b12 h_b13
    omega
  obtain ⟨h_a14, h_b14⟩ := next
  have next : a 15 = 0 ∧ b 15 = -1 := by
    have boundA := ha 15
    have boundB := hb 15
    simp only [h_l, h_a0, h_a1, h_a2, h_a3, h_a4, h_a5, h_a6, h_a7, h_a8, h_a9, h_a10, h_a11, h_a12, h_a13, h_a14, h_b0, h_b1, h_b2, h_b3, h_b4, h_b5, h_b6, h_b7, h_b8, h_b9, h_b10, h_b11, h_b12, h_b13, h_b14] at e16
    clear ha hb hl e1 e2 e3 e4 e5 e6 e7 e8 e9 e10 e11 e12 e13 e14 e15 e17 e18 h_l h_a0 h_a1 h_a2 h_a3 h_a4 h_a5 h_a6 h_a7 h_a8 h_a9 h_a10 h_a11 h_a12 h_a13 h_a14 h_b0 h_b1 h_b2 h_b3 h_b4 h_b5 h_b6 h_b7 h_b8 h_b9 h_b10 h_b11 h_b12 h_b13 h_b14
    omega
  obtain ⟨h_a15, h_b15⟩ := next
  have next : a 16 = 1 ∧ b 16 = 1 := by
    have boundA := ha 16
    have boundB := hb 16
    simp only [h_l, h_a0, h_a1, h_a2, h_a3, h_a4, h_a5, h_a6, h_a7, h_a8, h_a9, h_a10, h_a11, h_a12, h_a13, h_a14, h_a15, h_b0, h_b1, h_b2, h_b3, h_b4, h_b5, h_b6, h_b7, h_b8, h_b9, h_b10, h_b11, h_b12, h_b13, h_b14, h_b15] at e17
    clear ha hb hl e1 e2 e3 e4 e5 e6 e7 e8 e9 e10 e11 e12 e13 e14 e15 e16 e18 h_l h_a0 h_a1 h_a2 h_a3 h_a4 h_a5 h_a6 h_a7 h_a8 h_a9 h_a10 h_a11 h_a12 h_a13 h_a14 h_a15 h_b0 h_b1 h_b2 h_b3 h_b4 h_b5 h_b6 h_b7 h_b8 h_b9 h_b10 h_b11 h_b12 h_b13 h_b14 h_b15
    omega
  obtain ⟨h_a16, h_b16⟩ := next
  have boundA := ha 17
  have boundB := hb 17
  simp only [h_l, h_a0, h_a1, h_a2, h_a3, h_a4, h_a5, h_a6, h_a7, h_a8, h_a9, h_a10, h_a11, h_a12, h_a13, h_a14, h_a15, h_a16, h_b0, h_b1, h_b2, h_b3, h_b4, h_b5, h_b6, h_b7, h_b8, h_b9, h_b10, h_b11, h_b12, h_b13, h_b14, h_b15, h_b16] at e18
  clear ha hb hl e1 e2 e3 e4 e5 e6 e7 e8 e9 e10 e11 e12 e13 e14 e15 e16 e17 h_l h_a0 h_a1 h_a2 h_a3 h_a4 h_a5 h_a6 h_a7 h_a8 h_a9 h_a10 h_a11 h_a12 h_a13 h_a14 h_a15 h_a16 h_b0 h_b1 h_b2 h_b3 h_b4 h_b5 h_b6 h_b7 h_b8 h_b9 h_b10 h_b11 h_b12 h_b13 h_b14 h_b15 h_b16
  omega

#print axioms ternaryPair
#print axioms positiveLeafImpossible
