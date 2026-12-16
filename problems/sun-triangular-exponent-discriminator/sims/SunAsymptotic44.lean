import Std.Tactic

namespace SunAsymptotic44

theorem factor_bound (a b c : Nat) (ha : c ≤ a) (hb : c ≤ b) :
    c * (a + b) ≤ a * b + c * c := by
  obtain ⟨x, rfl⟩ := Nat.exists_eq_add_of_le ha
  obtain ⟨y, rfl⟩ := Nat.exists_eq_add_of_le hb
  simp only [Nat.add_mul, Nat.mul_add, Nat.mul_comm x c]
  omega

theorem exclude_seven (n d q r : Nat) (hn : 16 ≤ n)
    (hq : 7 ≤ q) (hr : 7 ≤ r) (hprod : q*r = 2*d)
    (hs : 2*n+1 ≤ q+r) (hd : d+6 ≤ 6*n) : False := by
  have h := factor_bound q r 7 hq hr
  omega

theorem late_collision_pair (n d q r : Nat)
    (hq : 3 ≤ q) (hr : 3 ≤ r) (hprod : q*r = 2*d)
    (hd : d+4 ≤ 3*n) : (q+r+1)/2 ≤ n := by
  have h := factor_bound q r 3 hq hr
  omega

theorem nonunit_odd_pigeonhole (n u d l : Nat) (hn : 64 ≤ n)
    (hu : 2*u+5 ≤ 6*n) (hd : 2*d ≤ u) (hl : 8*l ≤ n) :
    (d+1)/2 < n-l+1 := by
  omega

theorem saturated_power_collision (n d l : Nat) (hn : 64 ≤ n)
    (hl : 8*l ≤ n) (hd : n-l+1 ≤ d) : l ≤ d := by
  omega

theorem prime_multiplier (n d p k : Nat) (hn : 64 ≤ n)
    (hd : 3*n ≤ d+3) (hp : p+10 < 5*n) (hk : 0 < k)
    (heq : p = k*d+1) : k = 1 := by
  by_cases hk' : k = 1
  · exact hk'
  · have h2 : 2 ≤ k := by omega
    have hmul := Nat.mul_le_mul_right d h2
    omega

theorem odd_prime_multiplier (n d p k : Nat) (hn : 64 ≤ n)
    (hd : 2*n ≤ d+1) (hp : p+10 < 5*n) (hk : 0 < k)
    (hk2 : k%2=0) (heq : p = k*d+1) : k = 2 := by
  by_cases hk' : k = 2
  · exact hk'
  · have h4 : 4 ≤ k := by omega
    have hmul := Nat.mul_le_mul_right d h4
    omega

theorem shift_square_bound (n : Nat) (hn : 64 ≤ n) :
    1536*n ≤ 25*n*n := by
  have h : 1536 ≤ 25*n := by omega
  exact Nat.mul_le_mul_right n h

theorem safe_interval (n p : Nat) (hn : 2 ≤ n) :
    (4*n-1 ≤ p ∧ p ≤ 6*n-5) ↔ ((p+10)/6 ≤ n ∧ n ≤ (p+1)/4) := by
  omega

#print axioms exclude_seven
#print axioms late_collision_pair
#print axioms nonunit_odd_pigeonhole
#print axioms saturated_power_collision
#print axioms prime_multiplier
#print axioms odd_prime_multiplier
#print axioms shift_square_bound
#print axioms safe_interval

end SunAsymptotic44
