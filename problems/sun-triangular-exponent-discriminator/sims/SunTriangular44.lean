import Std.Tactic

namespace SunTriangular44

-- Algebraic factor bounds used by the unbounded analytic argument.
theorem factor_bound (a b c : Nat) (ha : c ≤ a) (hb : c ≤ b) :
    c * (a + b) ≤ a * b + c * c := by
  obtain ⟨x, rfl⟩ := Nat.exists_eq_add_of_le ha
  obtain ⟨y, rfl⟩ := Nat.exists_eq_add_of_le hb
  simp only [Nat.add_mul, Nat.mul_add, Nat.mul_comm x c]
  omega

theorem exclude_balanced (n d q r : Nat) (hn : 10 ≤ n)
    (hq : 5 ≤ q) (hr : 5 ≤ r) (hprod : q*r = 2*d)
    (hs : 2*n+1 ≤ q+r) (hd : d < 4*n) : False := by
  have h := factor_bound q r 5 hq hr
  omega

theorem order_lower (n d q r : Nat) (hq : 3 ≤ q) (hr : 3 ≤ r)
    (hprod : q*r = 2*d) (hs : 2*n+1 ≤ q+r) : 3*n ≤ d+3 := by
  have h := factor_bound q r 3 hq hr
  omega

theorem odd_order_lower (n d : Nat) (hs : 2*n+1 ≤ d+2) : 2*n ≤ d+1 := by
  omega

theorem odd_prime_pair (n q : Nat) (hodd : q % 2 = 1)
    (hs : 2*n+1 ≤ q+4) (hd : 2*q < 4*n) : q+3 = 2*n ∨ q+1 = 2*n := by
  omega

-- Identity in doubled triangular-number coordinates, no division by 2.
theorem triangular_difference (i j : Int) :
    j*(j-1)-i*(i-1) = (j-i)*(j+i-1) := by
  grind

-- Recover a pair of positive indices from opposite-parity positive factors.
theorem collision_indices (s t : Nat) (hs : 0 < s) (hst : s ≤ t)
    (hpar : (s+t)%2 = 1) :
    let i := (t-s+1)/2
    let j := (s+t+1)/2
    1 ≤ i ∧ i < j ∧ j-i = s ∧ j+i-1 = t := by
  omega

#print axioms factor_bound
#print axioms exclude_balanced
#print axioms order_lower
#print axioms odd_order_lower
#print axioms odd_prime_pair
#print axioms triangular_difference
#print axioms collision_indices

end SunTriangular44
