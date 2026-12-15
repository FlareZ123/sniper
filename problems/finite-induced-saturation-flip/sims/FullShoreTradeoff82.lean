import Std

/-! Finite arithmetic used by the full-shore triangle tradeoff. This does
not formalize the graph argument or the regularity lemma. -/
namespace FullShoreTradeoff82

-- I_high >= b*n/6, q+1 >= b/(12*s^2), and each triangle is counted
-- at most six times in the sum of oriented common-neighbor counts.
theorem triangle_count (b n s q i t : Nat)
    (hi : b*n <= 6*i) (hq : b <= 12*s*s*(q+1))
    (ht : i*(q+1) <= 6*t) : b*b*n <= 432*s*s*t := by
  calc
    b*b*n = (b*n)*b := by grind
    _ <= (6*i)*(12*s*s*(q+1)) := Nat.mul_le_mul hi hq
    _ = 72*s*s*(i*(q+1)) := by grind
    _ <= 72*s*s*(6*t) := Nat.mul_le_mul_left _ ht
    _ = 432*s*s*t := by grind

-- Each high-score incidence is either low-codegree or high-codegree.
theorem high_incidence (b n i lo hi : Nat)
    (h : b*n <= 3*i) (hl : 6*lo <= b*n) (hd : i <= lo+hi) :
    b*n <= 6*hi := by omega

-- The greedy bound caps each low-codegree neighborhood by s^2*(q+1).
theorem low_incidence (b n s q lo : Nat)
    (hb : 12*s*s <= b) (hq : 12*s*s*q <= b)
    (hl : lo <= n*(s*s)*(q+1)) : 6*lo <= b*n := by
  have hsum : 12*s*s*(q+1) <= 2*b := by
    calc
      12*s*s*(q+1) = 12*s*s*q + 12*s*s := by grind
      _ <= 2*b := by omega
  have hm := Nat.mul_le_mul_left n hsum
  have hm' := Nat.mul_le_mul_left 6 hl
  have h1 : n*(12*s*s*(q+1)) = 2*(6*(n*(s*s)*(q+1))) := by grind
  have h2 : n*(2*b) = 2*(b*n) := by grind
  rw [h1, h2] at hm
  omega

#print axioms triangle_count
#print axioms high_incidence
#print axioms low_incidence
end FullShoreTradeoff82
