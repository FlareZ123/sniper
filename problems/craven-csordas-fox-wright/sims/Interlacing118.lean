import Std

namespace Interlacing118

-- The carry bound behind the two-slope gamma divisor interlacing.
theorem floor_carry (x y d : Nat) (hd : 0 < d) :
    x/d+y/d <= (x+y)/d ∧ (x+y)/d <= x/d+y/d+1 := by
  have hx := Nat.mod_add_div x d
  have hy := Nat.mod_add_div y d
  have hxy := Nat.mod_add_div (x+y) d
  have hxr := Nat.mod_lt x hd
  have hyr := Nat.mod_lt y hd
  have hxyr := Nat.mod_lt (x+y) hd
  constructor
  · apply Classical.byContradiction
    intro h
    have hl : (x+y)/d + 1 <= x/d + y/d := by omega
    have hm := Nat.mul_le_mul_left d hl
    simp only [Nat.mul_add, Nat.mul_one] at hm
    omega
  · apply Classical.byContradiction
    intro h
    have hl : x/d + y/d + 2 <= (x+y)/d := by omega
    have hm := Nat.mul_le_mul_left d hl
    simp only [Nat.mul_add] at hm
    omega

-- Every alternating sum of strictly decreasing positive lobe magnitudes
-- (listed from the last lobe backwards) is positive and at most its head.
def good : List Rat → Prop
  | [] => True
  | [a] => 0 < a
  | a :: b :: xs => b < a ∧ good (b::xs)

def alt : List Rat → Rat
  | [] => 0
  | a :: xs => a - alt xs

theorem alt_bounds (a : Rat) (xs : List Rat) (h : good (a::xs)) :
    0 < alt (a::xs) ∧ alt (a::xs) <= a := by
  induction xs generalizing a with
  | nil =>
    simp [good] at h
    simp [alt]
    grind
  | cons b ys ih =>
    change b < a ∧ good (b::ys) at h
    have hb := ih b h.2
    simp only [alt] at hb ⊢
    grind

-- If the weight is increasing between successive lobes, the unweighted
-- strict increase implies weighted strict increase from endpoint estimates.
theorem weighted_lobes (l1 l2 w m1 m2 : Rat)
    (hl : l1 < l2) (hw : 0 < w)
    (h1 : m1 <= w*l1) (h2 : w*l2 <= m2) : m1 < m2 := by
  have h := Rat.mul_lt_mul_of_pos_left hl hw
  grind

-- Finite interlacing products telescope after a cross-multiplication.
theorem ratio_factor_lower (a b s : Rat) (_ha : 0 < a) (hab : a < b) (hs : 0 <= s) :
    a*(b+s) <= b*(a+s) := by
  have h := Rat.mul_le_mul_of_nonneg_right (Rat.le_of_lt hab) hs
  grind

theorem ratio_factor_upper (a b c s : Rat) (_ha : 0 < a) (_hab : a < b)
    (hbc : b < c) (hs : 0 <= s) : b*(c+s) <= c*(b+s) := by
  have h := Rat.mul_le_mul_of_nonneg_right (Rat.le_of_lt hbc) hs
  grind

-- Positive coefficients preserve a common strict sign in the finite sum.
def weighted : List (Rat × Rat) → Rat
  | [] => 0
  | (c,v)::xs => c*v + weighted xs

theorem weighted_nonneg (xs : List (Rat × Rat))
    (h : ∀ p ∈ xs, 0 <= p.1 ∧ 0 <= p.2) : 0 <= weighted xs := by
  induction xs with
  | nil => simp [weighted]
  | cons p xs ih =>
    have hp := h p (by simp)
    have htail := ih (fun q hq => h q (by simp [hq]))
    have hmul := Rat.mul_nonneg hp.1 hp.2
    simp [weighted]
    grind

theorem weighted_strict (c v : Rat) (hc : 0 < c) (hv : 0 < v)
    (xs : List (Rat × Rat)) (h : ∀ p ∈ xs, 0 <= p.1 ∧ 0 <= p.2) :
    c*v <= weighted ((c,v)::xs) ∧ 0 < weighted ((c,v)::xs) := by
  have htail := weighted_nonneg xs h
  have hmul := Rat.mul_pos hc hv
  simp [weighted]
  grind

#print axioms floor_carry
#print axioms alt_bounds
#print axioms weighted_lobes
#print axioms ratio_factor_lower
#print axioms ratio_factor_upper
#print axioms weighted_nonneg
#print axioms weighted_strict

end Interlacing118
