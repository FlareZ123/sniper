import Lean

/-- At most seven positive excess units; the rich slice count is between one and seven. -/
theorem residueOneRichRange (b : Nat) (hb : 1 <= b) (h : b <= 7) :
    b = 1 ∨ b = 2 ∨ b = 3 ∨ b = 4 ∨ b = 5 ∨ b = 6 ∨ b = 7 := by omega

/-- The dirty light slice has variance 132, not divisible by ten. -/
theorem dirtyVarianceNotTen (a : Nat) : 10*a ≠ 132 := by omega

/-- Exact signed second moments for a unit slice. -/
theorem unitVariance (dirty : Nat) (h : dirty <= 1) :
    11 * (11 - 1) + 22 * dirty = 110 ∨
    11 * (11 - 1) + 22 * dirty = 132 := by omega

/-- A heavy slice has variance at most 220. -/
theorem heavyVariance (dirty : Nat) (h : dirty <= 1) :
    11 * 2 * (11 - 2) + 22 * dirty <= 220 := by omega

/-- Residue one exclusion implies weights at most six and a small e=7 budget. -/
theorem dualWeightBound (e W D S : Nat)
    (hW : W = 96 + 11*e) (hD : D + 11*S + 33*e = 616) (h : 2*W <= D) :
    e <= 7 := by omega

theorem excessSevenBudget (W D S E : Nat)
    (hW : W = 96 + 11*7) (hD : D + 11*S + 33*7 = 616) (hE : D = 2*W + E) :
    E + 11*S = 39 := by omega

/-- A zero normal exists in the e=7 histogram. -/
theorem excessSevenZeroNormal (h0 h1 h2 h3 h4 h5 h6 s : Nat)
    (hN : h0+h1+h2+h3+h4+h5+h6 = 133)
    (hW : h1+2*h2+3*h3+4*h4+5*h5+6*h6 = 173)
    (hE : 5*h1+8*h2+9*h3+8*h4+5*h5+22*s = 39) : 0 < h0 := by omega

/-- The multiplier-two pencil inequalities exclude the entire excess-seven histogram. -/
theorem excessSevenImpossible (h1 h2 h3 h4 h5 h6 s Z : Nat)
    (hW : h1+2*h2+3*h3+4*h4+5*h5+6*h6 = 173)
    (hE : 5*h1+8*h2+9*h3+8*h4+5*h5+22*s = 39)
    (hZ : Z = 2*h1+4*h2+6*h3+8*h4+10*h5+h6)
    (hz : 60 <= Z) (h3 : h3 = 0 ∨ 126 <= Z)
    (H4 : h4 = 0 ∨ 104 <= Z) (H5 : h5 = 0 ∨ 82 <= Z) : False := by
  have hlo : 23 <= h6 := by omega
  have hhi : h6 <= 28 := by omega
  have hc : h6 = 23 ∨ h6 = 24 ∨ h6 = 25 ∨ h6 = 26 ∨ h6 = 27 ∨ h6 = 28 := by omega
  have hs : s = 0 ∨ s = 1 := by omega
  rcases hc with h | h | h | h | h | h <;> rcases hs with hs | hs <;> omega

/-- Zero direction lower bound when e<=6. -/
theorem zeroDirections (e T n : Nat) (he : e <= 6) (hT : T = 8+12*e)
    (hn : n <= T) (h6 : e = 6 → 30 <= 5*(T-n)) : 59 <= 133 - n := by
  by_cases h : e = 6
  · have := h6 h; omega
  · omega

#print axioms residueOneRichRange
#print axioms dirtyVarianceNotTen
#print axioms unitVariance
#print axioms heavyVariance
#print axioms dualWeightBound
#print axioms excessSevenBudget
#print axioms excessSevenZeroNormal
#print axioms excessSevenImpossible
#print axioms zeroDirections
