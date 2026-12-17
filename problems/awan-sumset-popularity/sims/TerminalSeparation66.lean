import Std
namespace TerminalSeparation66

def s1 : List Rat → Rat
  | [] => 0
  | a :: xs => a + s1 xs

def s2 : List Rat → Rat
  | [] => 0
  | a :: xs => a*a + s2 xs

def s4 : List Rat → Rat
  | [] => 0
  | a :: xs => (a*a)*(a*a) + s4 xs

theorem s2_nonneg (xs : List Rat) : 0 ≤ s2 xs := by
  induction xs with
  | nil => simp [s2]
  | cons a xs ih =>
    have ha : 0 ≤ a*a := by
      by_cases h : 0 ≤ a
      · exact Rat.mul_nonneg h h
      · have h' : 0 ≤ -a := by grind
        have h'' := Rat.mul_nonneg h' h'
        grind
    simp only [s2]
    grind

theorem s4_le_sq (xs : List Rat) : s4 xs ≤ s2 xs * s2 xs := by
  induction xs with
  | nil => simp [s4, s2]
  | cons a xs ih =>
    have hs := s2_nonneg (a :: xs)
    have ht := s2_nonneg xs
    have ha : 0 ≤ a*a := by
      have h := s2_nonneg [a]
      simp only [s2] at h
      grind
    have hc := Rat.mul_nonneg ha ht
    simp only [s4, s2] at *
    grind

theorem zero_s2_zero_s1 (xs : List Rat) (h : s2 xs = 0) : s1 xs = 0 := by
  induction xs with
  | nil => simp [s1]
  | cons a xs ih =>
    have ht := s2_nonneg xs
    have ha : 0 ≤ a*a := by
      have h := s2_nonneg [a]
      simp only [s2] at h
      grind
    simp only [s2] at h
    have h1 : a*a = 0 := by grind
    have hz : a = 0 := by simpa using Rat.mul_eq_zero.mp h1
    have h2 : s2 xs = 0 := by grind
    simp only [s1, hz, ih h2]
    grind

theorem equal_fourth_contains_sum (xs : List Rat) (M : Rat)
    (hM : M ≠ 0) (h1 : s1 xs = M) (h4 : s4 xs = s2 xs * s2 xs) : M ∈ xs := by
  induction xs with
  | nil => simp [s1] at h1; exact False.elim (hM h1.symm)
  | cons a xs ih =>
    have ht := s2_nonneg xs
    have ha : 0 ≤ a*a := by
      have h := s2_nonneg [a]
      simp only [s2] at h
      grind
    have hc := Rat.mul_nonneg ha ht
    have htail := s4_le_sq xs
    simp only [s1] at h1
    simp only [s4, s2] at h4
    have hprod : (a*a)*s2 xs = 0 := by grind
    have hteq : s4 xs = s2 xs*s2 xs := by grind
    by_cases hz : a = 0
    · have hsum : s1 xs = M := by grind
      exact List.mem_cons_of_mem a (ih hsum hteq)
    · have hsq : a*a ≠ 0 := by
        intro hh
        exact hz (by simpa using Rat.mul_eq_zero.mp hh)
      have hz2 : s2 xs = 0 := (Rat.mul_eq_zero.mp hprod).resolve_left hsq
      have hsum := zero_s2_zero_s1 xs hz2
      have heq : M = a := by grind
      simp [heq]

-- Determinant-one chart on the first separated plane.
theorem moving_ray (p py q qy j z : Rat) (hdet : p*qy-py*q=1) :
    (p+j*q)*(-qy*z)+(py+j*qy)*(q*z) = -z := by grind

theorem terminal_identity (p py q qy t bx byv : Rat) (hdet : p*qy-py*q=1) :
    q*((p+(t+1)*q)*bx+(py+(t+1)*qy)*byv) =
      (p+(t+1)*q)*(q*bx+qy*byv)-byv := by grind

theorem first_separation (M q z s K r : Rat)
    (hr : q*r=M*(z+s)-(M*z+K)) : q*r=M*s-K := by grind

theorem second_separation (M q z s K r : Rat)
    (hr : q*r=M*(z+K)-(M*z+s)) : q*r=M*K-s := by grind

theorem negative_slope (M L : Rat) (hM : 2 ≤ M) (hL : 1 ≤ L) : 1-M*L < 0 := by
  have h := Rat.mul_le_mul_of_nonneg_left hL (show 0 ≤ M by grind)
  grind

#print axioms s4_le_sq
#print axioms equal_fourth_contains_sum
#print axioms moving_ray
#print axioms terminal_identity
#print axioms first_separation
#print axioms second_separation
#print axioms negative_slope
end TerminalSeparation66
