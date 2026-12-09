import Lean

namespace RepunitReview106

/-- The factorisation behind the neighbouring repunit condition. -/
theorem terminal_factor (a k c : Int) :
  let q := a - 1
  let B := 1 + a*q*k
  1 + q*B + (k-1)*B*(B-1) + c*B*(B-1)*(B-a) - a =
    a*q*k*(a*k-1)*(1+q*(k-1)+c*q*B) := by
  dsimp
  grind

/-- Independent factorisation of the two remaining linear terms. -/
theorem adjacent_factor (a k : Int) :
  (a-1)+(k-1)*(1+a*(a-1)*k) =
    (a*k-1)*(1+(a-1)*(k-1)) := by grind

/-- Reduction at a=0 modulo 3 forces both k a unit and c=2. -/
theorem mod_three (k c : Int)
  (h : (k*(k+c-2)) % 3 = 1) : k % 3 ≠ 0 ∧ c % 3 = 2 := by
  have hk : 0 ≤ k % 3 ∧ k % 3 < 3 := by omega
  have hc : 0 ≤ c % 3 ∧ c % 3 < 3 := by omega
  rw [Int.mul_emod, Int.sub_emod, Int.add_emod] at h
  have hk' : k % 3 = 0 ∨ k % 3 = 1 ∨ k % 3 = 2 := by omega
  have hc' : c % 3 = 0 ∨ c % 3 = 1 ∨ c % 3 = 2 := by omega
  rcases hk' with hk' | hk' | hk' <;> rcases hc' with hc' | hc' | hc' <;>
    rw [hk',hc'] at h ⊢ <;> omega

/-- Quotient eleven has discriminant 41, nonsquare modulo 7. -/
theorem quadratic11 (k : Int) : k*k-k-10 ≠ 0 := by
  intro h
  have hs : (2*k-1)*(2*k-1)=41 := by grind
  have hm := congrArg (fun z : Int => z % 7) hs
  rw [Int.mul_emod] at hm
  have hr : 0 ≤ (2*k-1)%7 ∧ (2*k-1)%7 < 7 := by omega
  have hh : ∀ r : Fin 7, (r.val : Int) * r.val % 7 ≠ 41 % 7 := by decide
  let r : Fin 7 := ⟨((2*k-1)%7).toNat, by omega⟩
  have he : (r.val : Int) = (2*k-1)%7 := by dsimp [r]; omega
  exact hh r (by simpa only [he] using hm)

/-- Quotient fifteen has discriminant 57, nonsquare modulo 5. -/
theorem quadratic15 (k : Int) : k*k-k-14 ≠ 0 := by
  intro h
  have hs : (2*k-1)*(2*k-1)=57 := by grind
  have hm := congrArg (fun z : Int => z % 5) hs
  rw [Int.mul_emod] at hm
  have hr : 0 ≤ (2*k-1)%5 ∧ (2*k-1)%5 < 5 := by omega
  have hh : ∀ r : Fin 5, (r.val : Int) * r.val % 5 ≠ 57 % 5 := by decide
  let r : Fin 5 := ⟨((2*k-1)%5).toNat, by omega⟩
  have he : (r.val : Int) = (2*k-1)%5 := by dsimp [r]; omega
  exact hh r (by simpa only [he] using hm)

#print axioms terminal_factor
#print axioms adjacent_factor
#print axioms mod_three
#print axioms quadratic11
#print axioms quadratic15
end RepunitReview106
