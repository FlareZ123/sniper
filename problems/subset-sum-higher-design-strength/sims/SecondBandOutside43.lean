import Std

/- Arithmetic cores of the two-layer outside-subgroup obstruction.
   The character expansion, cyclicity argument and group structure are in the manuscript. -/
namespace SecondBandOutside43

/-- The complementary triangular masses factor exactly. -/
theorem mass_factor (p r s c : Int) (hp : p = r + s + 2)
    (hm : c*r*(r+1) + s*(s+1) = p*c*r) :
    (s+1)*(s-c*r) = 0 := by
  grind

theorem low_center_impossible (p r s c : Int)
    (hp : p = r + s + 2) (hs : 0 ≤ s)
    (hpodd : p % 2 = 1) (hreven : r % 2 = 0)
    (hm : c*r*(r+1) + s*(s+1) = p*c*r) : False := by
  have hz := mass_factor p r s c hp hm
  have heq : s = c*r := by
    rcases Int.mul_eq_zero.mp hz with h | h <;> omega
  have hr : (c*r) % 2 = 0 := by rw [Int.mul_emod, hreven]; simp
  omega

theorem high_center_impossible (c P V U : Int) (hc : 0 < c)
    (hP : 0 < P) (hV : U ≤ V) (hconst : c*P+V=U) : False := by
  have h := Int.mul_pos hc hP
  omega

/-- Fewer than one full p-spacing and strict divisibility imply equality. -/
theorem short_gap (p d : Int) (hp : 0 < p) (hlo : -p < d) (hhi : d < p)
    (hd : p ∣ d) : d = 0 := by
  obtain ⟨q,hq⟩ := hd
  by_cases h : q ≤ -1
  · have hm := Int.mul_le_mul_of_nonneg_left h (show 0 ≤ p by omega)
    grind
  · by_cases h' : 1 ≤ q
    · have hm := Int.mul_le_mul_of_nonneg_left h' (show 0 ≤ p by omega)
      grind
    · have : q=0 := by omega
      grind

/-- The only possible multiple of 3p in the enlarged mass-difference interval
    other than zero is 3p. -/
theorem no_three_p_multiple (p d : Int) (hp : 0 < p)
    (hlo : -2*p < d) (hhi : d < 5*p)
    (hnz : d ≠ 0) (hn3 : d ≠ 3*p) : ¬ (3*p ∣ d) := by
  intro hd
  obtain ⟨q,hq⟩ := hd
  by_cases h : q ≤ -1
  · have hm := Int.mul_le_mul_of_nonneg_left h (show 0 ≤ 3*p by omega)
    grind
  · by_cases h' : 2 ≤ q
    · have hm := Int.mul_le_mul_of_nonneg_left h' (show 0 ≤ 3*p by omega)
      grind
    · have hq' : q=0 ∨ q=1 := by omega
      rcases hq' with hq'|hq' <;> grind

/-- Exceptional p=eh+1: the omission of row p cannot kill the gap. -/
theorem plus_p (e h : Int) (_he : 5 ≤ e) (heodd : e % 2 = 1) (hh : 1 ≤ h) :
    h*(e-6) ≠ 0 := by
  intro hz
  rcases Int.mul_eq_zero.mp hz with h0|h0 <;> omega

/-- Exceptional p=eh-1: the enlarged gap cannot equal 3p. -/
theorem minus_p (e h : Int) (he : 5 ≤ e) (hh : 1 ≤ h) :
    h*(2*e-6) ≠ 1 := by
  have hm := Int.mul_le_mul_of_nonneg_right hh (show 0 ≤ 2*e-6 by omega)
  grind

/-- Exceptional 2p=2eh+e+1: the omission of row 2p leaves a positive gap. -/
theorem plus_two_p (e h : Int) (he : 5 ≤ e) (hh : 0 ≤ h) :
    0 < h*(2*e-6) + e-2 := by
  have hm := Int.mul_nonneg hh (show 0 ≤ 2*e-6 by omega)
  omega

/-- Exceptional 2p=2eh+e-1: twice the difference from 3p is nonzero. -/
theorem minus_two_p (p e h : Int) (hp : 5 ≤ p) (he : 5 ≤ e)
    (heodd : e % 2 = 1) (hh : 0 ≤ h) (hpform : 2*p = 2*e*h+e-1) :
    2*h*(e-6)+e-7 ≠ 0 := by
  by_cases h5 : e=5
  · grind
  · by_cases h7 : e=7
    · have hh1 : 1 ≤ h := by
        by_cases h0 : h=0 <;> grind
      grind
    · have he9 : 9 ≤ e := by omega
      have hm := Int.mul_nonneg (show 0 ≤ 2*h by omega) (show 0 ≤ e-6 by omega)
      omega

/-- If D≥5, a nonzero signed gap of magnitude <5p cannot be divisible by pD. -/
theorem no_large_D_multiple (p D d : Int) (hp : 0 < p) (hD : 5 ≤ D)
    (hlo : -5*p < d) (hhi : d < 5*p) (hnz : d ≠ 0) : ¬ (p*D ∣ d) := by
  have hm := Int.mul_le_mul_of_nonneg_left hD (show 0 ≤ p by omega)
  intro hd
  have heq := short_gap (p*D) d (by omega) (by omega) (by omega) hd
  exact hnz heq

#print axioms mass_factor
#print axioms low_center_impossible
#print axioms high_center_impossible
#print axioms short_gap
#print axioms no_three_p_multiple
#print axioms plus_p
#print axioms minus_p
#print axioms plus_two_p
#print axioms minus_two_p
#print axioms no_large_D_multiple

end SecondBandOutside43
