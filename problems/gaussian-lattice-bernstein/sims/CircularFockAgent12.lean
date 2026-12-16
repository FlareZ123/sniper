import Std

namespace Agent12

/-- At most degree k in a circular Taylor expansion, the only surviving
frequency congruent to k modulo 4m+1 is the desired holomorphic monomial. -/
theorem circular_alias_unique (m k a b : Nat) (hk : k ≤ 2*m)
    (hab : a+b ≤ k) (hdiv : (4*m+1) ∣ (k+b-a)) : a=k ∧ b=0 := by
  have hlt : k+b-a < 4*m+1 := by omega
  have hm := Nat.mod_eq_zero_of_dvd hdiv
  rw [Nat.mod_eq_of_lt hlt] at hm
  omega

/-- All angular monomials of total degree < m have nonzero residue for
harmonic orders k in [m,2m]. This is the finite-center moment cancellation. -/
theorem circular_moment_vanish (m k a b : Nat) (hkm : m ≤ k)
    (hk : k ≤ 2*m) (hab : a+b < m) : ¬ (4*m+1) ∣ (k+b-a) := by
  intro hd
  have h := circular_alias_unique m k a b hk (by omega) hd
  omega

/-- The selected positive and negative modes are disjoint modulo 4m+1. -/
theorem positive_negative_disjoint (m k l : Nat) (hm : 0 < m)
    (hkm : m ≤ k) (hlm : m ≤ l) (hk : k ≤ 2*m) (hl : l ≤ 2*m) :
    ¬ (4*m+1) ∣ (k+l) := by
  intro hd
  have hlt : k+l < 4*m+1 := by omega
  have h := Nat.mod_eq_zero_of_dvd hd
  rw [Nat.mod_eq_of_lt hlt] at h
  omega

/-- Choosing m=(n-1)/4 uses at most n circular centers and m is linear in n. -/
theorem circular_atom_budget (n : Nat) (hn : 9 ≤ n) :
    let m := (n-1)/4
    4*m+1 ≤ n ∧ n ≤ 8*m := by
  dsimp
  omega

#print axioms circular_alias_unique
#print axioms circular_moment_vanish
#print axioms positive_negative_disjoint
#print axioms circular_atom_budget
end Agent12
