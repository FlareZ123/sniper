import Std

set_option autoImplicit false

namespace FringeConditional121

-- The central interval contains strictly more sites than either edge fringe.
theorem central_longest (n : Nat) (hn : 5 <= n) :
    n / 2 < n - 1 ∧ n - n / 2 < n - 1 := by omega

-- Central sums are uniformly far from the two endpoints.
theorem central_distance (n s : Nat) (hn : 5 <= n)
    (hl : n / 2 <= s) (hr : s <= 2 * n - (n - n / 2) - 2) :
    n / 2 <= min s (2 * n - 2 - s) := by omega

-- Translation by the two endpoint gaps is an exact count decomposition.
theorem two_gap_count (n j j' size : Nat) (h : j + j' < n)
    (hs : size <= 2 * (n - j - j') - 1) :
    2 * n - 1 - size = 2 * (j + j') + (2 * (n - j - j') - 1 - size) := by omega

-- The support of the uniform gap split is exactly j'=s-j.
theorem composition_unique (s j j' : Nat) :
    j + j' = s ↔ j <= s ∧ j' = s-j := by omega

theorem shifted_pair_identity (k q j j' : Nat) (h : k = 2 * (j+j') + q) :
    2 * j + 2 * j' + q = k := by omega

-- Old draft's last-hole index on the right, with reflected minimum t.
theorem reflected_last_index (n t : Nat) (h : t <= 2*n-2) (hn : n >= 1) :
    (2*n-2-t)+1 = 2*n-1-t := by omega

-- Integer monomial weights a,b already include the renewal marking variable.
def renewal (a b : Int) : Nat → Int
  | 0 => 1
  | 1 => a
  | n+2 => a * renewal a b (n+1) + b * renewal a b n

theorem renewal_six (a b : Int) :
    renewal a b 6 = a^6 + 5*a^4*b + 6*a^2*b^2 + b^3 := by
  simp [renewal]
  grind

#print axioms central_longest
#print axioms central_distance
#print axioms two_gap_count
#print axioms composition_unique
#print axioms shifted_pair_identity
#print axioms reflected_last_index
#print axioms renewal_six
end FringeConditional121
