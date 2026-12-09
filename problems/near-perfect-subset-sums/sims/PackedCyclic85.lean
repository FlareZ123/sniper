import Std
namespace PackedCyclic85
-- A packed vector is a base-B numeral. Addition of digits with no carry is
-- ordinary integer addition. Deletion of a known factor is exact subtraction.
theorem add_digit (B a b x y : Nat) (hB : 0 < B) (h : a+b < B) :
    ((a+B*x)+(b+B*y)) % B = a+b ∧ ((a+B*x)+(b+B*y))/B=x+y := by
  have he : (a+B*x)+(b+B*y) = (a+b)+B*(x+y) := by rw [Nat.mul_add]; omega
  rw [he, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt h, Nat.add_mul_div_left _ _ hB, Nat.div_eq_of_lt h, Nat.zero_add]
  exact ⟨rfl,rfl⟩

theorem sub_digit (B a b x y : Nat) (hB : 0 < B) (hb : b ≤ a) (ha : a < B) (hy : y ≤ x) :
    ((a+B*x)-(b+B*y)) % B = a-b ∧ ((a+B*x)-(b+B*y))/B=x-y := by
  have he : (a+B*x)-(b+B*y) = (a-b)+B*(x-y) := by
    have h1 : (a-b)+b=a := Nat.sub_add_cancel hb
    have h2 : (x-y)+y=x := Nat.sub_add_cancel hy
    have h3 : B*(x-y)+B*y=B*x := by rw [← Nat.mul_add,h2]
    omega
  have hd : a-b < B := by omega
  rw [he, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt hd, Nat.add_mul_div_left _ _ hB, Nat.div_eq_of_lt hd, Nat.zero_add]
  exact ⟨rfl,rfl⟩

-- Rotate by k bits inside a width-n packed word. This is precisely the
-- concatenation of the old lower n-k bits and the old upper k bits.
theorem rotate_blocks (n k a : Nat) (hk : k≤n) (ha : a<2^n) :
    let v := ((a <<< k) &&& (2^n-1)) + (a >>> (n-k))
    v = (a % 2^(n-k))*2^k + a/2^(n-k) ∧
    v % 2^k = a/2^(n-k) ∧ v/2^k = a%2^(n-k) ∧ v<2^n := by
  dsimp
  have hp : 2^n = 2^k * 2^(n-k) := by rw [← Nat.pow_add]; congr 1; omega
  have hpos : 0 < 2^(n-k) := Nat.two_pow_pos _
  have hpos2 : 0 < 2^k := Nat.two_pow_pos _
  have hhi : a/2^(n-k) < 2^k := (Nat.div_lt_iff_lt_mul hpos).2 (by rw [←hp]; exact ha)
  have hlo : a%2^(n-k) < 2^(n-k) := Nat.mod_lt _ hpos
  have he : ((a <<< k) &&& (2^n-1)) + (a >>> (n-k)) = (a % 2^(n-k))*2^k + a/2^(n-k) := by
    rw [Nat.shiftLeft_eq,Nat.and_two_pow_sub_one_eq_mod,Nat.shiftRight_eq_div_pow]
    rw [hp, Nat.mul_comm a (2^k), Nat.mul_mod_mul_left, Nat.mul_comm (2^k)]
  rw [he]
  refine ⟨rfl,?_,?_,?_⟩
  · rw [Nat.add_comm, Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt hhi]
  · rw [Nat.add_comm, Nat.add_mul_div_right _ _ hpos2, Nat.div_eq_of_lt hhi, Nat.zero_add]
  · have hs : (a%2^(n-k))+1 ≤ 2^(n-k) := by omega
    have hm := Nat.mul_le_mul_right (2^k) hs
    rw [Nat.add_mul, Nat.one_mul] at hm
    rw [hp, Nat.mul_comm (2^k)]
    omega

-- Exactly two binary digits are enough for u in 0..3, and the quadratic
-- binomial coefficient has parity equal to the high digit.
theorem choose_two_parity (u : Nat) (h : u<4) : (u*(u-1)/2)%2=u/2 := by
  have he : u=0 ∨ u=1 ∨ u=2 ∨ u=3 := by omega
  rcases he with h0 | h1 | h2 | h3 <;> subst u <;> decide

-- Coefficient extraction from a degree-at-most 78 polynomial using a
-- 40-point cyclic Fourier sum: 39 is the sole congruent degree.
theorem central_alias (j : Nat) (h : j≤78) (hmod : j%40=39) : j=39 := by omega

#print axioms add_digit
#print axioms sub_digit
#print axioms rotate_blocks
#print axioms choose_two_parity
#print axioms central_alias
end PackedCyclic85
