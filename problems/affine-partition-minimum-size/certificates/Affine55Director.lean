import Std

namespace Affine55Director

/-- The only tail profiles below 61 after bounding the number of large blocks. -/
theorem profile (A B C S T : Nat)
    (hA : A ≤ 20) (vol : 125*A + 25*B + 5*C + S = 3125)
    (tail : 5*C + S = 25*T) (small : A+B+C+S < 61) :
    (17 ≤ A ∧ T = 0 ∧ C = 0 ∧ S = 0) ∨
    (18 ≤ A ∧ T = 1 ∧ C ≤ 5 ∧ S = 5*(5-C)) ∨
    (19 ≤ A ∧ T = 2 ∧ ((C = 10 ∧ S = 0) ∨ (A = 20 ∧ C = 9 ∧ S = 5))) ∨
    (A = 20 ∧ T = 3 ∧ C = 15 ∧ S = 0) := by omega

/-- A nonisolated deficit-five component of weights 2 and 3 cannot be small. -/
theorem deficit_five_counts (a b e x y z : Nat)
    (d : 3*a + 2*b + e = 5)
    (i2 : 5*x = a + 2*e + z) (i3 : 5*y = b + z)
    (nonisolated : 2 ≤ x+y)
    (e_bound : e ≤ x*(x-1)/2)
    (z_bound : z ≤ x*y) : 16 ≤ 2*x+3*y := by
  by_cases hn : 16 ≤ 2*x+3*y
  · exact hn
  · have casesx : x = 0 ∨ x = 1 ∨ x = 2 ∨ x = 3 ∨ x = 4 ∨ x = 5 ∨ x = 6 ∨ x = 7 := by omega
    rcases casesx with h|h|h|h|h|h|h|h <;> subst x <;> simp at e_bound z_bound <;> omega

/-- A low weight line forces too much residual mass, even with singleton corrections. -/
theorem small_weight (c M S : Nat) (hc : 1 ≤ c ∧ c ≤ 2)
    (inc : 5*(5-c) ≤ M-c+S) (hm : c ≤ M) : 17 ≤ M+S := by omega

theorem high_weight (c M : Nat) (hc : 3 ≤ c ∧ c ≤ 4)
    (inc : 5*(10-c) ≤ M-c) (hm : c ≤ M) : 34 ≤ M := by omega

/-- A coset with no transverse plane and five transverse tail points needs four horizontal lines. -/
theorem exceptional_coset (b c : Nat) (vol : 125 = 25*b+5*c+5) : 4 ≤ c := by omega

theorem exceptional_ten (b c : Nat) (vol : 125 = 25*b+5*c+10) : 3 ≤ c := by omega

/-- The four corners of a 2-by-2 affine interpolation grid cannot take only two values at a third time. -/
def twoValueGridBad (a b c d t : Fin 5) : Bool :=
  let w := 1-t
  let x00 := w*a+t*c
  let x01 := w*a+t*d
  let x10 := w*b+t*c
  let x11 := w*b+t*d
  if a = b ∨ c = d ∨ t = 0 ∨ t = 1 then false
  else (x10 == x00 || x10 == x01) && (x11 == x00 || x11 == x01)

theorem grid : ∀ a b c d t : Fin 5, twoValueGridBad a b c d t = false := by decide

#print axioms profile
#print axioms deficit_five_counts
#print axioms small_weight
#print axioms high_weight
#print axioms exceptional_coset
#print axioms exceptional_ten
#print axioms grid
end Affine55Director
