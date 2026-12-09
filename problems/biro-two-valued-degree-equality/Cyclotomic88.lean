import Std

namespace Cyclotomic88

-- Exact integer cutoff used by the search: no floating-point bound.
theorem bound_of_test (p P m phi t : Nat)
    (h : p^(2*m) * (4*phi)^phi ≤ t^(2*phi))
    (cut : t^(2*phi) < (P+1)^(2*m) * (4*phi)^phi) : p ≤ P := by
  by_cases hp : p ≤ P
  · exact hp
  · have h1 : P+1 ≤ p := by omega
    have h2 := Nat.mul_le_mul_right ((4*phi)^phi) (Nat.pow_le_pow_left h1 (2*m))
    omega

theorem q9_cutoff (p : Nat) (h : p^2 * 24^6 ≤ 9^12) : p ≤ 38 := by
  apply bound_of_test p 38 1 6 9
  · exact h
  · decide

theorem q19_cutoff (p : Nat) (h : p^6 * 72^18 ≤ 19^36) : p ≤ 126 := by
  apply bound_of_test p 126 3 18 19
  · exact h
  · decide

def primeTest (n : Nat) : Bool := n ≥ 2 && (List.range n).all (fun d => d < 2 || n % d != 0)

def phiCount (q : Nat) : Nat := (List.range q).countP (fun j => j > 0 && Nat.gcd j q == 1)
def fifthCount (q : Nat) : Nat := (List.range q).countP (fun j => j > 0 && 5*j < q && Nat.gcd j q == 1)

-- The small exceptional reduced-residue cases that attain the worst ratio.
theorem q24_ratio : phiCount 24 = 8 ∧ fifthCount 24 = 1 := by decide
theorem q30_ratio : phiCount 30 = 8 ∧ fifthCount 30 = 1 := by decide

theorem no_order19_prime (p : Nat) (hp : p ≤ 126) (hmod : p % 19 = 1)
    (hprime : primeTest p = true) : False := by
  have h : ∀ i : Fin 127, i.val % 19 = 1 → primeTest i.val = false := by decide
  have := h ⟨p, by omega⟩ hmod
  rw [hprime] at this
  contradiction

def modPow (g n p : Nat) : Nat := (g^n) % p

def moment (mask g t p j : Nat) : Nat :=
  ((List.range t).foldl (fun s i => if mask.testBit i then (s + modPow g (i*j) p) % p else s) 0)

theorem witness9 : moment 39 4 9 19 1 = 0 ∧ moment 39 4 9 19 2 = 11 := by decide
theorem witness14 : moment 811 4 14 29 1 = 0 ∧ moment 811 4 14 29 2 = 0 ∧ moment 811 4 14 29 3 = 11 := by decide
theorem witness18 : moment 3477 2 18 19 1 = 0 ∧ moment 3477 2 18 19 2 = 0 ∧ moment 3477 2 18 19 3 = 0 ∧ moment 3477 2 18 19 4 = 6 := by decide

#print axioms bound_of_test
#print axioms q9_cutoff
#print axioms q19_cutoff
#print axioms q24_ratio
#print axioms q30_ratio
#print axioms no_order19_prime
#print axioms witness9
#print axioms witness14
#print axioms witness18
end Cyclotomic88
