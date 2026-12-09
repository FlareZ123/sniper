import Std

namespace DesaiNearRAgent50

-- The elementary constants used in the exponential subset budget.
theorem baseMargins : (512 : Nat)*2^32*100 < 3^32 ∧
    (128 : Nat)*32^2*2^32 < 3^32 := by decide

theorem exponentialL (L : Nat) (hL : 32 ≤ L) :
    128 * L^2 * 2^L < 3^L := by
  obtain ⟨d,hd⟩ := Nat.exists_eq_add_of_le hL
  rw [hd]
  clear hd hL L
  induction d with
  | zero => decide
  | succ d ih =>
    have h : 32 ≤ 32+d := by omega
    have h1 : 2*(32+d+1)^2 ≤ 3*(32+d)^2 := by
      have hh : 0 ≤ d*d := Nat.zero_le _
      simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul]
      grind
    have hp : (32+(d+1)) = (32+d)+1 := by omega
    rw [hp, Nat.pow_succ, Nat.pow_succ]
    have h2 := Nat.mul_le_mul_right (128*2^(32+d)) h1
    have h3 := Nat.mul_lt_mul_of_pos_left ih (by decide : 0 < (3:Nat))
    grind

-- Cleared estimates for the first two adjacent-ratio corrections.
theorem adjacentMargins (l t : Rat) (hl : 32 ≤ l) (ht : 3*l ≤ t) :
    7*(l+1)*(l+2) < (t-1)*(t-2) ∧
    7*(l+2)*(l+3) < (t-2)*(t-3) ∧
    8*(l+2) < 3*(t-2) ∧
    8*(t+l) < 11*(t-1) := by
  have h0 : 0 ≤ l-32 := by grind
  have h1 : 0 ≤ t-3*l := by grind
  have h2 : 0 ≤ (l-32)*(l-32) := Rat.mul_nonneg h0 h0
  have h3 : 0 ≤ (t-3*l)*(t-3*l) := Rat.mul_nonneg h1 h1
  have h4 : 0 ≤ (l-32)*(t-3*l) := Rat.mul_nonneg h0 h1
  grind

theorem alphaDefect (l d a u : Rat) (hl : 32 ≤ l) (hd : 0 ≤ d)
    (ha : a ≤ 1/7) (hu : u ≤ (11/8)*(l+1)+l/400)
    (h : d*(1-a) ≤ u) : d < (13/8)*(l+1) := by
  have hm := Rat.mul_le_mul_of_nonneg_right ha hd
  grind

theorem betaDefect (l e a u : Rat) (hl : 32 ≤ l) (he : 0 ≤ e)
    (ha : a ≤ 1/7) (hu : u ≤ l+1+(3/8)*(l+3)+l/100)
    (h : e*(1-a) ≤ u) : e < (13/8)*(l+2) := by
  have hm := Rat.mul_le_mul_of_nonneg_right ha he
  grind

-- Numerator of 2 minus the high-R upper bound, after clearing denominators.
theorem pureCutoffNumerator (l : Rat) (hl : 32 ≤ l) :
    0 < 3*l^4+6*l^3-142*l^2+36*l-8 := by
  have h : 0 ≤ l-32 := by grind
  have h2 : 0 ≤ (l-32)^2 := by
    rw [Rat.pow_succ, Rat.pow_one]; exact Rat.mul_nonneg h h
  have h3 : 0 ≤ (l-32)^3 := by
    rw [Rat.pow_succ]; exact Rat.mul_nonneg h2 h
  have h4 : 0 ≤ (l-32)^4 := by
    rw [Rat.pow_succ]; exact Rat.mul_nonneg h3 h
  grind

theorem equalCountExcess (l r s d e : Rat) (hl : 32 ≤ l)
    (hr : r < l/2+4) (hs : s < l/2+4)
    (hd : d < (13/8)*(l+1)) (he : e < (13/8)*(l+2)-l) :
    r-2+d-l < 2*l ∧ 2*(s-1)+e < 2*l := by grind

theorem adjacentBase (r l e t : Rat) (hr : 4 ≤ r) (hl : 32 ≤ l)
    (he : 2 ≤ e) (ht : t=(r-1)*(l+2)+e)
    (g1 g2 : Rat) (hg1 : g1*t ≤ l+1) (hg2 : (r-1)*g2 ≤ g1) :
    (r-1+e) ≤ (1-(r-2)*g1-(r-1)*g2)*t := by
  have ht0 : 0 ≤ t := by
    have h := Rat.mul_nonneg (show 0 ≤ r-1 by grind) (show 0 ≤ l+2 by grind)
    grind
  have h1 := Rat.mul_le_mul_of_nonneg_right hg2 ht0
  have h2 := Rat.mul_le_mul_of_nonneg_left hg1 (show 0 ≤ r-1 by grind)
  grind

end DesaiNearRAgent50

#print axioms DesaiNearRAgent50.baseMargins
#print axioms DesaiNearRAgent50.exponentialL
#print axioms DesaiNearRAgent50.adjacentMargins
#print axioms DesaiNearRAgent50.alphaDefect
#print axioms DesaiNearRAgent50.betaDefect
#print axioms DesaiNearRAgent50.pureCutoffNumerator
#print axioms DesaiNearRAgent50.equalCountExcess
#print axioms DesaiNearRAgent50.adjacentBase
