import Std

namespace CoatomIdeal17

def unsafePrimes (d : Nat) : List Nat :=
  ([3,5,7,11,13,17,19,23,29,31] : List Nat).filter
    (fun p => decide (p*p ≤ d) || d % p == 0)

-- All larger primes are safe for 1<=d<=31.
theorem larger_safe (d p : Nat) (hd : 0 < d) (hd31 : d ≤ 31)
    (hp : 31 < p) : d < p*p ∧ ¬ p ∣ d := by
  have hpp : p ≤ p*p := by
    have h := Nat.mul_le_mul_left p (show 1 ≤ p by omega)
    simpa using h
  constructor
  · omega
  · intro hdiv
    have := Nat.le_of_dvd hd hdiv
    omega

-- Exact remaining gap list for three distinct unsafe odd primes.
theorem gap_census : ∀ d : Fin 32, 0 < d.val →
    3 ≤ (unsafePrimes d.val).length →
    d.val = 26 ∨ d.val = 28 ∨ d.val = 29 ∨ d.val = 31 := by decide

theorem small_gap_census : ∀ d : Fin 16, 0 < d.val →
    (unsafePrimes d.val).length ≤ 2 := by decide

theorem exceptional_unsafe_sets :
    unsafePrimes 26 = [3,5,13] ∧ unsafePrimes 28 = [3,5,7] ∧
    unsafePrimes 29 = [3,5,29] ∧ unsafePrimes 31 = [3,5,31] := by decide

-- If the low value is 2, and both neighboring coatom values are 3 or 4,
-- distinct residue classes for 2,3 force 4 at each.  The opposite
-- coatom-to-primitive edges then make 4 congruent to 3 as well.
theorem double_coatom_conflict (p2 p3 p4 q2 q3 q4 : Nat)
    (hp : p2 ≠ p3) (_hq : q2 ≠ q3)
    (h1 : p2 = p3 ∨ p2 = p4) (_h2 : q2 = q3 ∨ q2 = q4)
    (_h3 : q4 = q3) (h4 : p4 = p3) : False := by
  rcases h1 with h | h
  · exact hp h
  · exact hp (h.trans h4)

-- A path with labels 3 and 4 cannot change across a prime where they separate.
theorem separate_path_step (x y : Fin 2) (r : Fin 2 → Nat)
    (hsep : r 0 ≠ r 1) (h : r x = r y) : x = y := by
  have hx : x = 0 ∨ x = 1 := by
    omega
  have hy : y = 0 ∨ y = 1 := by
    omega
  rcases hx with hx | hx <;> rcases hy with hy | hy <;>
    subst x <;> subst y
  · rfl
  · exact False.elim (hsep h)
  · exact False.elim (hsep h.symm)
  · rfl

-- Integer partial digit bounds for the near-extremal primitive label.
theorem near_extremal_high (v w c0 c1 : Int) (hv : -16 ≤ v)
    (hc : c0 ≤ 7) (h : w = c0-c1) (hgap : 26 ≤ w-v) : c1 ≤ -3 := by omega

theorem near_extremal_low (v w c0 c1 : Int) (hw : w ≤ 15)
    (hc : -8 ≤ c0) (h : v = c0-c1) (hgap : 26 ≤ w-v) : 3 ≤ c1 := by omega

-- In the large-prime singleton's only remaining p=13 top-nonunit
-- pattern, the signed partial digit necessarily exceeds 8 in modulus.
theorem thirteen_digit (delta k c : Int)
    (hd : -2 ≤ delta ∧ delta ≤ 2) (hk : k = 1 ∨ k = -1)
    (he : c = delta + 12*k) : ¬ (-8 ≤ c ∧ c ≤ 8) := by
  rcases hk with h | h <;> omega

-- The only admissible weighted digit for a two-tail or three-tail pattern.
theorem five_two_tail (c k : Int) (hc : 3 ≤ c ∧ c ≤ 8)
    (he : c = 5+4*k) : k = 0 ∧ c = 5 := by omega

theorem five_three_tail (c k : Int) (hc : 3 ≤ c ∧ c ≤ 8)
    (he : c = 1+4*k) : k = 1 ∧ c = 5 := by omega

theorem five_combined (d c₀ c₁ : Int) (hd : 26 ≤ d)
    (h : d-15 ≤ c₀+c₁) (h₀ : c₀ ≤ 5) (h₁ : c₁ ≤ 5) : False := by omega

theorem five_exception (d c₀ c₁ : Int) (hd : d=26 ∨ d=28 ∨ d=29 ∨ d=31)
    (h : d-15 ≤ c₀+c₁) (h₀ : c₀ ≤ 8) (h₁ : c₁=4)
    (hbound : d-23 ≤ c₁) : d=26 ∧ (c₀=7 ∨ c₀=8) := by omega

#print axioms larger_safe
#print axioms gap_census
#print axioms small_gap_census
#print axioms exceptional_unsafe_sets
#print axioms double_coatom_conflict
#print axioms separate_path_step
#print axioms near_extremal_high
#print axioms near_extremal_low
#print axioms thirteen_digit
#print axioms five_two_tail
#print axioms five_three_tail
#print axioms five_combined
#print axioms five_exception
end CoatomIdeal17
