import Std

namespace LeadingLine99

-- The two sign choices r0+s and s-r0 have the same coordinate sum.
theorem sign_independent_sum (a b : Int) :
    (a+1)+(b-1)=a+b ∧ (a-1)+(b+1)=a+b := by omega

-- Taking the determinant with (a,b) gives either sign of a+b.
theorem determinant_signs (a b : Int) :
    (a+1)*b - (b-1)*a = a+b ∧
    (a-1)*b - (b+1)*a = -(a+b) := by
  constructor
  · rw [Int.add_mul, Int.sub_mul, Int.one_mul, Int.one_mul, Int.mul_comm b a]
    omega
  · rw [Int.sub_mul, Int.add_mul, Int.one_mul, Int.one_mul, Int.mul_comm b a]
    omega

-- Once the determinant is unimodular, the common ray is a root endpoint.
theorem endpoint_from_sum (a b c d g : Nat) (hg : 0 < g)
    (hdet : a+b = g) (hs : a+b = g*(c+d)) :
    (c=1 ∧ d=0) ∨ (c=0 ∧ d=1) := by
  have h : g*1 = g*(c+d) := by simpa [← hdet] using hs
  have h' : 1 = c+d := Nat.eq_of_mul_eq_mul_left hg h
  omega

-- In degree four, the two nonroot joins cannot be simultaneously nonzero
-- at a rational zero when they have equal absolute values.  The integer
-- equation is impossible by parity descent on y.
theorem quartic_not_twice (x y : Nat) (hy : 0 < y) : x^4 ≠ 2*y^4 := by
  induction y using Nat.strongRecOn generalizing x with
  | ind y ih =>
    intro heq
    have hx : x % 2 = 0 := by
      have hm := congrArg (fun t : Nat => t % 2) heq
      simp [Nat.pow_mod] at hm
      by_cases hn : x % 2 = 0
      · exact hn
      · have h1 : x % 2 = 1 := by omega
        simp [h1] at hm
    obtain ⟨a, ha⟩ : ∃ a : Nat, x = 2*a := ⟨x/2, by omega⟩
    rw [ha, Nat.mul_pow] at heq
    have heq' : y^4 = 8*a^4 := by omega
    have hy2 : y % 2 = 0 := by
      have hm := congrArg (fun t : Nat => t % 2) heq'
      simp [Nat.pow_mod] at hm
      by_cases hn : y % 2 = 0
      · exact hn
      · have h1 : y % 2 = 1 := by omega
        simp [h1] at hm
        omega
    obtain ⟨b, hb⟩ : ∃ b : Nat, y = 2*b := ⟨y/2, by omega⟩
    rw [hb, Nat.mul_pow] at heq'
    have hbpos : 0 < b := by omega
    have hblt : b < y := by omega
    exact ih b hblt a hbpos (by omega)

#print axioms sign_independent_sum
#print axioms determinant_signs
#print axioms endpoint_from_sum
#print axioms quartic_not_twice
end LeadingLine99
