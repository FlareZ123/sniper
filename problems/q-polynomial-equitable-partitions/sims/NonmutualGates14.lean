import Std
namespace NonmutualGates14

-- Distinct odd primes with product at most sixteen must be 3 and 5.
-- Their primality is not needed once each is odd and >=3.
theorem foreignPair16 : ∀ a b : Fin 17,
    a.val ≥ 3 → b.val ≥ 3 → a.val % 2 = 1 → b.val % 2 = 1 →
    a.val ≠ b.val → a.val*b.val ≤ 16 →
    (a.val = 3 ∧ b.val = 5) ∨ (a.val = 5 ∧ b.val = 3) := by decide

theorem twoForeignPairsImpossible : ∀ p q r : Fin 17,
    p.val ≥ 3 → q.val ≥ 3 → r.val ≥ 3 →
    p.val%2=1 → q.val%2=1 → r.val%2=1 →
    p.val≠q.val → p.val≠r.val → q.val≠r.val →
    ¬ (p.val*r.val ≤ 16 ∧ q.val*r.val ≤ 16) := by
  intro p q r hp hq hr hop hoq hor hpq hpr hqr h
  have h1 := foreignPair16 p r hp hr hop hor hpr h.1
  have h2 := foreignPair16 q r hq hr hoq hor hqr h.2
  rcases h1 with h1 | h1 <;> rcases h2 with h2 | h2 <;> omega

theorem smallPrivateSizes (a b : Nat) (ha : 2 ≤ a) (hb : 2 ≤ b)
    (hs : 1+a+b ≤ 6) : (a=2 ∧ b=2) ∨ (a=2 ∧ b=3) ∨ (a=3 ∧ b=2) := by omega

theorem threePrivateDisjoint (a b c : Nat)
    (ha : 2 ≤ a) (hb : 2 ≤ b) (hc : 2 ≤ c) (hs : a+b+c ≤ 6) :
    a=2 ∧ b=2 ∧ c=2 := by omega

#print axioms foreignPair16
#print axioms twoForeignPairsImpossible
#print axioms smallPrivateSizes
#print axioms threePrivateDisjoint
end NonmutualGates14
