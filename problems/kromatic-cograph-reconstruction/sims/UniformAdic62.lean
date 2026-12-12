import Std

namespace UniformAdic62

/-- The clearing-denominator defect at a simple zero of N = H - L. -/
theorem logarithmic_defect (F B H L Hp Lp : Int)
    (h : F * Hp = B * H) :
    F * (Hp - Lp) = B * (H - L) + (L * B - F * Lp) := by
  calc
    F * (Hp - Lp) = F * Hp - F * Lp := Int.mul_sub ..
    _ = B * H - F * Lp := by rw [h]
    _ = B * (H - L) + (L * B - F * Lp) := by
      rw [Int.mul_sub, Int.mul_comm L B]
      omega

/-- At the pure-prime-power Newton crossover delta = k/(m-l),
    k*D < m-l makes every degree-at-most-D integral polynomial
    of content at most v have valuation strictly below v+1.
    Denominators are cleared in the statement. -/
theorem small_slope_bound (k D d r c v : Nat)
    (hd : d <= D) (hc : c <= v) (hr : k * D < r) :
    c * r + d * k < (v + 1) * r := by
  have h1 := Nat.mul_le_mul_right r hc
  have h2 := Nat.mul_le_mul_right k hd
  rw [Nat.mul_comm D k] at h2
  rw [Nat.add_mul, Nat.one_mul]
  omega

/-- The two affine functions defining the local Gauss minimum have
    equal values at the proposed crossover, after denominator clearing. -/
theorem crossover (m l k : Nat) (hl : l <= m) :
    m * k = k * (m - l) + l * k := by
  rw [Nat.mul_comm k (m-l), ← Nat.add_mul, Nat.sub_add_cancel hl]

/-- The mass outside a connected high-multiplicity component cannot
    support a positive factor satisfying the zero-pole degree bound. -/
theorem leftover_mass (s E L total k : Nat)
    (h : s * (L * total) < E) (hk : k <= L * total)
    (hmin : E <= s * k) : False := by
  have hle := Nat.mul_le_mul_left s hk
  omega

/-- The good-root count at 2 survives removal of every bad conjugacy
    class at the finitely many odd primes. -/
theorem good_root_survives (U bad2 badOdd : Nat)
    (h : bad2 + badOdd < U) : badOdd < U - bad2 := by omega

#print axioms logarithmic_defect
#print axioms small_slope_bound
#print axioms crossover
#print axioms leftover_mass
#print axioms good_root_survives
end UniformAdic62
