import Std

namespace PrivateSlab17

def allowed (a b x y : Fin 3) : Prop :=
  x = y ∨ (x = a ∧ y = b) ∨ (x = b ∧ y = a)

instance (a b x y : Fin 3) : Decidable (allowed a b x y) :=
  inferInstanceAs (Decidable (x = y ∨ (x = a ∧ y = b) ∨ (x = b ∧ y = a)))

-- A nontrivial edge transports unchanged across a different collision edge.
theorem rectangle_transport : ∀ a b c d u v : Fin 3,
    a ≠ b → u ≠ v → ¬ ((u = a ∧ v = b) ∨ (u = b ∧ v = a)) →
    allowed u v a c → allowed u v b d → allowed a b c d → c = a ∧ d = b := by
  decide

-- A cover of b sets with disjoint nonempty private sets and t singletons.
theorem singleton_count (m b t : Nat) (ht : t ≤ b)
    (h : t + 2 * (b - t) ≤ m) : 2 * b ≤ m + t := by omega

theorem five_four (t : Nat) (ht : t ≤ 4)
    (h : t + 2 * (4 - t) ≤ 5) : 3 ≤ t := by omega

theorem two_alien_primes (p q : Nat) (hp : 3 ≤ p) (hq : 5 ≤ q) :
    8 < p*q := by
  have h := Nat.mul_le_mul hp hq
  omega

theorem four_alien_primes (p q r s : Nat) (hp : 3 ≤ p) (hq : 5 ≤ q)
    (hr : 7 ≤ r) (hs : 11 ≤ s) : 1024 < p*q*r*s := by
  have h := Nat.mul_le_mul (Nat.mul_le_mul (Nat.mul_le_mul hp hq) hr) hs
  omega

-- A nonzero integer Fourier digit cannot contain an alien divisor bigger than its bound.
theorem alien_divisor_bound (Q H c B : Nat) (hc : 0 < c) (hb : c ≤ B)
    (hcop : Nat.Coprime Q H) (hdiv : Q ∣ H*c) : Q ≤ B := by
  exact Nat.le_trans (Nat.le_of_dvd hc (hcop.dvd_of_dvd_mul_left hdiv)) hb

-- Combine coprime prime divisors before applying the digit bound.
theorem two_divisors_bound (p q H c B : Nat) (hc : 0 < c) (hb : c ≤ B)
    (hpq : Nat.Coprime p q) (hcop : Nat.Coprime (p*q) H)
    (hp : p ∣ H*c) (hq : q ∣ H*c) : p*q ≤ B := by
  exact alien_divisor_bound (p*q) H c B hc hb hcop
    (hpq.mul_dvd_of_dvd_of_dvd hp hq)

#print axioms rectangle_transport
#print axioms singleton_count
#print axioms five_four
#print axioms two_alien_primes
#print axioms four_alien_primes
#print axioms alien_divisor_bound
#print axioms two_divisors_bound
end PrivateSlab17
