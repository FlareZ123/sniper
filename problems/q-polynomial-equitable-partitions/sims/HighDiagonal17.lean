import Std

namespace HighDiagonal17

-- A cover of b disjoint nonempty private sets has maximum size m-b+1.
theorem private_size_le_two (m b s : Nat) (hb : m≤b+1) (hs : s+b-1≤m)
    (bpos : 1≤b) (_spos : 1≤s) : s≤2 := by omega

theorem singleton_count_bound (m b t : Nat) (hb : m≤b+1)
    (h : 2*b≤m+t) : m≤t+2 := by omega

-- Two distinct primes above sqrt(D) cannot both divide positive D.
-- This is the numerical step after their coprime product is known to divide D.
theorem two_large_divisors (d p q : Nat) (hd : 0<d)
    (hp : d<p*p) (hq : d<q*q) (hdiv : p*q ∣ d) : False := by
  have h := Nat.le_of_dvd hd hdiv
  rcases Nat.le_total p q with hle | hle
  · have hh := Nat.mul_le_mul_left p hle
    omega
  · have hh := Nat.mul_le_mul_right q hle
    omega

-- At most one large divisor; number of small odd primes for m=3..8.
def oddSmall : List Nat := [3,5,7,11,13,17,19,23,29,31]
theorem small_count : ∀ m : Fin 9, 3≤m.val →
    ((oddSmall.filter fun p => decide (p*p≤2^m.val-1)).length + 1) ≤ m.val-2 := by decide

theorem five_high_cover (b n : Nat) (hb : 4≤b) (hn : n≤3) (h : b≤n) : False := by omega

#print axioms private_size_le_two
#print axioms singleton_count_bound
#print axioms two_large_divisors
#print axioms small_count
#print axioms five_high_cover
end HighDiagonal17
