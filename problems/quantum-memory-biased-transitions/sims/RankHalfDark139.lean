import Std.Tactic

namespace RankHalfDark139

def bit (x : Bool) : Nat := if x then 1 else 0

-- A binary affine observable on the four sign corners is constant,
-- or a coordinate observable, or its complement.
theorem affine_binary_square (a b c d : Bool)
    (h : bit a + bit d = bit b + bit c) :
    (a = b ∧ b = c ∧ c = d) ∨
    (a = b ∧ c = d ∧ a ≠ c) ∨
    (a = c ∧ b = d ∧ a ≠ b) := by
  cases a <;> cases b <;> cases c <;> cases d <;> simp_all [bit]

-- Integral masses here can be arbitrary common-denominator scaled masses.
-- Both balanced marginals force opposite corners to have equal masses.
theorem balanced_corners (a b c d : Int)
    (h₁ : a + b = c + d) (h₂ : a + c = b + d) :
    a = d ∧ b = c := by omega

theorem balanced_binary_expectation (a b c d : Bool)
    (w x y z : Int)
    (h : bit a + bit d = bit b + bit c)
    (h₁ : w + x = y + z) (h₂ : w + y = x + z) :
    let m := (bit a : Int)*w + (bit b : Int)*x + (bit c : Int)*y + (bit d : Int)*z
    let n := w+x+y+z
    m = 0 ∨ 2*m = n ∨ m = n := by
  cases a <;> cases b <;> cases c <;> cases d <;> simp_all [bit] <;> omega

-- Sum of terms divisible by two is still divisible by two.
theorem even_sum (xs : List Int) (h : ∀ x ∈ xs, 2 ∣ x) : 2 ∣ xs.sum := by
  induction xs with
  | nil => simp
  | cons a t ih =>
    simp only [List.sum_cons]
    obtain ⟨k, hk⟩ := h a (by simp)
    obtain ⟨j, hj⟩ := ih (fun x hx => h x (by simp [hx]))
    exact ⟨k+j, by omega⟩

-- Integer-alphabet collapse: if the mean is an integer and the odd
-- all-minority contribution is constant, its parity is the mean's parity.
theorem collapse_parity (m v p r : Int) (xs : List Int)
    (hp : p % 2 = 1) (hr : 2 ∣ r) (hx : ∀ x ∈ xs, 2 ∣ x)
    (heq : m = p*v + xs.sum + r) : m % 2 = v % 2 := by
  have hs := even_sum xs hx
  obtain ⟨u, hu⟩ := hs
  obtain ⟨w, hw⟩ := hr
  have hpv : (p*v) % 2 = v % 2 := by
    rw [Int.mul_emod, hp]
    simp
  omega

-- Rank-half multiplicity involution: on r=2, the trace test lies in
-- {-1,0,1}; if its mean is zero, collapse must have trace zero.
theorem rank_two_trace (v : Int) (hv : -1 ≤ v ∧ v ≤ 1) (h : v % 2 = 0) : v = 0 := by
  omega

-- A half-integral fixed mean cannot be in Z_(2).
theorem odd_half_nonintegral (r a b : Int) (hr : r % 2 = 1)
    (hb : b % 2 = 1) : 2*a ≠ r*b := by
  intro h
  have h' : (r*b) % 2 = 1 := by rw [Int.mul_emod, hr, hb]; decide
  omega

-- Each central orbit has even total dimension; an invariant block has
-- even simple dimension, and paired blocks contribute twice their size.
theorem four_dimensional_orbits (u v : Nat) (hu : 0 < u) (hv : 0 < v)
    (he : u % 2 = 0 ∧ v % 2 = 0) (h : u+v=4) : u=2 ∧ v=2 := by omega

theorem invariant_block_four (d m : Nat) (hd : 0 < d) (hm : 0 < m)
    (he : d % 2 = 0) (h : d*m=4) : (d=4 ∧ m=1) ∨ (d=2 ∧ m=2) := by
  have hdle : d ≤ 4 := by
    have := Nat.mul_le_mul_left d (show 1 ≤ m by omega)
    omega
  have hmle : m ≤ 4 := by
    have := Nat.mul_le_mul_right m (show 1 ≤ d by omega)
    omega
  have hds : d = 2 ∨ d = 4 := by omega
  rcases hds with hd' | hd' <;> subst d <;> omega

#print axioms affine_binary_square
#print axioms balanced_corners
#print axioms balanced_binary_expectation
#print axioms even_sum
#print axioms collapse_parity
#print axioms rank_two_trace
#print axioms odd_half_nonintegral
#print axioms four_dimensional_orbits
#print axioms invariant_block_four

end RankHalfDark139
