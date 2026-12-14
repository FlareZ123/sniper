import Std

/-!
Exact arithmetic core for the high-effective-order part of a prime block.
If a nonzero gap in an interval of width W is divisible by h>W/2,
then the gap is exactly h. Consequently a fixed target has at most one
source at that gap in the interval.
-/

def primeDist (x y : Nat) : Nat := if x <= y then y - x else x - y

theorem primeDist_le_span {a b x y : Nat}
    (hax : a <= x) (hxb : x <= b) (hay : a <= y) (hyb : y <= b) :
    primeDist x y <= b - a := by
  unfold primeDist
  split <;> omega

theorem large_divisor_forces_exact_gap {a b x y h : Nat}
    (hax : a <= x) (hxb : x <= b) (hay : a <= y) (hyb : y <= b)
    (hne : x ≠ y) (hlarge : b - a < 2 * h)
    (hdvd : h ∣ primeDist x y) :
    primeDist x y = h := by
  have hbound := primeDist_le_span hax hxb hay hyb
  have hgap : 0 < primeDist x y := by
    unfold primeDist
    split <;> omega
  obtain ⟨k, hk⟩ := hdvd
  have hkpos : 0 < k := by
    rcases Nat.eq_zero_or_pos k with hk0 | hkpos
    · subst k
      simp at hk
      omega
    · exact hkpos
  have hklt : k < 2 := by
    by_cases hk2 : 2 <= k
    · have hmul : h * 2 <= h * k := Nat.mul_le_mul_left h hk2
      rw [hk] at hbound
      omega
    · omega
  have hkone : k = 1 := by omega
  rw [hk, hkone]
  simp

theorem unique_source_for_large_gap {a b y x1 x2 h : Nat}
    (hay : a <= y) (hyb : y <= b)
    (ha1 : a <= x1) (h1b : x1 <= b)
    (ha2 : a <= x2) (h2b : x2 <= b)
    (hne1 : x1 ≠ y) (hne2 : x2 ≠ y)
    (hlarge : b - a < 2 * h)
    (hdvd1 : h ∣ primeDist x1 y) (hdvd2 : h ∣ primeDist x2 y) :
    x1 = x2 := by
  have heq1 := large_divisor_forces_exact_gap ha1 h1b hay hyb hne1 hlarge hdvd1
  have heq2 := large_divisor_forces_exact_gap ha2 h2b hay hyb hne2 hlarge hdvd2
  by_cases h1 : x1 <= y <;> by_cases h2 : x2 <= y <;>
    simp [primeDist, h1, h2] at heq1 heq2 <;> omega

#print axioms large_divisor_forces_exact_gap
#print axioms unique_source_for_large_gap
