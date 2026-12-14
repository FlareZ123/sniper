import Std

namespace ThreeBlockObstruction137

theorem general_three_block_linear_combination
    (p a b x1 x2 x3 t : Int) :
    2*(b*x1 + a*x2 + x3 + t)
      - ((2*b-p)*x1 + 2*a*x2 + 2*x3 + 2*t) = p*x1 := by
  have hsub := Int.sub_mul (2*b) p x1
  rw [← hsub]
  have hassoc : (2*b)*x1 = 2*(b*x1) := by omega
  rw [hassoc]
  omega

theorem dvd_cancel_prime_square
    (p x : Int) (hp : p ≠ 0) (h : p*p ∣ p*x) : p ∣ x := by
  rcases h with ⟨k, hk⟩
  refine ⟨k, ?_⟩
  have heq : p*x = p*(p*k) := by simpa [Int.mul_assoc] using hk
  exact Int.eq_of_mul_eq_mul_left hp heq

theorem impossible_nonzero_residue
    (p x : Int) (hp : p ≠ 0) (hdiv : p*p ∣ p*x) (hres : ¬ p ∣ x) : False :=
  hres (dvd_cancel_prime_square p x hp hdiv)

end ThreeBlockObstruction137
