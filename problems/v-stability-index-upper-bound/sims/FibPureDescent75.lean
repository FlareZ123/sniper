import Std
namespace FibPureDescent75

-- The endpoint inequalities imply incompatible positivity of the residue pair.
theorem nonpositiveCase (a b nu h : Int) (hab : b ≤ a) (hb : 0 ≤ b)
    (hh : h ≤ 0) (hn : nu+h ≤ 0) : nu*b+a*h ≤ 0 := by
  have h1 : nu*b ≤ (-h)*b := Int.mul_le_mul_of_nonneg_right (by omega) hb
  have h2 : (a-b)*h ≤ 0 := Int.mul_nonpos_of_nonneg_of_nonpos (by omega) hh
  calc
    nu*b+a*h ≤ (-h)*b+a*h := by omega
    _ = (a-b)*h := by rw [Int.sub_mul, Int.neg_mul, Int.mul_comm h b]; omega
    _ ≤ 0 := h2

theorem positiveCase (b j nu h l : Int) (hj : 0 ≤ j) (hjb : j ≤ b)
    (hl : 1 ≤ l) (hh : h ≤ l) (hn : nu+h ≤ 1) : nu*j+b*(h-l) ≤ 0 := by
  have h1 : nu*j ≤ (1-h)*j := Int.mul_le_mul_of_nonneg_right (by omega) hj
  have h2 : (b-j)*h ≤ (b-j)*l := Int.mul_le_mul_of_nonneg_left hh (by omega)
  have h3 : j*(1-l) ≤ 0 := Int.mul_nonpos_of_nonneg_of_nonpos hj (by omega)
  calc
    nu*j+b*(h-l) ≤ (1-h)*j+b*(h-l) := by omega
    _ = j+(b-j)*h-b*l := by rw [Int.sub_mul, Int.mul_sub, Int.sub_mul, Int.one_mul, Int.mul_comm h j]; omega
    _ ≤ j+(b-j)*l-b*l := by omega
    _ = j*(1-l) := by rw [Int.sub_mul, Int.mul_sub, Int.mul_one]; omega
    _ ≤ 0 := h3

theorem noStrictInterior (a b j nu h l : Int)
    (haj : a=b+j) (hj : 0<j) (hjb : j<b)
    (hlow : -2*b < l) (hhigh : l < 2*a)
    (h1 : 2*b*(h-l-1) < -l)
    (h2 : 2*a*(nu+h-1) < l) :
    nu*b+a*h ≤ 0 ∨ nu*j+b*(h-l) ≤ 0 := by
  have ha : 0 < 2*a := by omega
  have hb : 0 < 2*b := by omega
  by_cases hl : l ≤ 0
  · have hh : h ≤ 0 := by
      by_cases hgood : h ≤ 0
      · exact hgood
      · exfalso
        by_cases hl0 : l=0
        · have hp := Int.mul_nonneg (Int.le_of_lt hb) (show 0 ≤ h-l-1 by omega)
          omega
        · have hp1 := Int.mul_le_mul_of_nonneg_left (show 1 ≤ h-l-1 by omega) (Int.le_of_lt hb)
          rw [Int.mul_one] at hp1
          omega
    have hn : nu+h ≤ 0 := by
      by_cases hgood : nu+h ≤ 0
      · exact hgood
      · exfalso
        have hp := Int.mul_nonneg (Int.le_of_lt ha) (show 0 ≤ nu+h-1 by omega)
        omega
    exact Or.inl (nonpositiveCase a b nu h (by omega) (by omega) hh hn)
  · have hh : h ≤ l := by
      by_cases hgood : h ≤ l
      · exact hgood
      · exfalso
        have hp := Int.mul_nonneg (Int.le_of_lt hb) (show 0 ≤ h-l-1 by omega)
        omega
    have hn : nu+h ≤ 1 := by
      by_cases hgood : nu+h ≤ 1
      · exact hgood
      · exfalso
        have hp := Int.mul_le_mul_of_nonneg_left (show 1 ≤ nu+h-1 by omega) (Int.le_of_lt ha)
        rw [Int.mul_one] at hp
        omega
    exact Or.inr (positiveCase b j nu h l (by omega) (by omega) (by omega) hh hn)
end FibPureDescent75
#print axioms FibPureDescent75.nonpositiveCase
#print axioms FibPureDescent75.positiveCase
#print axioms FibPureDescent75.noStrictInterior
