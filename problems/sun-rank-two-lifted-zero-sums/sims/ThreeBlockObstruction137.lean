import Std

namespace ThreeBlockObstruction137

theorem prime_ge_seven_linear_combination
    (p x1 x2 x3 t : Int) :
    2*(2*x1 + x2 + (p-3)*x3 + t)
      - (4*x1 + 2*x2 + (p-6)*x3 + 2*t) = p*x3 := by
  have h1 := Int.sub_mul p 3 x3
  have h2 := Int.sub_mul p 6 x3
  rw [← h1, ← h2]
  omega

theorem p_five_linear_combination
    (x1 x2 x3 t : Int) :
    2*(2*x1 + x2 + 2*x3 + t)
      + (-4*x1 - 2*x2 + x3 - 2*t) = 5*x3 := by
  omega

theorem dvd_cancel_prime_square
    (p x : Int) (hp : p ≠ 0) (h : p*p ∣ p*x) : p ∣ x := by
  rcases h with ⟨k, hk⟩
  refine ⟨k, ?_⟩
  have heq : p*x = p*(p*k) := by
    simpa [Int.mul_assoc] using hk
  exact Int.eq_of_mul_eq_mul_left hp heq

end ThreeBlockObstruction137
