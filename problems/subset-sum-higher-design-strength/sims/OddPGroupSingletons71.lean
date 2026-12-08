import Std

namespace OddPGroupSingletons71

-- Algebraic equivalence between the leading-character balance and k/(n-1).
theorem balanced (p m s r : Int) (h : r * (m-1) = (p-1)*s) :
    (p-1)*(p*s+r) = r*(p*m-1) := by
  calc
    (p-1)*(p*s+r) = p*((p-1)*s)+(p-1)*r := by grind
    _ = p*(r*(m-1))+(p-1)*r := by rw [← h]
    _ = r*(p*m-1) := by grind

-- A nonzero leading numerator is a multiple of p-1 when m-1 is.
theorem numerator_gap (p d s r : Int) (hp : 3 ≤ p) (h : r*d ≠ s) :
    p-1 ≤ (↑((p-1)*(r*d-s)).natAbs : Int) := by
  have hz : r*d-s ≠ 0 := by omega
  have hpos : 1 ≤ (r*d-s).natAbs := by omega
  have hmul := Nat.mul_le_mul_left (p-1).natAbs hpos
  rw [← Int.natAbs_mul] at hmul
  omega

-- If the order-p remainder weight is below one half, the smallest
-- nonzero absolute deviation occurs at zero remainder.
theorem nearest_remainder (a b r : Int) (ha : 0 ≤ a) (hb : 2*a < b)
    (hr : 0 ≤ r) : a ≤ (↑(r*b-a).natAbs : Int) := by
  by_cases h : r = 0
  · subst r
    simp
    omega
  · have hb0 : 0 ≤ b := by omega
    have hmul : b ≤ r*b := by
      calc
        b = 1*b := by simp
        _ ≤ r*b := Int.mul_le_mul_of_nonneg_right (by omega) hb0
    rw [Int.natAbs_of_nonneg (by omega : 0 ≤ r*b-a)]
    omega

-- The ternary low-s regime has its leading deviation below one half.
theorem ternary_small (m s : Int) (hm : 27 ≤ m) (hs : s ≤ 6) :
    4*s < m-1 := by omega

-- The balanced remainder straddles the unit lift class of 1.
-- Q=p^h, P=p^(h-1), R=l*(Q-1)/(p-1) with l≤(p-1)/2.
-- Given 2R≤Q-1 and Q=pP, its last lift lies above R.
theorem last_lift (p P R : Int) (hp : 3 ≤ p) (hP : 1 ≤ P)
    (hR : 2*R ≤ p*P-1) : R < 1+(p-1)*P := by
  have h : 0 ≤ (p-2)*P := Int.mul_nonneg (by omega) (by omega)
  have h' : (p-2)*P = p*P-2*P := by grind
  have h'' : (p-1)*P = p*P-P := by grind
  omega

-- If the minimal primary exponent is at least two, n≥K^2, so the
-- root-fiber bound K≤m/p follows from m≥p^3 and the supplied K²≤pm.
-- The numerical comparison below is the first nonzero remainder gate.
theorem short_first (p m K : Int) (hp : 3 ≤ p)
    (hm : p*p*p ≤ m) (hK : p*K ≤ m) :
    m-p-K > 2*p-2 := by
  have hp2 : 0 ≤ p*p := Int.mul_nonneg (by omega) (by omega)
  have h1 : 0 ≤ (p-3)*(p*p) := Int.mul_nonneg (by omega) hp2
  have h2 : 3*(p*p) ≤ m := by grind
  have hm0 : 0 ≤ m := by omega
  have h3 : 0 ≤ (p-3)*m := Int.mul_nonneg (by omega) hm0
  have h4 : 3*m ≤ p*m := by grind
  by_cases hn : m-p-K > 2*p-2
  · exact hn
  · have h5 : p*(m-p-K) ≤ p*(2*p-2) := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
    have hp0 : 0 < p := by omega
    grind

#print axioms balanced
#print axioms numerator_gap
#print axioms nearest_remainder
#print axioms ternary_small
#print axioms last_lift
#print axioms short_first
end OddPGroupSingletons71
