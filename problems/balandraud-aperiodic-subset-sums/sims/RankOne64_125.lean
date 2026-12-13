import Lean

-- A boundary margin valid on the entire large-cardinality range.
theorem weak_margin_identity (s z : Int) (b : Int)
    (hb : 2*b = (s-3)*(s-2)+2+z) :
    4*(4*(s+1)*b*(b-1) - (s-2)*((2*b+1)*(2*b+1)+2*(s+1)*(2*b+1)+(s+1)*(s+1)-12*(s+1))) =
      12*z*z + 2*(8*s*s-64*s+108)*z + 4*(s-2)*(s*s*(s-21)+91*s-112) := by
  grind

-- Positivity of every term in the expanded margin.
theorem weak_margin_pos (s z : Int) (hs : 32 <= s) (hz : 0 <= z) :
    0 < 12*z*z + 2*(8*s*s-64*s+108)*z + 4*(s-2)*(s*s*(s-21)+91*s-112) := by
  have h1 : 0 <= 12*z*z := Int.mul_nonneg (Int.mul_nonneg (by decide) hz) hz
  have h2a : 0 <= 8*s*(s-8) := Int.mul_nonneg (Int.mul_nonneg (by decide) (by omega)) (by omega)
  have h2b : 0 <= 8*s*s-64*s+108 := by grind
  have h2 : 0 <= 2*(8*s*s-64*s+108)*z := Int.mul_nonneg (Int.mul_nonneg (by decide) h2b) hz
  have h3a : 0 <= s*s*(s-21) := Int.mul_nonneg (Int.mul_nonneg (by omega) (by omega)) (by omega)
  have h3b : 0 < s*s*(s-21)+91*s-112 := by omega
  have h3 : 0 < 4*(s-2)*(s*s*(s-21)+91*s-112) := Int.mul_pos (Int.mul_pos (by decide) (by omega)) h3b
  omega

theorem weak_margin (s b : Int) (hs : 32 <= s)
    (hb : (s-3)*(s-2)+2 <= 2*b) :
    (s-2)*((2*b+1)*(2*b+1)+2*(s+1)*(2*b+1)+(s+1)*(s+1)-12*(s+1)) < 4*(s+1)*b*(b-1) := by
  let z := 2*b-((s-3)*(s-2)+2)
  have hz : 0 <= z := by dsimp [z]; omega
  have h := weak_margin_identity s z b (by dsimp [z]; omega)
  have hp := weak_margin_pos s z hs hz
  omega

-- In the single-missing-point case, k=2*r+1 and e=r mod 2.
-- The cost D of the alternating capacities through shell r has
-- 2*D = (4*r+4)*r*(r+1)-2*r*e+r-e+2.
theorem parity_margin (r e b t D : Int)
    (hb : b = 2*r*r+r+1) (ht : t = (4*r+4)*r-e)
    (hD : 2*D = (4*r+4)*r*(r+1)-2*r*e+r-e+2) :
    b*(t-b+1) - 2*r*D = r-e := by
  grind

theorem parity_margin_pos (r e b t D : Int)
    (hr : 2 <= r) (he : e <= 1)
    (hb : b = 2*r*r+r+1) (ht : t = (4*r+4)*r-e)
    (hD : 2*D = (4*r+4)*r*(r+1)-2*r*e+r-e+2) :
    2*r*D < b*(t-b+1) := by
  have h := parity_margin r e b t D hb ht hD
  omega

#print axioms weak_margin
#print axioms parity_margin_pos
