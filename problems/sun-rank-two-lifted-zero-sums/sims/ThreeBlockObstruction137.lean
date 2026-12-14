import Std

namespace ThreeBlockObstruction137

theorem t1_residue_coordinates
    (p a b r : Int) (hsum : a + b + r = p) :
    (b + a + r, a + b + r) = (p, p) := by
  ext <;> omega

theorem t4_residue_coordinates
    (p a b r : Int) (hsum : a + b + r = p) :
    (2*b-p+2*a+2*r, 2*a+2*b+2*r) = (p, 2*p) := by
  ext <;> omega

theorem general_three_block_linear_combination
    (p a b r x1 x2 x3 t : Int) :
    2*(b*x1 + a*x2 + r*x3 + t)
      - ((2*b-p)*x1 + 2*a*x2 + 2*r*x3 + 2*t) = p*x1 := by
  have hsub := Int.sub_mul (2*b) p x1
  rw [← hsub]
  have hassoc : (2*b)*x1 = 2*(b*x1) := by omega
  rw [hassoc]
  omega

theorem dvd_linear_combination
    (m a b : Int) (ha : m ∣ a) (hb : m ∣ b) : m ∣ 2*a-b := by
  rcases ha with ⟨x, hx⟩
  rcases hb with ⟨y, hy⟩
  refine ⟨2*x-y, ?_⟩
  calc
    2*a-b = 2*(m*x)-m*y := by rw [hx, hy]
    _ = m*(2*x-y) := by
      simp [Int.mul_sub, Int.mul_add, Int.mul_assoc, Int.mul_comm, Int.mul_left_comm]

theorem dvd_cancel_prime_square
    (p x : Int) (hp : p ≠ 0) (h : p*p ∣ p*x) : p ∣ x := by
  rcases h with ⟨k, hk⟩
  refine ⟨k, ?_⟩
  have heq : p*x = p*(p*k) := by simpa [Int.mul_assoc] using hk
  exact Int.eq_of_mul_eq_mul_left hp heq

theorem modular_lift_contradiction
    (p a b r x1 x2 x3 t : Int) (hp : p ≠ 0)
    (h1 : p*p ∣ b*x1 + a*x2 + r*x3 + t)
    (h4 : p*p ∣ (2*b-p)*x1 + 2*a*x2 + 2*r*x3 + 2*t)
    (hres : ¬ p ∣ x1) : False := by
  have hcomb : p*p ∣ p*x1 := by
    have hlin := general_three_block_linear_combination p a b r x1 x2 x3 t
    have hsum : p*p ∣ 2*(b*x1 + a*x2 + r*x3 + t) - ((2*b-p)*x1 + 2*a*x2 + 2*r*x3 + 2*t) :=
      dvd_linear_combination (p*p) (b*x1 + a*x2 + r*x3 + t) ((2*b-p)*x1 + 2*a*x2 + 2*r*x3 + 2*t) h1 h4
    rw [hlin] at hsum
    exact hsum
  exact hres (dvd_cancel_prime_square p x1 hp hcomb)

end ThreeBlockObstruction137
