import Std

namespace FoxMiddle5

-- The rational endpoint majorant. Each closed cell has width 1/20.
def lo (i : Nat) : Rat := 2 + (i : Rat) / 20
def hi (i : Nat) : Rat := 2 + ((i+1 : Nat) : Rat) / 20
def t (i : Nat) : Rat := (157/50 : Rat) * (lo i - 2) / (2 * lo i)
def pl (i : Nat) : Rat := (157/50 : Rat) * (1 - 1/(2*lo i)) * (t i + (t i)^3/3)
def fact (n : Nat) : Nat := (List.range n).foldl (fun x j => x*(j+1)) 1
def exp8 (x : Rat) : Rat := (List.range 9).foldl (fun a n => a + x^n/(fact n : Rat)) 0
def ml (i : Nat) : Rat := (3 : Rat)/(hi i) * exp8 (pl i)
def budgetSq (i : Nat) : Rat := (13*hi i+6)/12

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cells : ∀ i : Fin 20, 0 < ml i.val ∧ budgetSq i.val * (ml i.val + 1/8)^2 < 4 * (ml i.val)^2 := by decide +kernel

theorem cutConstants :
  (2/5 : Rat) < (19/30)^2 ∧
  (3/2 : Rat)*(1-19/30) > 2/3-1/8 ∧
  (4/5 : Rat) < (9/10)^2 ∧
  (3/2 : Rat)*(1-9/10) > 1/4-1/8 ∧
  (8/9 : Rat) < (17/18)^2 ∧
  (3/2 : Rat)*(1-17/18) > 1/6-1/8 := by decide +kernel

theorem exponentialCutConstants :
  (1 + 9/10 + (9/10)^2/2 + (9/10)^3/6 : Rat) > 12/5 ∧
  (9/10 : Rat)^2 < 9/10 ∧
  (5/12 : Rat)/(3*(9/10)) + 11/126 < 1/4 ∧
  (1 + 9/5 + (9/5)^2/2 + (9/5)^3/6 + (9/5)^4/24 : Rat) > 11/2 ∧
  (13/10 : Rat)^2 < 9/5 ∧
  (2/11 : Rat)/(3*(13/10)) + 11/126 < 1/6 ∧
  (1+2+2^2/2+2^3/6+2^4/24+2^5/120 : Rat) > 7 ∧
  (7/5 : Rat)^2 < 2 ∧
  (1/7 : Rat)/(3*(7/5)) + 11/126 < 1/8 := by decide +kernel

theorem highSumMargin : ((39/46 : Rat)^2*(13/3)) < (24/13)^2 := by decide +kernel

-- Precisely: the two low-sum corner bounds differ by (3-k)/24.
-- Verify the rational coefficient identity by kernel reduction.
theorem lowSumComparison (k : Rat) : (13*k+6)/12 - (9*k+3)/8 = (3-k)/24 := by
  -- Rat normal form via grind is not needed for the finite certificate; use ring normalization.
  grind

-- A two- or three-fold Gauss lift closes the rest of the mixed strip
-- at gaps at least 19/13. The small-slope premise 1/5 is exact.
theorem liftTwo (b d : Rat) (h1 : 3/13 <= b) (h2 : b <= 6/13)
    (hd : 19/13 <= d) : 6/13 <= 2*b ∧ 1 <= d-b := by grind

theorem liftThree (b d : Rat) (h1 : 1/5 <= b) (h2 : b <= 3/13)
    (hd : 19/13 <= d) : 6/13 <= 3*b ∧ 1 <= d-2*b := by grind

#print axioms liftTwo
#print axioms liftThree
#print axioms cells
#print axioms cutConstants
#print axioms exponentialCutConstants
#print axioms highSumMargin
#print axioms lowSumComparison

end FoxMiddle5
