import Std

namespace ThreeBlockObstruction137

theorem three_block_linear_combination
    (p x1 x2 x3 t : Int) :
    2*((p-2)*x1 + x2 + x3 + t)
      - ((p-4)*x1 + 2*x2 + 2*x3 + 2*t) = p*x1 := by
  have h1 := Int.sub_mul p 2 x1
  have h2 := Int.sub_mul p 4 x1
  rw [← h1, ← h2]
  omega

theorem dvd_cancel_prime_square
    (p x : Int) (hp : p ≠ 0) (h : p*p ∣ p*x) : p ∣ x := by
  rcases h with ⟨k, hk⟩
  refine ⟨k, ?_⟩
  have heq : p*x = p*(p*k) := by
    simpa [Int.mul_assoc] using hk
  exact Int.eq_of_mul_eq_mul_left hp heq

theorem impossible_nonzero_residue
    (p x : Int) (hp : p ≠ 0)
    (hdiv : p*p ∣ p*x) (hres : ¬ p ∣ x) : False :=
  hres (dvd_cancel_prime_square p x hp hdiv)

end ThreeBlockObstruction137
