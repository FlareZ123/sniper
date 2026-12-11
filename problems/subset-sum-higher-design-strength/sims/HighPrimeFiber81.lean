import Std
import Std.Tactic

-- Scalar core of the high-prime raw-fiber argument.
-- Character orthogonality and group counting are established analytically.

theorem high_prime_triangle_lt_square (k p : Nat) (hk : k < p) :
    k * (k + 1) < 2 * p * p := by
  have hkp : k + 1 <= p := by omega
  have hpp : 0 < p := by omega
  have h1 : k * (k + 1) <= k * p := Nat.mul_le_mul_left k hkp
  have h2 : k * p < p * p := Nat.mul_lt_mul_of_pos_right hk hpp
  have h3 : 2 * p * p = p*p + p*p := by simp [Nat.two_mul, Nat.add_mul]
  omega

theorem sparse_scalar_impossible (k p q m l : Int)
    (hk : 2 <= k) (hp : k < p) (hq : 3 <= q)
    (hm : p * q <= m) (hl : q * l <= k) :
    q * (q - 1) * l + 2 < m := by
  have h1 := Int.mul_le_mul_of_nonneg_left hl (show 0 <= q-1 by omega)
  have h2 := Int.mul_lt_mul_of_pos_right hp (show 0 < q by omega)
  calc
    q*(q-1)*l+2 = (q-1)*(q*l)+2 := by ac_rfl
    _ <= (q-1)*k+2 := by omega
    _ <= q*k := by rw [Int.sub_mul]; simp; omega
    _ < p*q := by simpa [Int.mul_comm k q] using h2
    _ <= m := hm

theorem positive_factor_bound (k q h p : Nat) (hk : k < p)
    (hqh : q*h <= k) (hnext : k < q*(h+1))
    (_hq : 2 <= q) (hn : 0 < h) (hnot : ¬ q ∣ p) :
    0 < 2*k+2-q*(h+1) ∧ 2*k+2-q*(h+1) < p := by
  have hsplit : q*(h+1) = q*h+q := by simp [Nat.mul_add]
  have hqk : q <= k := by
    have := Nat.mul_le_mul_left q (show 1 <= h by omega)
    simp at this
    omega
  have hpos : q*(h+1) < 2*k+2 := by omega
  constructor
  · omega
  · apply Nat.lt_of_not_ge
    intro hnlt
    have he : q*(h+1)=p := by omega
    exact hnot ⟨h+1, he.symm⟩

theorem two_opposite_factors_conflict (k e h h' p : Int)
    (he : 3 <= e) (heodd : e % 2 = 1)
    (h1 : 2*k-e*(h-1)=p) (h2 : 2*k+4-e*(h'+1)=p) : False := by
  have hh : e*(h'-h+2)=4 := by
    calc
      e*(h'-h+2) = e*(h'+1)-e*(h-1) := by simp [Int.mul_add, Int.mul_sub]; omega
      _ = 4 := by omega
  have hd : e ∣ 4 := ⟨h'-h+2, hh.symm⟩
  have he4 : e <= 4 := Int.le_of_dvd (by decide : 0 < (4:Int)) hd
  have he3 : e = 3 := by omega
  rw [he3] at hd
  exact (by decide : ¬ (3:Int) ∣ 4) hd

#print axioms high_prime_triangle_lt_square
#print axioms sparse_scalar_impossible
#print axioms positive_factor_bound
#print axioms two_opposite_factors_conflict

-- Fixed numerical ends of the unbounded binomial-dominance estimates.
theorem extended_layer_margin : 25 * (200:Nat)^3 > 2^9 * 362880 := by decide

theorem semiprime_layer_margin :
    25 * (3:Nat)^9 * 71^3 > 4^9 * 362880 := by decide

theorem third_digit_margin : (64:Nat)^3 > 4 * 64 * 720 := by decide

#print axioms extended_layer_margin
#print axioms semiprime_layer_margin
#print axioms third_digit_margin
